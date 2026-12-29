"""Console — Honam Médecin.

Ce que l'équipe fait pour exploiter le service :

- ouvrir l'agenda d'un médecin (le commercial a vu la carte de l'Ordre au
  cabinet, MED-04), le désactiver ou le réactiver avec un motif ; verser
  des pièces à son dossier ;
- suivre les abonnements (3 mois offerts, puis 10 000 FCFA par mois ou
  100 000 FCFA par an, CGV C10) : créer le lien de paiement que le
  commercial envoie, ou enregistrer un paiement reçu autrement ;
- voir la liste des rendez-vous SANS données de santé : ni nom de patient,
  ni proche, ni numéro — le médecin, la date, l'état, la source.

Chaque geste écrit une ligne d'audit. L'ouverture du service lui-même se
fait dans Modules (`honam_medecin`, fermé par défaut).
"""
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import APIRouter, Depends, File, Form, HTTPException, Query, Request, UploadFile
from pydantic import BaseModel, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.api.v1.modules.common import payment_json
from app.core.countries import country_config, world
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import (
    AppModule, AuditLog, MedecinAppointment, MedecinDoctor, MedecinDoctorPiece, MessageType, User,
)
from app.services.medecin import jobs, rules
from app.services.modules.service_switch import MEDECIN_COUNTRIES
from app.utils.phone import normalize_e164

router = APIRouter(prefix="/admin/medecin", tags=["Administration · Honam Médecin"])


def _iso(value) -> Optional[str]:
    return value.isoformat() if value else None


def _label(user: Optional[User]) -> Optional[str]:
    if user is None:
        return None
    return user.full_name or user.email or user.phone or f"#{user.id}"


def _like(q: str) -> str:
    escaped = q.strip().replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
    return f"%{escaped}%"


def _doctor_row(db: Session, doctor: MedecinDoctor, now: datetime) -> dict:
    user = db.get(User, doctor.user_id)
    return {
        "id": doctor.id,
        "user_id": doctor.user_id,
        "name": doctor.display_name,
        "phone": user.phone if user else None,
        "specialty": doctor.specialty,
        "country": doctor.country,
        "city": doctor.city,
        "quarter": doctor.quarter,
        "status": doctor.status,
        "status_reason": doctor.status_reason,
        "ordre_number": doctor.ordre_number,
        "commercial_name": doctor.commercial_name,
        "subscription_state": rules.subscription_state(doctor, now),
        "trial_until": _iso(doctor.trial_until),
        "paid_until": _iso(doctor.paid_until),
        "subscription_plan": doctor.subscription_plan,
        "subscription_ends_at": _iso(rules.subscription_end(doctor)),
        "listed": rules.is_listed(doctor, now),
        "created_at": _iso(doctor.created_at),
    }


@router.get("/overview")
def overview(user: User = Depends(require_permission("medecin.view")), db: Session = Depends(get_db)):
    now = datetime.utcnow()
    module = db.query(AppModule).filter(AppModule.slug == "honam_medecin").first()
    doctors = db.query(MedecinDoctor).all()
    states: dict[str, int] = {}
    for doctor in doctors:
        if doctor.status == "ACTIVE":
            state = rules.subscription_state(doctor, now)
            states[state] = states.get(state, 0) + 1
    week = now + timedelta(days=7)
    return {
        "module_enabled": bool(module and module.is_enabled),
        "module_exists": module is not None,
        "countries": sorted(MEDECIN_COUNTRIES),
        "doctors": {
            "active": sum(1 for d in doctors if d.status == "ACTIVE"),
            "suspended": sum(1 for d in doctors if d.status != "ACTIVE"),
            "by_subscription": states,
        },
        "appointments_next_7_days": db.query(func.count(MedecinAppointment.id)).filter(
            MedecinAppointment.status == "BOOKED", MedecinAppointment.starts_at >= now,
            MedecinAppointment.starts_at < week).scalar() or 0,
        "prices_fcfa": rules.PLAN_PRICES_FCFA,
    }


@router.get("/doctors")
def list_doctors(
    q: Optional[str] = Query(None, max_length=80),
    status: Optional[str] = Query(None, pattern="^(ACTIVE|SUSPENDED)$"),
    subscription: Optional[str] = Query(None, pattern="^(OFFERED|ACTIVE|LATE)$"),
    page: int = Query(1, ge=1),
    size: int = Query(25, ge=1, le=100),
    user: User = Depends(require_permission("medecin.view")),
    db: Session = Depends(get_db),
):
    now = datetime.utcnow()
    query = db.query(MedecinDoctor).join(User, User.id == MedecinDoctor.user_id)
    if q:
        like = _like(q)
        query = query.filter(or_(
            MedecinDoctor.display_name.ilike(like, escape="\\"), MedecinDoctor.city.ilike(like, escape="\\"),
            MedecinDoctor.ordre_number.ilike(like, escape="\\"), User.phone.ilike(like, escape="\\"),
        ))
    if status:
        query = query.filter(MedecinDoctor.status == status)
    rows = query.order_by(MedecinDoctor.created_at.desc()).all()
    if subscription:
        rows = [d for d in rows if d.status == "ACTIVE" and rules.subscription_state(d, now) == subscription]
    total = len(rows)
    rows = rows[(page - 1) * size: page * size]
    return {"items": [_doctor_row(db, d, now) for d in rows], "total": total, "page": page, "size": size}


def _doctor(db: Session, doctor_id: int) -> MedecinDoctor:
    doctor = db.get(MedecinDoctor, doctor_id)
    if doctor is None:
        raise HTTPException(status_code=404, detail="Médecin introuvable")
    return doctor


@router.get("/doctors/{doctor_id}")
def doctor_detail(doctor_id: int, user: User = Depends(require_permission("medecin.view")),
                  db: Session = Depends(get_db)):
    now = datetime.utcnow()
    doctor = _doctor(db, doctor_id)
    pieces = db.query(MedecinDoctorPiece).filter(MedecinDoctorPiece.doctor_id == doctor.id).order_by(
        MedecinDoctorPiece.created_at.desc()).all()
    uploaders = {u.id: u for u in db.query(User).filter(User.id.in_({p.uploaded_by_id for p in pieces} | {
        doctor.ordre_verified_by_id})).all()}
    counts = dict(
        db.query(MedecinAppointment.status, func.count(MedecinAppointment.id))
        .filter(MedecinAppointment.doctor_id == doctor.id)
        .group_by(MedecinAppointment.status)
        .all()
    )
    audits = (
        db.query(AuditLog)
        .filter(AuditLog.entity_type == "medecin_doctor", AuditLog.entity_id == doctor.id)
        .order_by(AuditLog.created_at.desc())
        .limit(30)
        .all()
    )
    actors = {u.id: u for u in db.query(User).filter(User.id.in_({a.user_id for a in audits})).all()}
    return {
        **_doctor_row(db, doctor, now),
        "cabinet_name": doctor.cabinet_name,
        "address": doctor.address,
        "latitude": doctor.latitude,
        "longitude": doctor.longitude,
        "consultation_price": doctor.consultation_price,
        "currency": doctor.currency,
        "ordre_verified_at": _iso(doctor.ordre_verified_at),
        "ordre_verified_by": _label(uploaders.get(doctor.ordre_verified_by_id)),
        "slot_minutes": doctor.slot_minutes,
        "online_booking_open": bool(doctor.online_booking_open),
        "onboarded_at": _iso(doctor.onboarded_at),
        "appointments_by_status": counts,
        "pieces": [{
            "id": p.id, "kind": p.kind, "note": p.note, "media_id": p.media_asset_id,
            "uploaded_by": _label(uploaders.get(p.uploaded_by_id)), "created_at": _iso(p.created_at),
        } for p in pieces],
        "team_actions": [{
            "action": a.action, "actor": _label(actors.get(a.user_id)),
            "reason": (a.changes or {}).get("reason") if isinstance(a.changes, dict) else None,
            "at": _iso(a.created_at),
        } for a in audits],
    }


class DoctorCreate(BaseModel):
    #: Le numéro du compte Pokou du médecin (il a déjà installé l'appli).
    phone: str = Field(..., min_length=6, max_length=32)
    display_name: str = Field(..., min_length=3, max_length=120)
    specialty: str = Field(..., max_length=24)
    ordre_number: str = Field(..., min_length=3, max_length=40)
    #: Case à cocher obligatoire : « J'ai vu la carte de l'Ordre au cabinet ».
    ordre_card_seen: bool
    commercial_name: str = Field(..., min_length=2, max_length=80)
    cabinet_name: Optional[str] = Field(None, max_length=120)
    address: str = Field(..., min_length=3, max_length=255)
    quarter: Optional[str] = Field(None, max_length=80)
    city: str = Field(..., min_length=2, max_length=80)
    country: str = Field(..., min_length=2, max_length=2)
    latitude: Optional[float] = Field(None, ge=-90, le=90)
    longitude: Optional[float] = Field(None, ge=-180, le=180)
    consultation_price: Optional[int] = Field(None, ge=0, le=5_000_000)


@router.post("/doctors", status_code=201)
def create_doctor(body: DoctorCreate, request: Request, user: User = Depends(require_permission("medecin.manage")),
                  db: Session = Depends(get_db)):
    """Ouvrir l'agenda d'un médecin, au cabinet, avec le commercial. Jamais
    sans la carte de l'Ordre vue sur place."""
    country = body.country.upper()
    if country not in MEDECIN_COUNTRIES:
        raise HTTPException(status_code=422, detail="Agenda réservé aux médecins d'Afrique (pas d'Europe : HDS)")
    if not body.ordre_card_seen:
        raise HTTPException(status_code=422, detail="La carte de l'Ordre doit avoir été vue sur place")
    if body.specialty not in rules.SPECIALTIES:
        raise HTTPException(status_code=422, detail="Spécialité inconnue")
    phone = normalize_e164(body.phone, country)
    target = db.query(User).filter(User.phone == phone).first() if phone else None
    if target is None:
        raise HTTPException(status_code=404, detail="Aucun compte Pokou avec ce numéro : le médecin installe d'abord l'appli")
    if db.query(MedecinDoctor.id).filter(MedecinDoctor.user_id == target.id).first():
        raise HTTPException(status_code=409, detail="Ce compte a déjà un agenda")
    now = datetime.utcnow()
    currency = (country_config(db, country).get("currency") or world().get(country, {}).get("currency") or "XOF")
    doctor = MedecinDoctor(
        user_id=target.id, country=country, utc_offset_minutes=rules.offset_for(country),
        display_name=body.display_name.strip(), specialty=body.specialty, ordre_number=body.ordre_number.strip(),
        ordre_verified_at=now, ordre_verified_by_id=user.id, commercial_name=body.commercial_name.strip(),
        cabinet_name=(body.cabinet_name or "").strip() or None, address=body.address.strip(),
        quarter=(body.quarter or "").strip() or None, city=body.city.strip(),
        latitude=body.latitude, longitude=body.longitude, consultation_price=body.consultation_price,
        currency=currency, status="ACTIVE", weekly_hours=rules.DEFAULT_HOURS, slot_minutes=30,
        booking_cutoff_minutes=120, online_booking_open=True,
        trial_until=rules.add_months(now, rules.TRIAL_MONTHS),
    )
    db.add(doctor)
    db.flush()
    _audit(db, user, "medecin_doctor_activate", "medecin_doctor", doctor.id, {
        "ordre_number": doctor.ordre_number, "commercial": doctor.commercial_name, "country": country,
    }, request)
    db.commit()
    return _doctor_row(db, doctor, now)


class DoctorUpdate(BaseModel):
    display_name: Optional[str] = Field(None, min_length=3, max_length=120)
    specialty: Optional[str] = Field(None, max_length=24)
    ordre_number: Optional[str] = Field(None, min_length=3, max_length=40)
    cabinet_name: Optional[str] = Field(None, max_length=120)
    address: Optional[str] = Field(None, min_length=3, max_length=255)
    quarter: Optional[str] = Field(None, max_length=80)
    city: Optional[str] = Field(None, min_length=2, max_length=80)
    latitude: Optional[float] = Field(None, ge=-90, le=90)
    longitude: Optional[float] = Field(None, ge=-180, le=180)
    consultation_price: Optional[int] = Field(None, ge=0, le=5_000_000)


@router.put("/doctors/{doctor_id}")
def update_doctor(doctor_id: int, body: DoctorUpdate, request: Request,
                  user: User = Depends(require_permission("medecin.manage")), db: Session = Depends(get_db)):
    doctor = _doctor(db, doctor_id)
    if body.specialty is not None and body.specialty not in rules.SPECIALTIES:
        raise HTTPException(status_code=422, detail="Spécialité inconnue")
    changes = {}
    for field, value in body.model_dump(exclude_unset=True).items():
        if value is None:
            continue
        value = value.strip() if isinstance(value, str) else value
        if getattr(doctor, field) != value:
            setattr(doctor, field, value)
            changes[field] = value
    if changes:
        _audit(db, user, "medecin_doctor_update", "medecin_doctor", doctor.id, changes, request)
    db.commit()
    return _doctor_row(db, doctor, datetime.utcnow())


class ReasonBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=280)


@router.post("/doctors/{doctor_id}/deactivate")
def deactivate_doctor(doctor_id: int, body: ReasonBody, request: Request,
                      user: User = Depends(require_permission("medecin.manage")), db: Session = Depends(get_db)):
    """Désactiver : la fiche sort de la recherche, l'espace médecin
    disparaît, les rendez-vous à venir sont annulés et chaque patient est
    prévenu (il appelle le cabinet ou reprend un créneau ailleurs)."""
    doctor = _doctor(db, doctor_id)
    if doctor.status != "ACTIVE":
        raise HTTPException(status_code=409, detail="Déjà désactivé")
    now = datetime.utcnow()
    doctor.status, doctor.status_reason, doctor.status_changed_at = "SUSPENDED", body.reason, now
    upcoming = db.query(MedecinAppointment).filter(
        MedecinAppointment.doctor_id == doctor.id, MedecinAppointment.status == "BOOKED",
        MedecinAppointment.starts_at > now).all()
    for appointment in upcoming:
        appointment.status, appointment.slot_key, appointment.cancelled_at = "CANCELLED_DOCTOR", None, now
    _audit(db, user, "medecin_doctor_deactivate", "medecin_doctor", doctor.id,
           {"reason": body.reason, "cancelled_appointments": len(upcoming)}, request)
    db.commit()
    for appointment in upcoming:
        jobs.tell_patient(db, doctor, appointment, "closed")
    db.commit()
    return {**_doctor_row(db, doctor, now), "cancelled_appointments": len(upcoming)}


@router.post("/doctors/{doctor_id}/reactivate")
def reactivate_doctor(doctor_id: int, body: ReasonBody, request: Request,
                      user: User = Depends(require_permission("medecin.manage")), db: Session = Depends(get_db)):
    doctor = _doctor(db, doctor_id)
    if doctor.status == "ACTIVE":
        raise HTTPException(status_code=409, detail="Déjà actif")
    if doctor.country not in MEDECIN_COUNTRIES:
        raise HTTPException(status_code=422, detail="Pays non permis")
    doctor.status, doctor.status_reason, doctor.status_changed_at = "ACTIVE", None, datetime.utcnow()
    _audit(db, user, "medecin_doctor_reactivate", "medecin_doctor", doctor.id, {"reason": body.reason}, request)
    db.commit()
    return _doctor_row(db, doctor, datetime.utcnow())


@router.post("/doctors/{doctor_id}/pieces", status_code=201)
async def add_piece(
    doctor_id: int,
    request: Request,
    file: UploadFile = File(...),
    kind: str = Form("ORDRE_CARD"),
    note: Optional[str] = Form(None),
    user: User = Depends(require_permission("medecin.manage")),
    db: Session = Depends(get_db),
):
    """Verser une pièce au dossier (photo de la carte de l'Ordre…). Visible
    de l'équipe seule (medecin.view)."""
    from app.services.media import media_storage

    doctor = _doctor(db, doctor_id)
    if kind not in ("ORDRE_CARD", "OTHER"):
        raise HTTPException(status_code=422, detail="Type de pièce inconnu")
    try:
        asset = await media_storage.save_upload(db, user.id, file, MessageType.DOCUMENT)
    except media_storage.MediaError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    piece = MedecinDoctorPiece(doctor_id=doctor.id, media_asset_id=asset.id, kind=kind,
                               note=(note or "").strip()[:200] or None, uploaded_by_id=user.id)
    db.add(piece)
    db.flush()
    _audit(db, user, "medecin_piece_add", "medecin_doctor", doctor.id, {"piece_id": piece.id, "kind": kind}, request)
    db.commit()
    return {"id": piece.id, "media_id": asset.id, "kind": kind}


class PlanBody(BaseModel):
    plan: str = Field(..., pattern="^(MONTHLY|YEARLY)$")


def _price_for(doctor: MedecinDoctor, plan: str) -> int:
    """Les prix de la CGV C10 sont en FCFA : pour un pays à une autre
    monnaie, pas de lien automatique (prix non fixé)."""
    if doctor.currency not in ("XOF", "XAF"):
        raise HTTPException(status_code=422, detail="Prix de l'agenda non fixé dans la monnaie de ce pays")
    return rules.PLAN_PRICES_FCFA[plan]


@router.post("/doctors/{doctor_id}/payment-link")
def payment_link(doctor_id: int, body: PlanBody, request: Request,
                 user: User = Depends(require_permission("medecin.manage")), db: Session = Depends(get_db)):
    """Le lien de paiement que le commercial envoie au médecin (SMS,
    WhatsApp, e-mail). L'abonnement n'est prolongé qu'à la confirmation du
    paiement (webhook) — voir `medecin.apply_confirmed_payment`."""
    from app.services.marketplace.marketplace_monetization_service import create_payment

    doctor = _doctor(db, doctor_id)
    target = db.get(User, doctor.user_id)
    amount = _price_for(doctor, body.plan)
    label = "mensuel" if body.plan == "MONTHLY" else "annuel"
    try:
        payment = create_payment(
            db, target, kind="MEDECIN_AGENDA_SUB", amount=amount,
            description=f"Agenda Honam Médecin — abonnement {label}",
            metadata={"doctor_id": doctor.id, "plan": body.plan},
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    _audit(db, user, "medecin_payment_link", "medecin_doctor", doctor.id,
           {"plan": body.plan, "amount": amount, "payment_id": payment.id}, request)
    db.commit()
    return payment_json(payment)


class ManualPaymentBody(PlanBody):
    reference: str = Field(..., min_length=3, max_length=80)


@router.post("/doctors/{doctor_id}/payments")
def record_payment(doctor_id: int, body: ManualPaymentBody, request: Request,
                   user: User = Depends(require_permission("medecin.manage")), db: Session = Depends(get_db)):
    """Enregistrer un paiement reçu hors du lien (virement…), avec sa
    référence : l'abonnement est prolongé d'un mois ou d'un an."""
    doctor = _doctor(db, doctor_id)
    until = rules.extend_subscription(doctor, body.plan, datetime.utcnow())
    _audit(db, user, "medecin_payment_record", "medecin_doctor", doctor.id,
           {"plan": body.plan, "reference": body.reference, "paid_until": until.isoformat()}, request)
    db.commit()
    return _doctor_row(db, doctor, datetime.utcnow())


@router.get("/appointments")
def list_appointments(
    doctor_id: Optional[int] = None,
    status: Optional[str] = Query(None, pattern="^(BOOKED|CANCELLED_PATIENT|CANCELLED_DOCTOR|NO_SHOW)$"),
    start: Optional[date] = None,
    end: Optional[date] = None,
    page: int = Query(1, ge=1),
    size: int = Query(25, ge=1, le=100),
    user: User = Depends(require_permission("medecin.view")),
    db: Session = Depends(get_db),
):
    """Les rendez-vous, SANS données de santé : ni patient, ni proche, ni
    numéro. Le médecin, la date et l'heure, l'état, la source."""
    query = db.query(MedecinAppointment)
    if doctor_id:
        query = query.filter(MedecinAppointment.doctor_id == doctor_id)
    if status:
        query = query.filter(MedecinAppointment.status == status)
    if start:
        query = query.filter(MedecinAppointment.starts_at >= datetime.combine(start, datetime.min.time()))
    if end:
        query = query.filter(MedecinAppointment.starts_at < datetime.combine(end + timedelta(days=1), datetime.min.time()))
    total = query.count()
    rows = query.order_by(MedecinAppointment.starts_at.desc()).offset((page - 1) * size).limit(size).all()
    doctors = {d.id: d for d in db.query(MedecinDoctor).filter(MedecinDoctor.id.in_({r.doctor_id for r in rows})).all()}
    items = []
    for r in rows:
        doctor = doctors.get(r.doctor_id)
        local = rules.to_local(doctor, r.starts_at) if doctor else r.starts_at
        items.append({
            "id": r.id, "doctor_id": r.doctor_id, "doctor": doctor.display_name if doctor else None,
            "city": doctor.city if doctor else None,
            "date": local.date().isoformat(), "time": local.strftime("%H:%M"),
            "status": r.status, "source": r.source, "moved_count": r.moved_count,
            "created_at": _iso(r.created_at),
        })
    return {"items": items, "total": total, "page": page, "size": size}
