"""Honam Médecin — ce que le serveur fait seul : prévenir, rappeler, purger.

- Prévenir : chaque changement fait par le médecin prévient le patient ;
  chaque réservation, déplacement ou annulation du patient prévient le
  médecin (MED-02, RDV-M3).
- Rappeler : la veille (à 18 h, heure du cabinet) et 2 h avant (MED-01).
  Sur l'écran verrouillé : « Rendez-vous Honam demain à [heure] », sans nom
  de médecin ni spécialité (cahier, section 17). Transactionnels : envoyés
  même quand les notifications du service sont coupées.
- Relancer le médecin à J-7 et J-1 de l'échéance de son abonnement (BM-06),
  sans montant.
- Purger les rendez-vous passés depuis plus de `RETENTION_DAYS`.
"""
from datetime import datetime, time, timedelta
from typing import Optional

from sqlalchemy import or_
from sqlalchemy.orm import Session

from app.models import MedecinAppointment, MedecinBlock, MedecinDoctor, ServiceNotification
from app.services.medecin import rules
from app.services.notifications.inbox import notify
from app.services.notifications.push_service import send_push

SERVICE = "honam_medecin"
PATIENT_ROUTE = "medecin/rdv"
DOCTOR_ROUTE = "medecin/agenda"
#: La veille, à 18 h (heure du cabinet).
EVE_REMINDER_HOUR = 18


def _when(doctor: MedecinDoctor, appointment: MedecinAppointment) -> str:
    local = rules.to_local(doctor, appointment.starts_at)
    return f"{rules.day_fr(local)} à {rules.hour_fr(local)}"


def tell_patient(db: Session, doctor: MedecinDoctor, appointment: MedecinAppointment, event: str,
                 previous: Optional[datetime] = None) -> None:
    """Un changement fait par le cabinet. Jamais le nom du médecin ni sa
    spécialité dans le texte : il s'affiche sur l'écran verrouillé."""
    if appointment.patient_user_id is None:
        return
    when = _when(doctor, appointment)
    if event == "moved":
        body = f"Le cabinet a déplacé ton rendez-vous Honam au {when}."
    elif event == "cancelled":
        body = f"Le cabinet a annulé ton rendez-vous Honam du {when}. Tu peux reprendre un créneau."
    elif event == "absence":
        body = f"Le cabinet sera absent : ton rendez-vous Honam du {when} est annulé. Tu peux reprendre un créneau."
    elif event == "closed":
        body = f"Ton rendez-vous Honam du {when} est annulé : ce cabinet ne prend plus de rendez-vous sur Pokou."
    else:
        return
    notify(db, [appointment.patient_user_id], service=SERVICE, title="Honam", body=body, route=PATIENT_ROUTE)


def tell_doctor(db: Session, doctor: MedecinDoctor, appointment: MedecinAppointment, event: str) -> None:
    """Le médecin est prévenu (RDV-4) : réservation, déplacement, annulation."""
    when = _when(doctor, appointment)
    body = {
        "booked": f"Nouveau rendez-vous sur Pokou : {when}.",
        "moved": f"Un patient a déplacé son rendez-vous au {when}.",
        "cancelled": f"Un patient a annulé son rendez-vous du {when}. Le créneau est de nouveau libre.",
    }.get(event)
    if body:
        notify(db, [doctor.user_id], service=SERVICE, title="Mon agenda", body=body, route=DOCTOR_ROUTE)


def _transactional(db: Session, user_id: int, body: str) -> None:
    db.add(ServiceNotification(user_id=user_id, service=SERVICE, title="Honam", body=body, route=PATIENT_ROUTE))
    db.flush()
    send_push(db, user_id, "Honam", body, data={"type": "service", "service": SERVICE, "route": PATIENT_ROUTE})


def send_due_reminders(db: Session, now: Optional[datetime] = None) -> dict[str, int]:
    """Les rappels dus, une fois chacun (la ligne est réclamée avant l'envoi :
    deux passages ou deux instances n'envoient pas deux fois)."""
    now = now or datetime.utcnow()
    sent = {"eve": 0, "two_hours": 0}
    rows = (
        db.query(MedecinAppointment, MedecinDoctor)
        .join(MedecinDoctor, MedecinDoctor.id == MedecinAppointment.doctor_id)
        .filter(
            MedecinAppointment.status == "BOOKED",
            MedecinAppointment.patient_user_id.isnot(None),
            MedecinAppointment.starts_at > now,
            MedecinAppointment.starts_at <= now + timedelta(days=2),
            or_(MedecinAppointment.reminder_eve_sent_at.is_(None), MedecinAppointment.reminder_2h_sent_at.is_(None)),
        )
        .all()
    )
    for appointment, doctor in rows:
        local = rules.to_local(doctor, appointment.starts_at)
        eve_at = rules.to_utc(doctor, datetime.combine(local.date() - timedelta(days=1), time(EVE_REMINDER_HOUR, 0)))
        two_hours_at = appointment.starts_at - timedelta(hours=2)
        if (
            appointment.reminder_eve_sent_at is None
            and eve_at <= now < two_hours_at
            and appointment.created_at < eve_at
            and _claim(db, appointment, "reminder_eve_sent_at", now)
        ):
            _transactional(db, appointment.patient_user_id, f"Rendez-vous Honam demain à {rules.hour_fr(local)}.")
            db.commit()
            sent["eve"] += 1
        if (
            appointment.reminder_2h_sent_at is None
            and two_hours_at <= now
            and appointment.created_at < two_hours_at
            and _claim(db, appointment, "reminder_2h_sent_at", now)
        ):
            _transactional(db, appointment.patient_user_id, f"Rendez-vous Honam à {rules.hour_fr(local)}, dans 2 h.")
            db.commit()
            sent["two_hours"] += 1
    return sent


def _claim(db: Session, appointment: MedecinAppointment, column: str, now: datetime) -> bool:
    claimed = (
        db.query(MedecinAppointment)
        .filter(MedecinAppointment.id == appointment.id, getattr(MedecinAppointment, column).is_(None))
        .update({column: now}, synchronize_session=False)
    )
    db.commit()
    db.refresh(appointment)
    return bool(claimed)


_SUB_REMINDERS = {7: ("reminder_7d_for", "dans 7 jours"), 1: ("reminder_1d_for", "demain")}


def send_subscription_reminders(db: Session, now: Optional[datetime] = None) -> dict[str, int]:
    """J-7 et J-1 avant l'échéance (fin des 3 mois offerts ou de la période
    payée). Sans montant ni lien : le commercial envoie le lien de paiement."""
    now = now or datetime.utcnow()
    result = {"j7": 0, "j1": 0}
    for doctor in db.query(MedecinDoctor).filter(MedecinDoctor.status == "ACTIVE").all():
        end = rules.subscription_end(doctor)
        days = (end.date() - now.date()).days
        reminder = _SUB_REMINDERS.get(days)
        if reminder is None:
            continue
        column, timing = reminder
        claimed = (
            db.query(MedecinDoctor)
            .filter(MedecinDoctor.id == doctor.id, or_(getattr(MedecinDoctor, column).is_(None),
                                                       getattr(MedecinDoctor, column) != end))
            .update({column: end}, synchronize_session=False)
        )
        db.commit()
        if not claimed:
            continue
        notify(
            db, [doctor.user_id], service=SERVICE, title="Mon agenda",
            body=f"Ton abonnement à l'agenda se termine {timing}. Ton commercial Pokou t'envoie le lien de paiement.",
            route=DOCTOR_ROUTE,
        )
        db.commit()
        result[f"j{days}"] += 1
    return result


def purge_old_appointments(db: Session, now: Optional[datetime] = None) -> int:
    """Efface les rendez-vous passés depuis plus de `RETENTION_DAYS`
    (données de santé : on ne les garde pas plus que nécessaire)."""
    now = now or datetime.utcnow()
    limit = now - timedelta(days=rules.RETENTION_DAYS)
    count = db.query(MedecinAppointment).filter(MedecinAppointment.starts_at < limit).delete(synchronize_session=False)
    db.query(MedecinBlock).filter(MedecinBlock.ends_at < limit).delete(synchronize_session=False)
    db.commit()
    return count
