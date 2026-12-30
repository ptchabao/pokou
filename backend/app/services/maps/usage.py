"""Les plafonds du jour (console) : au total et par compte.

Un appel au-delà du plafond n'atteint pas Google : l'appli garde la carte
sans tracé (ligne droite) ou la recherche OpenStreetMap. Le compteur ne
garde qu'un nombre, jamais ce qui a été demandé.
"""
from datetime import date, datetime
from typing import Optional

from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.models import MapsUsage
from app.services.maps.config import MapsConfig

KINDS = ("route", "place")


def today() -> date:
    return datetime.utcnow().date()


def _row(db: Session, day: date, user_id: int, kind: str) -> MapsUsage:
    row = db.query(MapsUsage).filter(MapsUsage.day == day, MapsUsage.user_id == user_id,
                                     MapsUsage.kind == kind).first()
    if row is None:
        row = MapsUsage(day=day, user_id=user_id, kind=kind, count=0)
        db.add(row)
        try:
            db.flush()
        except IntegrityError:  # créée au même instant par une autre requête
            db.rollback()
            row = db.query(MapsUsage).filter(MapsUsage.day == day, MapsUsage.user_id == user_id,
                                             MapsUsage.kind == kind).one()
    return row


def limits(config: MapsConfig, kind: str) -> tuple[int, int]:
    if kind == "route":
        return config.routes_per_day, config.routes_per_user
    return config.places_per_day, config.places_per_user


def take(db: Session, config: MapsConfig, user_id: int, kind: str, now: Optional[date] = None) -> bool:
    """Compte un appel s'il reste de la place aujourd'hui ; sinon `False`."""
    day = now or today()
    per_day, per_user = limits(config, kind)
    total = _row(db, day, 0, kind)
    mine = _row(db, day, user_id, kind)
    if total.count >= per_day or mine.count >= per_user:
        db.commit()
        return False
    total.count += 1
    mine.count += 1
    db.commit()
    return True


def counts(db: Session, day: Optional[date] = None) -> dict[str, int]:
    """Le total du jour par type (console)."""
    day = day or today()
    rows = db.query(MapsUsage.kind, MapsUsage.count).filter(MapsUsage.day == day, MapsUsage.user_id == 0).all()
    found = {kind: count for kind, count in rows}
    return {kind: int(found.get(kind, 0)) for kind in KINDS}
