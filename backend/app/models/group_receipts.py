"""Accusés de groupe : un « filigrane » par membre et par groupe.

Une ligne par (membre, groupe), et non par (membre, message). Un groupe de
200 personnes recevant 100 messages par jour produirait 20 000 lignes par
jour avec la forme « un accusé par message » ; ici il n'y en a jamais plus
que 200, mises à jour en place, et un lot de lectures n'est qu'une écriture.

Le filigrane se compare à `GroupMessage.created_at` : un message est
« remis » (ou « lu ») au membre quand le filigrane correspondant est au
moins aussi récent que lui. Lire un message revient à lire ceux d'avant,
comme à l'ouverture d'une conversation — c'est aussi pourquoi les filigranes
ne reculent jamais.

Ce que cette forme ne sait PAS faire, et qu'on assume : l'heure exacte de
remise ou de lecture de chaque message. On garde l'heure de la dernière
avancée du filigrane (`*_at`), que « Infos du message » donne comme heure
« au plus tard ».
"""
from datetime import datetime

from sqlalchemy import Column, DateTime, ForeignKey, Integer, UniqueConstraint

from app.core.database import Base


class GroupReceiptState(Base):
    __tablename__ = "group_receipt_states"

    id = Column(Integer, primary_key=True, index=True)
    group_id = Column(Integer, ForeignKey("groups.id", ondelete="CASCADE"), nullable=False, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    # `created_at` du message le plus récent remis / lu par ce membre.
    delivered_through = Column(DateTime, nullable=True)
    delivered_at = Column(DateTime, nullable=True)
    read_through = Column(DateTime, nullable=True)
    read_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    __table_args__ = (UniqueConstraint("group_id", "user_id", name="uq_group_receipt_state"),)
