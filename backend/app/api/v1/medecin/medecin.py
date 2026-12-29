"""Honam Médecin — rendez-vous (lot 2, cahier v4.0 section 11.13).

Deux publics :

- ``/medecin/...`` : le patient (recherche, fiche, réservation en deux
  gestes, mes rendez-vous, déplacer et annuler jusqu'à 2 h avant) ;
- ``/medecin/doctor/...`` : le médecin dont l'agenda a été ouvert par un
  commercial (agenda, horaires, rendez-vous pris par téléphone, moments
  bloqués, absences).

Toutes les routes passent par `require_service_module` : service fermé par
l'équipe (module `honam_medecin`, éteint par défaut) ou compte d'un pays où
il n'est pas permis (Europe : HDS) → 404. Le routeur est en plus réservé aux
18 ans et plus (`require_adult`, posé dans api/router.py).

Ce que voit chacun est découpé ici :
- le patient ne voit jamais les autres patients ni les moments bloqués (un
  créneau pris ou bloqué n'existe simplement pas pour lui) ;
- le médecin voit le nom du patient (ou du proche), une partie de son
  numéro (MED-03), « première visite » ; jamais de motif (MED-05) ;
- aucun prix ni paiement de l'abonnement : son état seulement.
"""
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.core.countries import country_of_phone
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import MedecinAppointment, MedecinBlock, MedecinConsent, MedecinDoctor, User
from app.services.honam.rules import city_served_key, distance_km
from app.services.medecin import jobs, rules
from app.services.modules.service_switch import MEDECIN_COUNTRIES, require_service_module

router = APIRouter(prefix="/medecin", tags=["Honam Médecin"])

SLUG = "honam_medecin"


# ── Accès ───────────────────────────────────────────────────────────────


def _user(db: Session, current_user: dict) -> User:
    return require_service_module(db, current_user["user_id"], SLUG)


def _my_doctor(db: Session, user: User) -> Optional[MedecinDoctor]:
    doctor = db.query(MedecinDoctor).filter(MedecinDoctor.user_id == user.id).first()
    if doctor is None or doctor.status != "ACTIVE" or doctor.country not in MEDECIN_COUNTRIES:
        return None
    return doctor


def _doctor_or_404(db: Session, current_user: dict) -> MedecinDoctor:
    """L'espace médecin n'existe que pour un compte ouvert par un commercial
    (MED-04). Pour tout autre compte : 404, comme une route inconnue."""
    doctor = _my_doctor(db, _user(db, current_user))
    if doctor is None:
        raise HTTPException(status_code=404, detail="Espace médecin indisponible")
    return doctor


def _consent(db: Session, user_id: int) -> Optional[MedecinConsent]:
    row = db.query(MedecinConsent).filter(MedecinConsent.user_id == user_id).first()
    return row if row is not None and row.withdrawn_at is None else None


# ── Sérialisation ───────────────────────────────────────────────────────


def _iso_z(value: Optional[datetime]) -> Optional[str]:
    return value.isoformat() + "Z" if value else None


def _local_fields(doctor: MedecinDoctor, utc: datetime, prefix: str = "") -> dict:
    local = rules.to_local(doctor, utc)
    return {f"{prefix}date": local.date().isoformat(), f"{prefix}time": local.strftime("%H:%M")}


def _doctor_card(doctor: MedecinDoctor, *, distance: Optional[float] = None, next_slots=None) -> dict:
    return {
        "id": doctor.id,
        "name": doctor.display_name,
        "specialty": doctor.specialty,
        "cabinet": doctor.cabinet_name,
        "address": doctor.address,
        "quarter": doctor.quarter,
        "city": doctor.city,
        "country": doctor.country,
        "latitude": doctor.latitude,
        "longitude": doctor.longitude,
        "distance_km": round(distance, 1) if distance is not None else None,
        "consultation_price": doctor.consultation_price,
        "currency": doctor.currency,
        "online_booking_open": bool(doctor.online_booking_open),
        "next_slots": [s.strftime("%Y-%m-%dT%H:%M") for s in (next_slots or [])],
    }


def _patient_appointment(db: Session, appointment: MedecinAppointment, now: datetime) -> dict:
    doctor = db.get(MedecinDoctor, appointment.doctor_id)
    return {
        "id": appointment.id,
        "status": appointment.status,
        "starts_at": _iso_z(appointment.starts_at),
        **_local_fields(doctor, appointment.starts_at),
        "duration_minutes": int((appointment.ends_at - appointment.starts_at).total_seconds() // 60),
        "for_relative": bool(appointment.for_relative),
        "relative_name": appointment.relative_name,
        "doctor": _doctor_card(doctor),
        "can_change": rules.patient_can_change(appointment, now),
        "is_past": appointment.starts_at <= now or appointment.status != "BOOKED",
    }


def _doctor_appointment(db: Session, appointment: MedecinAppointment, doctor: MedecinDoctor, now: datetime) -> dict:
    """Ce que le cabinet voit : un nom et une partie du numéro (MED-03).
    L'identifiant du compte sert à « Écrire » et « Appeler » par Pokou."""
    name, masked = None, None
    if appointment.source == "PHONE":
        name, masked = appointment.contact_name, appointment.contact_phone
    else:
        patient = db.get(User, appointment.patient_user_id) if appointment.patient_user_id else None
        holder = (patient.full_name or "").strip() if patient else ""
        name = appointment.relative_name if appointment.for_relative else (holder or None)
        masked = rules.mask_phone(patient.phone if patient else None)
    return {
        "id": appointment.id,
        "source": appointment.source,
        "status": appointment.status,
        "starts_at": _iso_z(appointment.starts_at),
        **_local_fields(doctor, appointment.starts_at),
        "end_time": rules.to_local(doctor, appointment.ends_at).strftime("%H:%M"),
        "name": name,
        "phone": masked,
        "for_relative": bool(appointment.for_relative),
        "first_visit": bool(appointment.first_visit),
        "is_new": appointment.source == "ONLINE" and appointment.seen_by_doctor_at is None,
        "patient_user_id": appointment.patient_user_id if appointment.source == "ONLINE" else None,
        "can_mark_absent": appointment.status == "BOOKED" and appointment.starts_at <= now,
    }


def _subscription_json(doctor: MedecinDoctor, now: datetime) -> dict:
    """L'état seulement — ni prix ni lien de paiement (BM-06, CGV C10)."""
    return {
        "state": rules.subscription_state(doctor, now),
        "trial_until": _iso_z(doctor.trial_until),
        "paid_until": _iso_z(doctor.paid_until),
        "ends_at": _iso_z(rules.subscription_end(doctor)),
        "listed": rules.is_listed(doctor, now),
    }


def _doctor_profile(doctor: MedecinDoctor, now: datetime) -> dict:
    return {
        **_doctor_card(doctor),
        "ordre_number": doctor.ordre_number,
        "ordre_verified_at": _iso_z(doctor.ordre_verified_at),
        "commercial_name": doctor.commercial_name,
        "weekly_hours": doctor.weekly_hours or rules.DEFAULT_HOURS,
        "slot_minutes": doctor.slot_minutes,
        "booking_cutoff_minutes": doctor.booking_cutoff_minutes,
        "onboarded": doctor.onboarded_at is not None,
        "subscription": _subscription_json(doctor, now),
    }


# ── Statut et consentement ──────────────────────────────────────────────


@router.get("/status")
def status(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Ce que l'application doit montrer. 404 quand le service est fermé :
    l'application n'affiche alors rien de Honam Médecin."""
    user = _user(db, current_user)
    doctor = _my_doctor(db, user)
    now = datetime.utcnow()
    return {
        "open": True,
        "consent": _consent(db, user.id) is not None,
        "consent_version": rules.CONSENT_VERSION,
        "specialties": list(rules.SPECIALTIES),
        "is_doctor": doctor is not None,
        "doctor": _doctor_profile(doctor, now) if doctor else None,
    }


class ConsentBody(BaseModel):
    accept: bool


@router.post("/consent")
def give_consent(body: ConsentBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'accord exprès avant la première réservation, horodaté."""
    user = _user(db, current_user)
    if not body.accept:
        raise HTTPException(status_code=400, detail="Accord requis pour réserver")
    row = db.query(MedecinConsent).filter(MedecinConsent.user_id == user.id).first()
    now = datetime.utcnow()
    if row is None:
        db.add(MedecinConsent(user_id=user.id, version=rules.CONSENT_VERSION, consented_at=now))
    else:
        row.version, row.consented_at, row.withdrawn_at = rules.CONSENT_VERSION, now, None
    db.commit()
    return {"consent": True, "consented_at": _iso_z(now)}


@router.delete("/consent")
def withdraw_consent(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Retirer son accord : plus de nouvelle réservation ; les rendez-vous
    déjà pris restent (le patient peut les annuler)."""
    user = _user(db, current_user)
    row = db.query(MedecinConsent).filter(MedecinConsent.user_id == user.id).first()
    if row is not None and row.withdrawn_at is None:
        row.withdrawn_at = datetime.utcnow()
        db.commit()
    return {"consent": False}


# ── Recherche et fiche (RDV-1) ──────────────────────────────────────────


@router.get("/doctors")
def search_doctors(
    q: Optional[str] = Query(None, max_length=80),
    specialty: Optional[str] = Query(None, max_length=24),
    city: Optional[str] = Query(None, max_length=80),
    country: Optional[str] = Query(None, min_length=2, max_length=2),
    lat: Optional[float] = None,
    lng: Optional[float] = None,
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """Les médecins abonnés, du plus proche au plus loin, chacun avec ses
    prochains créneaux libres. Pas de mise en avant payante : sans
    position, l'ordre alphabétique, le seul qui ne favorise personne.
    `country` : un médecin d'un autre pays d'Afrique (pour un proche)."""
    user = _user(db, current_user)
    wanted = (country or country_of_phone(user.phone) or "").upper()
    if wanted not in MEDECIN_COUNTRIES:
        return {"items": []}
    if specialty and specialty not in rules.SPECIALTIES:
        raise HTTPException(status_code=422, detail="Spécialité inconnue")
    now = datetime.utcnow()
    needle = city_served_key(q) if q and q.strip() else None
    city_key = city_served_key(city) if city and city.strip() else None
    rows = []
    for doctor in db.query(MedecinDoctor).filter(MedecinDoctor.country == wanted).all():
        if not rules.is_listed(doctor, now):
            continue
        if specialty and doctor.specialty != specialty:
            continue
        if city_key and city_key not in city_served_key(doctor.city):
            continue
        if needle:
            haystack = " ".join(filter(None, (
                doctor.display_name, doctor.cabinet_name, doctor.quarter, doctor.city, doctor.address,
                doctor.specialty, _SPECIALTY_WORDS.get(doctor.specialty, ""),
            )))
            if needle not in city_served_key(haystack):
                continue
        distance = (
            distance_km(lat, lng, doctor.latitude, doctor.longitude)
            if None not in (lat, lng, doctor.latitude, doctor.longitude) else None
        )
        rows.append((distance, doctor))
    rows.sort(key=lambda r: (r[0] if r[0] is not None else float("inf"), r[1].display_name.lower()))
    items = []
    for distance, doctor in rows[:40]:
        today = rules.to_local(doctor, now).date()
        slots = rules.free_slots(
            db, doctor, today, rules.NEXT_SLOTS_SCAN_DAYS, now, limit=rules.NEXT_SLOTS_COUNT,
        ) if doctor.online_booking_open else []
        items.append(_doctor_card(doctor, distance=distance, next_slots=slots))
    return {"items": items}


#: Pour que « pédiatre » ou « dentiste » trouvent un médecin par la loupe.
_SPECIALTY_WORDS = {
    "GENERALIST": "généraliste generaliste médecin general",
    "PEDIATRICIAN": "pédiatre pediatre enfant",
    "GYNECOLOGIST": "gynécologue gynecologue",
    "DENTIST": "dentiste dents",
    "OPHTHALMOLOGIST": "ophtalmologue yeux",
    "CARDIOLOGIST": "cardiologue coeur",
    "DERMATOLOGIST": "dermatologue peau",
    "ENT": "orl",
}


def _listed_doctor(db: Session, doctor_id: int, now: datetime) -> MedecinDoctor:
    doctor = db.get(MedecinDoctor, doctor_id)
    if doctor is None or doctor.country not in MEDECIN_COUNTRIES or not rules.is_listed(doctor, now):
        raise HTTPException(status_code=404, detail="Médecin introuvable")
    return doctor


@router.get("/doctors/{doctor_id}")
def doctor_page(
    doctor_id: int,
    start: Optional[date] = None,
    days: int = Query(7, ge=1, le=14),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """La fiche et ses créneaux libres, jour par jour."""
    _user(db, current_user)
    now = datetime.utcnow()
    doctor = _listed_doctor(db, doctor_id, now)
    first = start or rules.to_local(doctor, now).date()
    slots = rules.free_slots(db, doctor, first, days, now) if doctor.online_booking_open else []
    by_day: dict[str, list[str]] = {}
    for offset in range(days):
        by_day[(first + timedelta(days=offset)).isoformat()] = []
    for slot in slots:
        by_day[slot.date().isoformat()].append(slot.strftime("%H:%M"))
    return {
        **_doctor_card(doctor, next_slots=slots[: rules.NEXT_SLOTS_COUNT]),
        "slot_minutes": doctor.slot_minutes,
        "days": [{"date": d, "slots": s} for d, s in by_day.items()],
    }


# ── Réservation (RDV-2, RDV-3) ──────────────────────────────────────────


class BookBody(BaseModel):
    doctor_id: int
    #: Heure du cabinet : « 2026-12-15T09:30 ».
    starts_at: str = Field(..., max_length=20)
    for_relative: bool = False
    relative_name: Optional[str] = Field(None, max_length=80)


def _first_visit(db: Session, doctor_id: int, user_id: int, relative_name: Optional[str]) -> bool:
    query = db.query(MedecinAppointment.id).filter(
        MedecinAppointment.doctor_id == doctor_id,
        MedecinAppointment.patient_user_id == user_id,
        MedecinAppointment.status.in_(("BOOKED", "NO_SHOW")),
    )
    if relative_name:
        query = query.filter(MedecinAppointment.relative_name == relative_name)
    else:
        query = query.filter(MedecinAppointment.for_relative.is_(False))
    return query.first() is None


def _hold(db: Session, appointment: MedecinAppointment) -> None:
    """Enregistre en comptant sur la contrainte d'unicité du créneau : si
    un autre patient l'a pris à la même seconde, c'est un 409."""
    try:
        db.commit()
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=409, detail="Ce créneau vient d'être réservé. Choisis-en un autre.")


@router.post("/appointments", status_code=201)
def book(body: BookBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Un créneau libre se réserve en une confirmation, sans validation du
    médecin (MED-01). Aucun paiement dans Pokou : la consultation se paie
    au cabinet."""
    user = _user(db, current_user)
    if _consent(db, user.id) is None:
        raise HTTPException(status_code=403, detail={
            "code": "consent_required",
            "message": "Donne ton accord avant ta première réservation.",
        })
    now = datetime.utcnow()
    doctor = _listed_doctor(db, body.doctor_id, now)
    if doctor.user_id == user.id:
        raise HTTPException(status_code=400, detail="Tu ne peux pas réserver dans ton propre agenda")
    relative = (body.relative_name or "").strip() or None
    if body.for_relative and (relative is None or len(relative) < 2):
        raise HTTPException(status_code=422, detail="Écris le nom de ton proche")
    try:
        local = rules.parse_local(body.starts_at)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    if not doctor.online_booking_open or not rules.slot_is_free(db, doctor, local, now):
        raise HTTPException(status_code=409, detail="Ce créneau n'est plus libre. Choisis-en un autre.")
    start = rules.to_utc(doctor, local)
    appointment = MedecinAppointment(
        doctor_id=doctor.id,
        source="ONLINE",
        patient_user_id=user.id,
        for_relative=bool(body.for_relative),
        relative_name=relative if body.for_relative else None,
        starts_at=start,
        ends_at=start + timedelta(minutes=doctor.slot_minutes),
        status="BOOKED",
        slot_key=rules.slot_key(doctor.id, start),
        first_visit=_first_visit(db, doctor.id, user.id, relative if body.for_relative else None),
    )
    db.add(appointment)
    _hold(db, appointment)
    jobs.tell_doctor(db, doctor, appointment, "booked")
    db.commit()
    return _patient_appointment(db, appointment, now)


@router.get("/appointments")
def my_appointments(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """RDV-4 : À venir (Réservé, Déplacer, Annuler) et Passés (Reprendre)."""
    user = _user(db, current_user)
    now = datetime.utcnow()
    rows = (
        db.query(MedecinAppointment)
        .filter(MedecinAppointment.patient_user_id == user.id)
        .order_by(MedecinAppointment.starts_at)
        .all()
    )
    upcoming = [r for r in rows if r.status == "BOOKED" and r.starts_at > now]
    past = [r for r in rows if r not in upcoming]
    past.sort(key=lambda r: r.starts_at, reverse=True)
    return {
        "upcoming": [_patient_appointment(db, r, now) for r in upcoming],
        "past": [_patient_appointment(db, r, now) for r in past[:30]],
    }


def _my_appointment(db: Session, appointment_id: int, user_id: int) -> MedecinAppointment:
    appointment = db.get(MedecinAppointment, appointment_id)
    if appointment is None or appointment.patient_user_id != user_id:
        raise HTTPException(status_code=404, detail="Rendez-vous introuvable")
    return appointment


def _too_late() -> HTTPException:
    return HTTPException(status_code=409, detail={
        "code": "too_late",
        "message": "À moins de 2 h du rendez-vous, appelle le cabinet.",
    })


class MoveBody(BaseModel):
    starts_at: str = Field(..., max_length=20)


@router.post("/appointments/{appointment_id}/move")
def move(appointment_id: int, body: MoveBody, current_user: dict = Depends(get_current_user),
         db: Session = Depends(get_db)):
    """Déplacer jusqu'à 2 h avant (MED-02) vers un autre créneau libre ; le
    médecin est prévenu."""
    user = _user(db, current_user)
    now = datetime.utcnow()
    appointment = _my_appointment(db, appointment_id, user.id)
    if not rules.patient_can_change(appointment, now):
        raise _too_late()
    doctor = db.get(MedecinDoctor, appointment.doctor_id)
    try:
        local = rules.parse_local(body.starts_at)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    if not rules.is_listed(doctor, now) or not doctor.online_booking_open or not rules.slot_is_free(
        db, doctor, local, now, ignore_appointment_id=appointment.id,
    ):
        raise HTTPException(status_code=409, detail="Ce créneau n'est plus libre. Choisis-en un autre.")
    _reschedule(appointment, doctor, rules.to_utc(doctor, local))
    _hold(db, appointment)
    jobs.tell_doctor(db, doctor, appointment, "moved")
    db.commit()
    return _patient_appointment(db, appointment, now)


def _reschedule(appointment: MedecinAppointment, doctor: MedecinDoctor, start: datetime) -> None:
    duration = appointment.ends_at - appointment.starts_at
    appointment.starts_at = start
    appointment.ends_at = start + duration
    appointment.slot_key = rules.slot_key(doctor.id, start)
    appointment.moved_count = (appointment.moved_count or 0) + 1
    # Les rappels repartent pour la nouvelle heure.
    appointment.reminder_eve_sent_at = None
    appointment.reminder_2h_sent_at = None


@router.post("/appointments/{appointment_id}/cancel")
def cancel(appointment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Annuler jusqu'à 2 h avant ; le créneau redevient libre aussitôt et le
    médecin est prévenu."""
    user = _user(db, current_user)
    now = datetime.utcnow()
    appointment = _my_appointment(db, appointment_id, user.id)
    if not rules.patient_can_change(appointment, now):
        raise _too_late()
    doctor = db.get(MedecinDoctor, appointment.doctor_id)
    appointment.status = "CANCELLED_PATIENT"
    appointment.slot_key = None
    appointment.cancelled_at = now
    db.commit()
    jobs.tell_doctor(db, doctor, appointment, "cancelled")
    db.commit()
    return _patient_appointment(db, appointment, now)


# ── Espace médecin ──────────────────────────────────────────────────────


def _day_summary(db: Session, doctor: MedecinDoctor, day: date, now: datetime) -> dict:
    """Le jour du médecin : ses créneaux (libres, réservés, pris par
    téléphone, bloqués) et les rendez-vous hors horaires."""
    start_utc = rules.to_utc(doctor, datetime.combine(day, datetime.min.time()))
    end_utc = start_utc + timedelta(days=1)
    appointments = (
        db.query(MedecinAppointment)
        .filter(
            MedecinAppointment.doctor_id == doctor.id,
            MedecinAppointment.status.in_(("BOOKED", "NO_SHOW")),
            MedecinAppointment.starts_at >= start_utc,
            MedecinAppointment.starts_at < end_utc,
        )
        .order_by(MedecinAppointment.starts_at)
        .all()
    )
    blocks = (
        db.query(MedecinBlock)
        .filter(MedecinBlock.doctor_id == doctor.id, MedecinBlock.starts_at < end_utc, MedecinBlock.ends_at > start_utc)
        .order_by(MedecinBlock.starts_at)
        .all()
    )
    step = timedelta(minutes=doctor.slot_minutes)
    entries = []
    used = set()
    for local_start in rules.day_slot_starts(doctor, day):
        slot_utc = rules.to_utc(doctor, local_start)
        slot_end = slot_utc + step
        hit = next((a for a in appointments if a.starts_at < slot_end and a.ends_at > slot_utc), None)
        if hit is not None:
            if hit.id in used:
                continue
            used.add(hit.id)
            entries.append({"kind": "APPOINTMENT", "time": rules.to_local(doctor, hit.starts_at).strftime("%H:%M"),
                            "appointment": _doctor_appointment(db, hit, doctor, now)})
            continue
        block = next((b for b in blocks if b.starts_at < slot_end and b.ends_at > slot_utc), None)
        if block is not None:
            entries.append({"kind": "BLOCKED", "time": local_start.strftime("%H:%M"), "block_id": block.id,
                            "label": block.label, "block_kind": block.kind})
            continue
        entries.append({"kind": "FREE", "time": local_start.strftime("%H:%M"),
                        "bookable": bool(doctor.online_booking_open)
                        and slot_utc >= now + timedelta(minutes=doctor.booking_cutoff_minutes)})
    for appointment in appointments:
        if appointment.id not in used:
            entries.append({"kind": "APPOINTMENT", "time": rules.to_local(doctor, appointment.starts_at).strftime("%H:%M"),
                            "appointment": _doctor_appointment(db, appointment, doctor, now)})
    entries.sort(key=lambda e: e["time"])
    booked = [a for a in appointments if a.status == "BOOKED"]
    upcoming = [a for a in booked if a.starts_at >= now]
    nxt = upcoming[0] if upcoming else None
    return {
        "date": day.isoformat(),
        "appointments": len(booked),
        "free": sum(1 for e in entries if e["kind"] == "FREE"),
        "new_online": sum(1 for a in booked if a.source == "ONLINE" and a.seen_by_doctor_at is None),
        "next": _doctor_appointment(db, nxt, doctor, now) if nxt else None,
        "entries": entries,
    }


@router.get("/doctor/me")
def doctor_me(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'espace médecin : profil, abonnement (état seul) et la journée."""
    doctor = _doctor_or_404(db, current_user)
    now = datetime.utcnow()
    today = rules.to_local(doctor, now).date()
    return {**_doctor_profile(doctor, now), "today": _day_summary(db, doctor, today, now)}


@router.get("/doctor/agenda")
def doctor_agenda(
    day: Optional[date] = Query(None, alias="date"),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    doctor = _doctor_or_404(db, current_user)
    now = datetime.utcnow()
    return _day_summary(db, doctor, day or rules.to_local(doctor, now).date(), now)


@router.get("/doctor/week")
def doctor_week(
    start: Optional[date] = None,
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """La semaine entière (Tablette 2), du lundi au dimanche."""
    doctor = _doctor_or_404(db, current_user)
    now = datetime.utcnow()
    first = start or rules.to_local(doctor, now).date()
    first = first - timedelta(days=first.weekday())
    return {
        "start": first.isoformat(),
        "days": [_day_summary(db, doctor, first + timedelta(days=i), now) for i in range(7)],
    }


class ProfileBody(BaseModel):
    specialty: Optional[str] = Field(None, max_length=24)
    cabinet_name: Optional[str] = Field(None, max_length=120)
    address: Optional[str] = Field(None, min_length=3, max_length=255)
    quarter: Optional[str] = Field(None, max_length=80)
    city: Optional[str] = Field(None, min_length=2, max_length=80)
    consultation_price: Optional[int] = Field(None, ge=0, le=5_000_000)


@router.put("/doctor/profile")
def update_profile(body: ProfileBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """M0 : spécialité, adresse du cabinet, prix de la consultation. Le
    numéro de l'Ordre, vérifié par le commercial, ne se change pas ici."""
    doctor = _doctor_or_404(db, current_user)
    if body.specialty is not None and body.specialty not in rules.SPECIALTIES:
        raise HTTPException(status_code=422, detail="Spécialité inconnue")
    for field in ("specialty", "cabinet_name", "address", "quarter", "city", "consultation_price"):
        value = getattr(body, field)
        if value is not None:
            setattr(doctor, field, value.strip() if isinstance(value, str) else value)
    db.commit()
    return _doctor_profile(doctor, datetime.utcnow())


class HoursBody(BaseModel):
    weekly_hours: dict
    slot_minutes: int
    booking_cutoff_minutes: int
    online_booking_open: Optional[bool] = None


@router.put("/doctor/hours")
def update_hours(body: HoursBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """M2 : jours et heures, durée d'une consultation, « Réserver jusqu'à ».
    Les rendez-vous déjà pris ne bougent pas."""
    doctor = _doctor_or_404(db, current_user)
    if body.slot_minutes not in rules.SLOT_CHOICES:
        raise HTTPException(status_code=422, detail="Durée de consultation invalide")
    if body.booking_cutoff_minutes not in rules.CUTOFF_CHOICES:
        raise HTTPException(status_code=422, detail="Délai de réservation invalide")
    try:
        doctor.weekly_hours = rules.validate_hours(body.weekly_hours)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    doctor.slot_minutes = body.slot_minutes
    doctor.booking_cutoff_minutes = body.booking_cutoff_minutes
    if body.online_booking_open is not None:
        doctor.online_booking_open = body.online_booking_open
    doctor.onboarded_at = doctor.onboarded_at or datetime.utcnow()
    db.commit()
    return _doctor_profile(doctor, datetime.utcnow())


class OnlineBody(BaseModel):
    open: bool


@router.put("/doctor/online")
def set_online(body: OnlineBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    doctor = _doctor_or_404(db, current_user)
    doctor.online_booking_open = body.open
    db.commit()
    return {"online_booking_open": doctor.online_booking_open}


class PhoneBookingBody(BaseModel):
    starts_at: str = Field(..., max_length=20)
    name: str = Field(..., min_length=2, max_length=80)
    phone: Optional[str] = Field(None, max_length=32)
    duration_minutes: Optional[int] = Field(None, ge=5, le=240)


@router.post("/doctor/appointments", status_code=201)
def add_phone_appointment(body: PhoneBookingBody, current_user: dict = Depends(get_current_user),
                          db: Session = Depends(get_db)):
    """« Ajouter un rendez-vous » pris par téléphone : à n'importe quelle
    heure, tant qu'il ne chevauche pas un autre rendez-vous."""
    doctor = _doctor_or_404(db, current_user)
    try:
        local = rules.parse_local(body.starts_at)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    start = rules.to_utc(doctor, local)
    end = start + timedelta(minutes=body.duration_minutes or doctor.slot_minutes)
    if rules.conflicts(db, doctor, start, end, include_blocks=False):
        raise HTTPException(status_code=409, detail="Un rendez-vous occupe déjà ce moment")
    appointment = MedecinAppointment(
        doctor_id=doctor.id, source="PHONE", contact_name=body.name.strip(),
        contact_phone=(body.phone or "").strip() or None, starts_at=start, ends_at=end,
        status="BOOKED", slot_key=rules.slot_key(doctor.id, start), first_visit=False,
        seen_by_doctor_at=datetime.utcnow(),
    )
    db.add(appointment)
    _hold(db, appointment)
    return _doctor_appointment(db, appointment, doctor, datetime.utcnow())


def _doctor_appointment_row(db: Session, doctor: MedecinDoctor, appointment_id: int) -> MedecinAppointment:
    appointment = db.get(MedecinAppointment, appointment_id)
    if appointment is None or appointment.doctor_id != doctor.id:
        raise HTTPException(status_code=404, detail="Rendez-vous introuvable")
    return appointment


@router.get("/doctor/appointments/{appointment_id}")
def doctor_appointment(appointment_id: int, current_user: dict = Depends(get_current_user),
                       db: Session = Depends(get_db)):
    """M3 : le rendez-vous. L'ouvrir le marque comme vu."""
    doctor = _doctor_or_404(db, current_user)
    appointment = _doctor_appointment_row(db, doctor, appointment_id)
    if appointment.seen_by_doctor_at is None:
        appointment.seen_by_doctor_at = datetime.utcnow()
        db.commit()
    return _doctor_appointment(db, appointment, doctor, datetime.utcnow())


@router.post("/doctor/appointments/{appointment_id}/move")
def doctor_move(appointment_id: int, body: MoveBody, current_user: dict = Depends(get_current_user),
                db: Session = Depends(get_db)):
    """Le médecin déplace un rendez-vous ; le patient est prévenu."""
    doctor = _doctor_or_404(db, current_user)
    appointment = _doctor_appointment_row(db, doctor, appointment_id)
    now = datetime.utcnow()
    if appointment.status != "BOOKED":
        raise HTTPException(status_code=409, detail="Ce rendez-vous n'est plus en cours")
    try:
        local = rules.parse_local(body.starts_at)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    start = rules.to_utc(doctor, local)
    if start <= now:
        raise HTTPException(status_code=422, detail="Choisis un moment à venir")
    duration = appointment.ends_at - appointment.starts_at
    if rules.conflicts(db, doctor, start, start + duration, ignore_appointment_id=appointment.id):
        raise HTTPException(status_code=409, detail="Ce moment est déjà pris ou bloqué")
    _reschedule(appointment, doctor, start)
    _hold(db, appointment)
    jobs.tell_patient(db, doctor, appointment, "moved")
    db.commit()
    return _doctor_appointment(db, appointment, doctor, now)


@router.post("/doctor/appointments/{appointment_id}/cancel")
def doctor_cancel(appointment_id: int, current_user: dict = Depends(get_current_user),
                  db: Session = Depends(get_db)):
    """Le médecin annule ; le patient est prévenu tout de suite."""
    doctor = _doctor_or_404(db, current_user)
    appointment = _doctor_appointment_row(db, doctor, appointment_id)
    if appointment.status != "BOOKED":
        raise HTTPException(status_code=409, detail="Ce rendez-vous n'est plus en cours")
    appointment.status = "CANCELLED_DOCTOR"
    appointment.slot_key = None
    appointment.cancelled_at = datetime.utcnow()
    db.commit()
    jobs.tell_patient(db, doctor, appointment, "cancelled")
    db.commit()
    return _doctor_appointment(db, appointment, doctor, datetime.utcnow())


@router.post("/doctor/appointments/{appointment_id}/absent")
def doctor_absent(appointment_id: int, current_user: dict = Depends(get_current_user),
                  db: Session = Depends(get_db)):
    """« Absent » : seulement après l'heure du rendez-vous."""
    doctor = _doctor_or_404(db, current_user)
    appointment = _doctor_appointment_row(db, doctor, appointment_id)
    now = datetime.utcnow()
    if appointment.status != "BOOKED" or appointment.starts_at > now:
        raise HTTPException(status_code=409, detail="À marquer après l'heure du rendez-vous")
    appointment.status = "NO_SHOW"
    db.commit()
    return _doctor_appointment(db, appointment, doctor, now)


class BlockBody(BaseModel):
    #: BLOCK (un moment) | ABSENCE (congés, formation : plusieurs jours).
    kind: str = Field("BLOCK", pattern="^(BLOCK|ABSENCE)$")
    starts_at: str = Field(..., max_length=20)
    ends_at: str = Field(..., max_length=20)
    label: Optional[str] = Field(None, max_length=80)


@router.post("/doctor/blocks", status_code=201)
def add_block(body: BlockBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Bloquer un moment » : sur des créneaux libres (un rendez-vous pris se
    déplace ou s'annule d'abord). « Ajouter une absence » : les créneaux se
    ferment et les patients déjà réservés sont prévenus — leur rendez-vous
    est annulé, ils peuvent en reprendre un autre."""
    doctor = _doctor_or_404(db, current_user)
    try:
        start = rules.to_utc(doctor, rules.parse_local(body.starts_at))
        end = rules.to_utc(doctor, rules.parse_local(body.ends_at))
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
    if end <= start or end - start > timedelta(days=62):
        raise HTTPException(status_code=422, detail="Période invalide")
    affected = (
        db.query(MedecinAppointment)
        .filter(
            MedecinAppointment.doctor_id == doctor.id,
            MedecinAppointment.status == "BOOKED",
            MedecinAppointment.starts_at < end,
            MedecinAppointment.ends_at > start,
        )
        .all()
    )
    if body.kind == "BLOCK" and affected:
        raise HTTPException(status_code=409, detail="Un rendez-vous est pris à ce moment : déplace-le ou annule-le d'abord")
    block = MedecinBlock(doctor_id=doctor.id, kind=body.kind, starts_at=start, ends_at=end,
                         label=(body.label or "").strip() or None)
    db.add(block)
    now = datetime.utcnow()
    for appointment in affected:
        appointment.status = "CANCELLED_DOCTOR"
        appointment.slot_key = None
        appointment.cancelled_at = now
    db.commit()
    for appointment in affected:
        jobs.tell_patient(db, doctor, appointment, "absence")
    db.commit()
    return {
        "id": block.id, "kind": block.kind, "label": block.label,
        **_local_fields(doctor, block.starts_at, "start_"), **_local_fields(doctor, block.ends_at, "end_"),
        "cancelled_appointments": len(affected),
    }


@router.get("/doctor/blocks")
def list_blocks(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    doctor = _doctor_or_404(db, current_user)
    now = datetime.utcnow()
    rows = (
        db.query(MedecinBlock)
        .filter(MedecinBlock.doctor_id == doctor.id, MedecinBlock.ends_at > now)
        .order_by(MedecinBlock.starts_at)
        .all()
    )
    return {"items": [
        {"id": b.id, "kind": b.kind, "label": b.label,
         **_local_fields(doctor, b.starts_at, "start_"), **_local_fields(doctor, b.ends_at, "end_")}
        for b in rows
    ]}


@router.delete("/doctor/blocks/{block_id}")
def delete_block(block_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    doctor = _doctor_or_404(db, current_user)
    block = db.get(MedecinBlock, block_id)
    if block is None or block.doctor_id != doctor.id:
        raise HTTPException(status_code=404, detail="Moment introuvable")
    db.delete(block)
    db.commit()
    return {"ok": True}


# ── Paiement confirmé (appelé par confirm_payment) ──────────────────────


def apply_confirmed_payment(db: Session, payment) -> dict | None:
    """Le lien de paiement envoyé par le commercial a été payé : l'abonnement
    est prolongé (BM-06 : activation à la confirmation, par le webhook)."""
    if payment.kind != "MEDECIN_AGENDA_SUB":
        return None
    metadata = payment.metadata_json or {}
    doctor = db.get(MedecinDoctor, metadata.get("doctor_id"))
    if doctor is None:
        return None
    until = rules.extend_subscription(doctor, metadata.get("plan") or "MONTHLY", datetime.utcnow())
    return {"doctor_id": doctor.id, "paid_until": until.isoformat()}
