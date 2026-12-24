"""ASM-10 : « rappel 3 jours avant l'expiration » d'une annonce Assimé.

Une annonce reste en ligne 30 jours ; trois jours avant l'échéance, son
vendeur reçoit UN rappel (centre de notifications + push) qui mène à « Mes
annonces », où le renouvellement tient en un geste. Le rappel est posé par
échéance : renouveler repousse la date, donc le cycle suivant en aura un
nouveau, et un second passage du planificateur n'en renvoie pas.
"""
from datetime import datetime, timedelta
from typing import Optional

from sqlalchemy.orm import Session

from app.models import MarketplaceProduct
from app.services.notifications.inbox import notify

REMINDER_DAYS = 3


def send_due_expiry_reminders(db: Session, now: Optional[datetime] = None) -> int:
    now = now or datetime.utcnow()
    due = (
        db.query(MarketplaceProduct)
        .filter(
            MarketplaceProduct.deleted_at.is_(None),
            MarketplaceProduct.sold_at.is_(None),
            MarketplaceProduct.is_active.is_(True),
            MarketplaceProduct.expires_at.isnot(None),
            MarketplaceProduct.expires_at > now,
            MarketplaceProduct.expires_at <= now + timedelta(days=REMINDER_DAYS),
        )
        .all()
    )
    sent = 0
    for product in due:
        if product.expiry_reminded_for == product.expires_at:
            continue
        product.expiry_reminded_for = product.expires_at
        notify(
            db,
            [product.seller_id],
            service="assime",
            title=product.name,
            body="Ton annonce expire dans 3 jours. Renouvelle-la en un geste depuis Mes annonces.",
            route="assime/mine",
        )
        sent += 1
    db.commit()
    return sent
