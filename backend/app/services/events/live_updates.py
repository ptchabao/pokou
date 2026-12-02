"""Temps réel des modules Kory et Honam, sans toucher à chaque route.

Kory (cagnottes) et Honam (commandes de pharmacie) changent d'état par une
trentaine de routes — contribuer, confirmer, devis, paiement, coursier,
livraison… Aucune ne prévenait personne : l'écran de l'autre partie restait
figé jusqu'à ce qu'on le rouvre.

Plutôt que d'ajouter un envoi dans chaque route (et d'en oublier une), on
écoute la SESSION : à chaque flush, on note les cagnottes et commandes
touchées ; après le COMMIT — jamais avant, sinon on annoncerait un état qui
peut encore être annulé — on prévient les personnes concernées :

- une cagnotte : son collecteur et ses membres → `kory:updated` ;
- une commande : le patient, le coursier et le personnel de l'officine →
  `honam:order_updated` ;
- un message de commande : les SEULS membres de son canal (voir
  services/honam/channels.py) → `honam:order_message`. Le reste des
  participants n'en apprend même pas l'existence ;
- un message d'un fil Assimé (texte ou étape de la vente) : le vendeur et
  l'acheteur du fil → `assime:thread`.

L'événement ne porte que l'identifiant : chacun relit par l'API, qui
applique ses propres droits.
"""
import asyncio
import logging
from typing import Set

from sqlalchemy import event
from sqlalchemy.orm import Session

logger = logging.getLogger(__name__)

_KEY = "pokou_live_updates"


def _bucket(session: Session) -> dict:
    return session.info.setdefault(_KEY, {"kory": set(), "honam": set(), "honam_messages": set(), "assime": set()})


def _collect(session: Session, flush_context=None, instances=None) -> None:
    from app.models import HonamOrder, HonamOrderEvent, KoryEntry, KoryMember, KoryPot, KoryRound

    bucket = _bucket(session)
    for obj in list(session.new) + list(session.dirty):
        if isinstance(obj, KoryPot) and obj.id is not None:
            bucket["kory"].add(obj.id)
        elif isinstance(obj, (KoryEntry, KoryMember, KoryRound)) and getattr(obj, "pot_id", None):
            bucket["kory"].add(obj.pot_id)
        elif isinstance(obj, HonamOrder) and obj.id is not None:
            bucket["honam"].add(obj.id)
        elif isinstance(obj, HonamOrderEvent) and obj.order_id:
            bucket["honam"].add(obj.order_id)


def _after_flush(session: Session, flush_context) -> None:
    # Les objets NOUVEAUX ont maintenant un identifiant.
    from app.models import AssimeMessage, HonamOrder, HonamOrderMessage, KoryPot

    bucket = _bucket(session)
    for obj in session.identity_map.values():
        if isinstance(obj, KoryPot) and obj in session.new:
            bucket["kory"].add(obj.id)
        elif isinstance(obj, HonamOrder) and obj in session.new:
            bucket["honam"].add(obj.id)
        elif isinstance(obj, HonamOrderMessage) and obj in session.new:
            bucket["honam_messages"].add(obj.id)
        elif isinstance(obj, AssimeMessage) and obj in session.new:
            bucket["assime"].add(obj.thread_id)


_main_loop = None


def bind_loop() -> None:
    """Retient la boucle du serveur. Appelé par le middleware HTTP : les
    routes `def` tournent dans un pool de threads, sans boucle à elles."""
    global _main_loop
    try:
        _main_loop = asyncio.get_running_loop()
    except RuntimeError:
        pass


def _after_commit(session: Session) -> None:
    bucket = session.info.pop(_KEY, None)
    if not bucket or not (bucket["kory"] or bucket["honam"] or bucket["honam_messages"] or bucket["assime"]):
        return
    coro = _announce(
        session.get_bind(), set(bucket["kory"]), set(bucket["honam"]), set(bucket["honam_messages"]),
        set(bucket["assime"]),
    )
    try:
        asyncio.get_running_loop().create_task(coro)
        return
    except RuntimeError:
        pass
    loop = _main_loop
    if loop is not None and loop.is_running():
        asyncio.run_coroutine_threadsafe(coro, loop)
    else:
        coro.close()  # hors serveur (tâche planifiée) : rien à pousser


def _after_rollback(session: Session) -> None:
    session.info.pop(_KEY, None)


def _available_couriers(db: Session, order) -> list:
    from app.models import CourierProfile, Pharmacy

    pharmacy = db.get(Pharmacy, order.pharmacy_id)
    if pharmacy is None:
        return []
    return [
        uid
        for (uid,) in db.query(CourierProfile.user_id).filter(
            CourierProfile.country == pharmacy.country,
            CourierProfile.available.is_(True),
            CourierProfile.status.in_(("TRIAL", "MEMBER")),
        )
    ]


def honam_message_sends(db: Session, message_ids: Set[int]) -> list:
    """(destinataire, événement) pour chaque nouveau message : les membres
    de son canal seulement."""
    from app.models import HonamOrder, HonamOrderMessage
    from app.services.honam.channels import message_recipients

    sends = []
    for message_id in message_ids:
        message = db.get(HonamOrderMessage, message_id)
        order = db.get(HonamOrder, message.order_id) if message else None
        if order is None:
            continue
        sends += [
            (u, {"type": "honam:order_message", "order_id": order.id, "channel": message.channel})
            for u in message_recipients(db, order, message)
        ]
    return sends


async def _announce(bind, pot_ids: Set[int], order_ids: Set[int], message_ids: Set[int] = frozenset(),
                    assime_thread_ids: Set[int] = frozenset()) -> None:
    from app.api.v1.messaging.ws import manager
    from app.models import AssimeThread, HonamOrder, KoryMember, KoryPot, PharmacyStaff

    try:
        with Session(bind=bind) as db:
            sends = []
            for pot_id in pot_ids:
                pot = db.get(KoryPot, pot_id)
                if pot is None:
                    continue
                users = {pot.collector_id} | {
                    uid for (uid,) in db.query(KoryMember.user_id).filter(KoryMember.pot_id == pot_id)
                }
                sends += [(u, {"type": "kory:updated", "pot_id": pot_id}) for u in users if u]
            for order_id in order_ids:
                order = db.get(HonamOrder, order_id)
                if order is None:
                    continue
                users = {order.patient_id, order.courier_id} | {
                    uid
                    for (uid,) in db.query(PharmacyStaff.user_id).filter(
                        PharmacyStaff.pharmacy_id == order.pharmacy_id
                    )
                }
                sends += [
                    (u, {"type": "honam:order_updated", "order_id": order_id, "status": order.status})
                    for u in users
                    if u
                ]
                # Maquette Coursiers 27 : une course prête et libre est
                # proposée aux coursiers DISPONIBLES du pays, où qu'ils
                # soient dans l'application.
                if order.status == "READY" and order.courier_id is None:
                    sends += [
                        (uid, {"type": "honam:ride_offered", "order_id": order_id})
                        for uid in _available_couriers(db, order)
                    ]
            sends += honam_message_sends(db, set(message_ids))
            for thread_id in assime_thread_ids:
                thread = db.get(AssimeThread, thread_id)
                if thread is not None:
                    sends += [
                        (u, {"type": "assime:thread", "thread_id": thread_id})
                        for u in (thread.seller_id, thread.buyer_id)
                    ]
        for user_id, payload in sends:
            try:
                await manager.send_to_user(user_id, payload)
            except Exception:  # pragma: no cover - transport best-effort
                logger.warning("live update non remis à %s", user_id, exc_info=True)
    except Exception:  # pragma: no cover - ne jamais casser une route
        logger.warning("live updates Kory/Honam impossibles", exc_info=True)


_installed = False


def install() -> None:
    global _installed
    if _installed:
        return
    event.listen(Session, "before_flush", _collect)
    event.listen(Session, "after_flush", _after_flush)
    event.listen(Session, "after_commit", _after_commit)
    event.listen(Session, "after_rollback", _after_rollback)
    _installed = True
