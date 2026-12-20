from datetime import datetime, timezone

from sqlalchemy import BigInteger, Column, DateTime, ForeignKey, Index, Integer, JSON, String

from app.core.database import Base


class SyncEvent(Base):
    """A durable event delivered to one Pokou account, ordered by database ID."""

    __tablename__ = "sync_events"

    # BigInteger : un évènement par message et par destinataire — un entier
    # 32 bits (2,1 milliard) se dépasse en quelques années de trafic. SQLite
    # (tests) n'auto-incrémente qu'un INTEGER nu, d'où la variante.
    id = Column(BigInteger().with_variant(Integer, "sqlite"), primary_key=True, autoincrement=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False)
    event_type = Column(String(100), nullable=False)
    payload = Column(JSON, nullable=False)
    created_at = Column(
        DateTime,
        nullable=False,
        default=lambda: datetime.now(timezone.utc).replace(tzinfo=None),
    )

    __table_args__ = (
        Index("ix_sync_events_user_cursor", "user_id", "id"),
        # Sert la purge des évènements anciens (voir sync_purge).
        Index("ix_sync_events_created_at", "created_at"),
    )