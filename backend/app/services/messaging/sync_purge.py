"""Purge des évènements de synchronisation anciens.

`sync_events` reçoit une ligne par évènement durable ET par destinataire
(chaque message, chaque coche, chaque réaction) : c'est de loin la table qui
grossit le plus vite, et personne ne relit un évènement vieux de plusieurs
semaines — le rattrapage (`/sync/events`) ne sert qu'à un téléphone resté
hors ligne quelques jours. Au-delà de la rétention, l'application repart
d'une synchronisation complète de ses conversations.

Suppression PAR LOTS, chacun dans sa transaction : un seul DELETE sur des
millions de lignes verrouillerait la table et gonflerait le journal de
transactions pendant des minutes, au détriment du temps réel.
"""
import logging
from datetime import datetime, timedelta

from sqlalchemy import delete, select
from sqlalchemy.orm import Session

from app.models.sync import SyncEvent

logger = logging.getLogger(__name__)

#: Durée de conservation des évènements de synchronisation, en jours.
SYNC_EVENT_RETENTION_DAYS = 30

#: Lignes supprimées par transaction.
SYNC_EVENT_PURGE_BATCH_SIZE = 5000


def purge_old_sync_events(
    db: Session,
    *,
    retention_days: int = SYNC_EVENT_RETENTION_DAYS,
    batch_size: int = SYNC_EVENT_PURGE_BATCH_SIZE,
    now: datetime | None = None,
) -> int:
    """Supprime les évènements plus vieux que `retention_days`, par lots de
    `batch_size`. Renvoie le nombre de lignes supprimées.

    Chaque lot est validé avant le suivant : une interruption (arrêt du
    pod, erreur) laisse la table cohérente et la purge reprend au prochain
    passage."""
    cutoff = (now or datetime.utcnow()) - timedelta(days=retention_days)
    total = 0
    while True:
        # Les identifiants d'abord, puis le DELETE par identifiant : portable
        # (SQLite n'accepte pas DELETE ... LIMIT) et c'est la clé primaire qui
        # sert, pas un balayage.
        ids = db.execute(
            select(SyncEvent.id).where(SyncEvent.created_at < cutoff).limit(batch_size)
        ).scalars().all()
        if not ids:
            break
        db.execute(delete(SyncEvent).where(SyncEvent.id.in_(ids)))
        db.commit()
        total += len(ids)
        if len(ids) < batch_size:
            break
    if total:
        logger.info("[SYNC_PURGE] %d évènement(s) de plus de %d jours supprimé(s)", total, retention_days)
    return total
