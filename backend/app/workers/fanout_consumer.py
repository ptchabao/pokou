"""Le consommateur du fan-out de la messagerie — tourne dans le processus `worker`.

── Le flux ────────────────────────────────────────────────────────────────

    POST /groups/{id}/messages
      └─ même transaction : le message + UN évènement d'outbox
         (`messaging.group_message.created`, clé `group-{id}`)
      └─ réponse immédiate à l'expéditeur

    outbox_relay (même processus)  ──►  Kafka `{prefix}.messaging.fanout`

    fanout_consumer (ce module, groupe `KAFKA_FANOUT_GROUP`)
      └─ services/messaging/group_fanout.py::process_group_message_fanout
           1. sync_events de TOUS les membres : un seul flush, un seul commit
              (avec la ligne d'idempotence `processed_events`) ;
           2. publication temps réel (sockets locales + Redis) ;
           3. push Firebase des membres, selon `notification_policy`
              (sourdine, mentions…), dans un thread.

── Garanties ──────────────────────────────────────────────────────────────

- Au moins une fois : l'offset n'est validé (commit) qu'APRÈS le traitement.
  Un plantage avant le commit rejoue l'évènement.
- Idempotent : le rejeu trouve `processed_events` et ne recrée ni
  `sync_events` ni push. Contrepartie assumée : si le processus meurt entre
  le commit du lot et l'envoi temps réel/push, ceux-ci ne sont pas rejoués ;
  les `sync_events` sont déjà là, le client les rattrape à la reconnexion.
- Un évènement qui échoue est retenté `MAX_ATTEMPTS` fois (même offset, avec
  une attente croissante) avant d'être écarté en erreur journalisée : une
  pilule empoisonnée ne doit pas bloquer la partition pour toujours.
- Sans `KAFKA_BOOTSTRAP_SERVERS`, ce consommateur n'existe pas : le même code
  de fan-out s'exécute en tâche de fond de l'API, après la réponse.

Le sujet `{KAFKA_TOPIC_PREFIX}.messaging.fanout` doit exister (voir
deploy/k8s/kafka/topics.yaml) ; clé de partition = groupe, donc l'ordre des
messages d'un même groupe est conservé.
"""
import asyncio
import logging
from typing import Any

from app.core.config import get_settings
from app.core.database import engine
from app.services.events.outbox import full_topic
from app.services.messaging import group_fanout
from app.workers.outbox_relay import _producer_kwargs

logger = logging.getLogger("pokou.fanout_consumer")

MAX_ATTEMPTS = 5
RETRY_BASE_SECONDS = 1.0


def _consumer_kwargs(settings) -> dict:
    kwargs = _producer_kwargs(settings)
    for producer_only in ("acks", "enable_idempotence", "linger_ms", "compression_type"):
        kwargs.pop(producer_only, None)
    kwargs.update(
        group_id=settings.kafka_fanout_group,
        enable_auto_commit=False,  # l'offset n'est validé qu'après traitement
        auto_offset_reset="earliest",
    )
    return kwargs


async def process_record(record: Any, bind=None, *, sleep=asyncio.sleep) -> bool:
    """Traite un enregistrement Kafka, avec nouvelles tentatives. Rend `True`
    quand l'offset peut être validé (traité, ou écarté après `MAX_ATTEMPTS`)."""
    bind = bind or engine
    for attempt in range(1, MAX_ATTEMPTS + 1):
        try:
            outcome = await group_fanout.handle_envelope(bind, record.value)
            logger.info("[Fanout] %s offset=%s : %s", record.topic, record.offset, outcome)
            return True
        except Exception:
            logger.exception(
                "[Fanout] Échec (tentative %s/%s) offset=%s", attempt, MAX_ATTEMPTS, record.offset
            )
            if attempt < MAX_ATTEMPTS:
                await sleep(RETRY_BASE_SECONDS * attempt)
    logger.error("[Fanout] Évènement abandonné offset=%s après %s tentatives", record.offset, MAX_ATTEMPTS)
    return True


async def run(stop: "asyncio.Event | None" = None) -> None:
    settings = get_settings()
    if not settings.kafka_bootstrap_servers:
        logger.warning("[Fanout] KAFKA_BOOTSTRAP_SERVERS vide : consommateur inactif.")
        return

    from aiokafka import AIOKafkaConsumer

    stop = stop or asyncio.Event()
    consumer = AIOKafkaConsumer(full_topic(group_fanout.TOPIC), **_consumer_kwargs(settings))
    await consumer.start()
    logger.info(
        "[Fanout] Consommateur démarré : sujet %s, groupe %s",
        full_topic(group_fanout.TOPIC),
        settings.kafka_fanout_group,
    )
    try:
        while not stop.is_set():
            try:
                record = await asyncio.wait_for(consumer.getone(), timeout=1.0)
            except asyncio.TimeoutError:
                continue
            if await process_record(record):
                await consumer.commit()
    finally:
        await consumer.stop()
        logger.info("[Fanout] Consommateur arrêté")
