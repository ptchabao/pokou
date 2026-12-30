"""Google Maps : les compteurs du jour (plafonds de la console).

Une ligne par jour, par compte et par type d'appel (`route`, `place`) ;
`user_id = 0` porte le total du jour, tous comptes confondus. Seul le
nombre d'appels est gardé : aucune coordonnée, aucun texte cherché.
"""
from sqlalchemy import Column, Date, Integer, String, UniqueConstraint

from app.core.database import Base


class MapsUsage(Base):
    __tablename__ = "maps_usage"
    __table_args__ = (UniqueConstraint("day", "user_id", "kind", name="uq_maps_usage_day_user_kind"),)

    id = Column(Integer, primary_key=True, index=True)
    day = Column(Date, nullable=False, index=True)
    #: 0 = le total du jour.
    user_id = Column(Integer, nullable=False, default=0)
    kind = Column(String(16), nullable=False)
    count = Column(Integer, nullable=False, default=0)
