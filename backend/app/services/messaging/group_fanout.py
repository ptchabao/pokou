"""Le fan-out d'un message de groupe, hors de la requête HTTP.

Avant : `send_group_message` faisait, pour CHAQUE membre et dans la requête,
un commit `sync_event`, une publication Redis, une lecture de présence et un
push Firebase. Un groupe de 500 personnes tenait la requête de l'expéditeur
(et la boucle d'évènements du processus) pendant ce temps.

Maintenant, la requête n'écrit que le message et UN évènement de diffusion
(`enqueue_group_message`, outbox, même transaction). Le fan-out
(`process_group_message_fanout`) fait ensuite, en dehors de la requête :

  1. les `sync_events` de tous les destinataires, en UN seul flush/commit,
     avec la ligne d'idempotence `processed_events` dans la même transaction ;
  2. la publication temps réel (sockets locales et Redis) ;
  3. les push Firebase, dans un thread, selon la politique de notification.

Qui l'exécute : le consommateur Kafka du worker (`app/workers/fanout_consumer.py`)
quand `KAFKA_BOOTSTRAP_SERVERS` est renseigné ; sinon, ce même code part en
tâche de fond du processus, après la réponse (`dispatch_after_response`).
"""
import asyncio
import json
import logging
import uuid
from dataclasses import dataclass
from typing import Any, Dict, List, Optional, Set

from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.api.v1.messaging.ws import manager
from app.core.config import get_settings
from app.models import Group, GroupMember, GroupMessage
from app.models.events import ProcessedEvent
from app.services.events.outbox import record_event
from app.services.messaging import notification_policy
from app.services.messaging.sync_service import append_sync_events_batch
from app.services.notifications.push_service import send_push

logger = logging.getLogger(__name__)

#: Nom logique du sujet (le préfixe d'environnement s'ajoute : `pokou.messaging.fanout`).
TOPIC = "messaging.fanout"
EVENT_GROUP_MESSAGE = "messaging.group_message.created"
#: Nom du consommateur dans `processed_events`.
CONSUMER = "messaging-fanout"

#: Écritures temps réel simultanées au maximum : borne la pression sur Redis.
REALTIME_CONCURRENCY = 20


def kafka_enabled() -> bool:
    return bool(get_settings().kafka_bootstrap_servers.strip())


@dataclass
class PendingFanout:
    event_id: str
    data: Dict[str, Any]
    via_kafka: bool
    bind: Any


def enqueue_group_message(
    db: Session,
    *,
    group_id: int,
    message_id: str,
    sender_id: int,
    mention_user_ids: Optional[List[int]] = None,
) -> PendingFanout:
    """À appeler AVANT le commit du message : l'évènement de diffusion part
    avec lui, ou pas du tout. Sans Kafka, aucune ligne d'outbox n'est écrite
    (personne ne la relaierait) : le fan-out partira en tâche de fond."""
    data = {
        "group_id": group_id,
        "message_id": str(message_id),
        "sender_id": sender_id,
        "mention_user_ids": list(mention_user_ids or []),
    }
    if kafka_enabled():
        row = record_event(
            db, TOPIC, EVENT_GROUP_MESSAGE, data, key=f"group-{group_id}"
        )
        event_id = json.loads(row.payload)["id"]
        return PendingFanout(event_id, data, True, db.get_bind())
    return PendingFanout(str(uuid.uuid4()), data, False, db.get_bind())


def dispatch_after_response(background_tasks, pending: PendingFanout) -> None:
    """Sans Kafka : le fan-out s'exécute après la réponse. Avec Kafka, le
    worker le consomme, et la requête n'a plus rien à faire."""
    if pending.via_kafka:
        return
    background_tasks.add_task(
        _run_in_background, pending.bind, pending.event_id, pending.data
    )


async def _run_in_background(bind, event_id: str, data: Dict[str, Any]) -> None:
    try:
        await process_group_message_fanout(bind, event_id, data)
    except Exception:
        logger.exception("[Fanout] Diffusion du message %s échouée", data.get("message_id"))


async def handle_envelope(bind, raw: bytes) -> str:
    """Traite une enveloppe d'outbox lue sur Kafka. Un type inconnu est
    ignoré (d'autres producteurs pourront partager le sujet)."""
    envelope = json.loads(raw)
    if envelope.get("type") == EVENT_GROUP_MESSAGE:
        return await process_group_message_fanout(bind, envelope["id"], envelope["data"])
    return "ignored"


def _already_processed(db: Session, event_id: str) -> bool:
    return db.get(ProcessedEvent, (event_id, CONSUMER)) is not None


async def process_group_message_fanout(bind, event_id: str, data: Dict[str, Any]) -> str:
    """Rend « done », « duplicate » (rejeu) ou « missing » (message disparu).

    Idempotent : les `sync_events` et la ligne `processed_events` s'écrivent
    dans la même transaction ; un rejeu trouve la ligne et ne refait rien
    (ni sync_events, ni temps réel, ni push)."""
    from app.api.v1.messaging.groups import _serialize_message  # évite l'import circulaire

    group_id = int(data["group_id"])
    sender_id = int(data["sender_id"])
    message_id = str(data["message_id"])
    mentioned: Set[int] = {int(u) for u in data.get("mention_user_ids") or []}

    with Session(bind=bind) as db:
        if _already_processed(db, event_id):
            return "duplicate"
        message = db.query(GroupMessage).filter(GroupMessage.id == message_id).first()
        group = db.query(Group).filter(Group.id == group_id).first()
        if message is None or group is None:
            db.add(ProcessedEvent(event_id=event_id, consumer=CONSUMER))
            db.commit()
            return "missing"

        member_ids = [
            row[0]
            for row in db.query(GroupMember.user_id).filter(GroupMember.group_id == group_id).all()
            if row[0] != sender_id
        ]
        serialized = _serialize_message(message, sender_id)
        new_event = {"type": "group:message:new", "message": serialized}
        # L'expéditeur est prévenu que SA liste de discussions a bougé, comme
        # en conversation à deux (messages.py).
        updated_event = {"type": "conversation:updated", "group_id": group_id, "message_id": message_id}

        batch = [(user_id, new_event) for user_id in member_ids]
        batch.append((sender_id, updated_event))
        try:
            sync_ids = append_sync_events_batch(db, batch)
            db.add(ProcessedEvent(event_id=event_id, consumer=CONSUMER))
            db.commit()  # LE commit du fan-out : tous les destinataires d'un coup
        except IntegrityError:
            db.rollback()
            return "duplicate"
        group_name = group.name

    # Temps réel : les évènements portent déjà leur numéro, `send_to_user` ne
    # repersiste donc rien.
    semaphore = asyncio.Semaphore(REALTIME_CONCURRENCY)

    async def deliver(user_id: int, event: Dict[str, Any]) -> None:
        async with semaphore:
            payload = dict(event)
            if sync_ids.get(user_id):
                payload["sync_event_id"] = str(sync_ids[user_id])
            try:
                await manager.send_to_user(user_id, payload)
            except Exception:
                logger.warning("[Fanout] Temps réel non remis à %s", user_id, exc_info=True)

    await asyncio.gather(
        *[deliver(user_id, new_event) for user_id in member_ids],
        deliver(sender_id, updated_event),
    )

    # Les push : appels réseau bloquants, dans un thread.
    await asyncio.to_thread(
        _push_members, bind, group_id, group_name, sender_id, serialized, mentioned
    )
    return "done"


def _push_members(
    bind, group_id: int, group_name: str, sender_id: int, serialized: dict, mentioned: Set[int]
) -> None:
    """Les mêmes règles qu'avant, membre par membre : le push complète le
    WebSocket (Android doit pouvoir afficher la notification si l'application
    passe en arrière-plan juste après l'envoi), et `notification_policy`
    décide seul de la sourdine."""
    with Session(bind=bind) as db:
        member_ids = [
            row[0]
            for row in db.query(GroupMember.user_id).filter(GroupMember.group_id == group_id).all()
            if row[0] != sender_id
        ]
        for user_id in member_ids:
            try:
                # Une personne citée reçoit son propre libellé : être citée est
                # l'évènement pour lequel on accepte d'être dérangé.
                if user_id in mentioned:
                    push_body = f"{serialized['sender_name']} vous a mentionné dans {group_name}"
                    event = notification_policy.NotificationEvent.GROUP_MENTION
                else:
                    # L'existence du message, pas son contenu (voir
                    # messages.py::_push_preview).
                    push_body = f"{serialized['sender_name']} a envoyé un message"
                    event = notification_policy.NotificationEvent.GROUP_MESSAGE
                # Un groupe en sourdine ne sonne pas — sauf si on y est cité.
                decision = notification_policy.decide(
                    db, recipient_id=user_id, event=event, group_id=group_id
                )
                if not decision.deliver:
                    continue
                send_push(
                    db,
                    user_id,
                    title=group_name,
                    body=push_body,
                    data={
                        "type": event.value,
                        "group_id": str(group_id),
                        "group_name": group_name,
                        **decision.as_payload(),
                    },
                    # L'appareil construit lui-même la notification groupée et
                    # va chercher le texte par `message_id`.
                    rich_data={
                        "rich": "1",
                        "message_id": str(serialized["id"]),
                        "sender_id": str(sender_id),
                        "sender_name": serialized["sender_name"],
                        "sender_certified_name": serialized.get("sender_certified_name") or "",
                        "msg_type": serialized["message_type"],  # pas `message_type`, réservé par Firebase
                        "sent_at": serialized["created_at"] + "Z",
                        "mentioned": "1" if user_id in mentioned else "0",
                    },
                    wait=True,  # on est déjà dans un thread dédié
                )
            except Exception:
                logger.warning("[Fanout] Push échoué pour %s", user_id, exc_info=True)
