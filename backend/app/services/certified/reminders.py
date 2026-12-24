"""Pokou certifié : les rappels du centre de notifications.

CERT-03 : liens de renouvellement à J-7 et J-1.
CERT-18 : trois jours avant la fin de l'essai (CRT-4), puis le badge en pause
(CRT-5), pour que personne ne le découvre en ouvrant l'application.

Chaque rappel n'est envoyé qu'UNE fois par échéance : `reminders_sent`
retient, pour chaque étape, l'échéance (date de fin d'essai ou de période) à
laquelle elle correspond. Un renouvellement change l'échéance, donc rouvre
les étapes pour la période suivante.
"""
from datetime import datetime, timedelta

from sqlalchemy.orm import Session

from app.models.certified import CertifiedSubscription
from app.services.notifications.inbox import notify

#: Délai de grâce : doit rester celui de `certified.GRACE_DAYS`.
GRACE_DAYS = 7
SERVICE = "certified"
TITLE = "Pokou certifié"


def _due(sub: CertifiedSubscription, now: datetime) -> list[tuple[str, datetime, str]]:
    """Les étapes à envoyer maintenant : (étape, échéance, texte)."""
    due: list[tuple[str, datetime, str]] = []
    if sub.status == "TRIAL" and sub.trial_ends_at:
        left = sub.trial_ends_at - now
        if timedelta(0) < left <= timedelta(days=3):
            due.append((
                "trial_j3", sub.trial_ends_at,
                "Ton essai se termine dans 3 jours. Vois ce que change le paiement.",
            ))
    elif sub.status in ("ACTIVE", "NAME_MISMATCH") and sub.current_period_end:
        end = sub.current_period_end
        left = end - now
        if timedelta(0) < left <= timedelta(days=1):
            due.append((
                "renew_j1", end,
                "Ton badge Pokou certifié est à renouveler demain. Paie par ton wallet pour le garder.",
            ))
        elif timedelta(days=1) < left <= timedelta(days=7):
            due.append((
                "renew_j7", end,
                "Ton badge Pokou certifié est à renouveler dans 7 jours.",
            ))
        elif left <= timedelta(0) and now < end + timedelta(days=GRACE_DAYS):
            # Échéance passée, badge encore visible : dernière chance.
            due.append((
                "grace", end,
                f"Le paiement n'a pas abouti. Ton badge reste visible jusqu'au "
                f"{(end + timedelta(days=GRACE_DAYS)).strftime('%d/%m')}, puis il sera mis en pause.",
            ))
    elif sub.status == "PAUSED" and sub.current_period_end:
        due.append((
            "paused", sub.current_period_end,
            "Ton badge est en pause : le paiement n'a pas abouti. Tes discussions et les traces déjà enregistrées restent.",
        ))
    return due


def send_due_certified_reminders(db: Session, now: datetime | None = None) -> dict[str, int]:
    """Envoie les rappels échus, une seule fois pour chaque échéance."""
    now = now or datetime.utcnow()
    sent: dict[str, int] = {}
    subscriptions = (
        db.query(CertifiedSubscription)
        .filter(CertifiedSubscription.status.in_(("TRIAL", "ACTIVE", "NAME_MISMATCH", "ON_HOLD", "PAUSED")))
        .all()
    )
    # Même lecture que l'API : un abonnement dont la grâce est écoulée passe
    # en pause (et perd son badge) même si personne n'ouvre l'application.
    from app.api.v1.certified.certified import _apply_badge, refresh_status
    from app.models import User

    for sub in subscriptions:
        previous = sub.status
        if refresh_status(sub, now) != previous:
            user = db.query(User).filter(User.id == sub.user_id).first()
            if user is not None:
                _apply_badge(user, sub)
            db.commit()
        done = dict(sub.reminders_sent or {})
        changed = False
        for step, deadline, body in _due(sub, now):
            stamp = deadline.isoformat()
            if done.get(step) == stamp:
                continue
            done[step] = stamp
            changed = True
            notify(db, [sub.user_id], service=SERVICE, title=TITLE, body=body, route="certified")
            sent[step] = sent.get(step, 0) + 1
        if changed:
            sub.reminders_sent = done
            db.commit()
    return sent
