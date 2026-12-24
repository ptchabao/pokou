"""Contrôle parental : liaison par code, PIN, réglages, alertes, demandes.

Le parent ne lit JAMAIS les messages : aucune route de ce fichier (ni
d'ailleurs aucune autre) ne lui donne accès à une conversation de l'enfant.
Il voit ce qui CHANGE sur le compte — nouveau contact, nouveau groupe, nom,
photo — et tranche les demandes de nouveaux contacts.
"""
from datetime import datetime
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.security import get_current_user
from app.models import User
from app.models.parental import (
    ParentalAlert,
    ParentalApprovedContact,
    ParentalLink,
    ParentalRequest,
)
from app.models.user import PrivacyAudience
from app.services.parental import service as parental

router = APIRouter(prefix="/parental", tags=["Contrôle parental"])

WHO = {"CONTACTS", "APPROVED"}


class Settings(BaseModel):
    who_can_contact: str = "CONTACTS"
    allow_groups: bool = True
    show_profile: bool = True
    allow_statuses: bool = True
    allow_griot: bool = True
    allow_baba: bool = True

    def validate_who(self) -> None:
        if self.who_can_contact not in WHO:
            raise HTTPException(status_code=400, detail="who_can_contact : CONTACTS ou APPROVED")


class ConfirmBody(BaseModel):
    code: str = Field(..., min_length=4, max_length=16)
    is_parent: bool
    is_adult: bool
    pin: str = Field(..., min_length=6, max_length=6)
    settings: Settings = Settings()


class SettingsBody(BaseModel):
    pin: str
    settings: Settings


class DecideBody(BaseModel):
    pin: str
    approve: bool


class PinBody(BaseModel):
    pin: str


def _settings_json(link: ParentalLink, group: str) -> dict:
    child = group == parental.CHILD
    return {
        "who_can_contact": "APPROVED" if child else link.who_can_contact,
        "allow_groups": bool(link.allow_groups) and not child,
        "show_profile": bool(link.show_profile),
        "allow_statuses": bool(link.allow_statuses) and not child,
        "allow_griot": bool(link.allow_griot),
        "allow_baba": bool(link.allow_baba) and not child,
    }


def _me(db: Session, current_user: dict) -> User:
    user = db.get(User, current_user["user_id"])
    if user is None:
        raise HTTPException(status_code=404, detail="Utilisateur introuvable")
    return user


def _apply_privacy(db: Session, child: User, link: ParentalLink) -> None:
    """Un mineur n'est jamais visible de « tout le monde » : ses contacts, ou
    personne si le parent a coupé la visibilité du profil."""
    audience = PrivacyAudience.CONTACTS if link.show_profile else PrivacyAudience.NOBODY
    for field in ("privacy_last_seen", "privacy_online", "privacy_profile_photo", "privacy_profile_info"):
        setattr(child, field, audience)
    child.privacy_group_invites = PrivacyAudience.CONTACTS
    child.privacy_group_membership = PrivacyAudience.CONTACTS
    child.presence_visible = bool(link.show_profile)


def _other_json(db: Session, user_id: int) -> dict:
    other = db.get(User, user_id)
    phone = (other.phone or "") if other else ""
    # Numéro à demi masqué : le parent reconnaît, sans exposer le numéro.
    masked = phone[:4] + " •• •• " + phone[-2:] if len(phone) > 6 else None
    return {"id": user_id, "name": other.full_name if other else None, "phone_masked": masked}


# ── Côté enfant ──────────────────────────────────────────────────────────


@router.get("/me")
def my_status(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'état du contrôle parental du compte courant."""
    user = _me(db, current_user)
    group = parental.age_group_of(user)
    out: dict = {"age_group": group, "required": group in (parental.TEEN, parental.CHILD)}
    if not out["required"]:
        return {**out, "status": "none"}
    link = parental.active_link_of_child(db, user.id)
    if link is None:
        pending = (
            db.query(ParentalLink)
            .filter(ParentalLink.child_id == user.id, ParentalLink.status == "PENDING")
            .order_by(ParentalLink.id.desc())
            .first()
        )
        live = pending is not None and pending.code_expires_at and pending.code_expires_at > datetime.utcnow()
        return {
            **out, "status": "pending" if live else "none",
            "code": pending.pairing_code if live else None,
            "code_expires_at": pending.code_expires_at.isoformat() if live else None,
        }
    parent = db.get(User, link.parent_id)
    requests = (
        db.query(ParentalRequest)
        .filter(ParentalRequest.link_id == link.id, ParentalRequest.status.in_(["WAITING", "ASKED"]))
        .order_by(ParentalRequest.id.desc())
        .all()
    )
    return {
        **out, "status": "active",
        "parent_name": parent.full_name if parent else None,
        "settings": _settings_json(link, group),
        "requests": [
            {"id": r.id, "status": r.status, "created_at": r.created_at.isoformat(), "other": _other_json(db, r.other_user_id)}
            for r in requests
        ],
    }


@router.post("/pairing")
def open_pairing(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'enfant affiche son code (valable 10 minutes) pour que son parent le scanne."""
    user = _me(db, current_user)
    if parental.age_group_of(user) not in (parental.TEEN, parental.CHILD):
        raise HTTPException(status_code=409, detail="Ce compte n'a pas besoin de contrôle parental")
    if parental.active_link_of_child(db, user.id):
        raise HTTPException(status_code=409, detail="Un parent est déjà lié à ce compte")
    for old in db.query(ParentalLink).filter(ParentalLink.child_id == user.id, ParentalLink.status == "PENDING").all():
        old.status = "ENDED"
        old.pairing_code = None
    link = ParentalLink(
        child_id=user.id, status="PENDING",
        pairing_code=parental.new_pairing_code(),
        code_expires_at=datetime.utcnow() + parental.PAIRING_VALIDITY,
    )
    db.add(link)
    db.commit()
    db.refresh(link)
    return {"code": link.pairing_code, "code_expires_at": link.code_expires_at.isoformat()}


@router.put("/me/settings")
def tighten_my_settings(
    settings: Settings,
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """L'enfant peut durcir un réglage seul ; l'assouplir demande le PIN du
    parent (donc se fait depuis le téléphone du parent)."""
    settings.validate_who()
    user = _me(db, current_user)
    link = parental.active_link_of_child(db, user.id)
    if link is None:
        raise HTTPException(status_code=404, detail="Aucun contrôle parental actif")
    loosening = (
        (link.who_can_contact == "APPROVED" and settings.who_can_contact == "CONTACTS")
        or (not link.allow_groups and settings.allow_groups)
        or (not link.show_profile and settings.show_profile)
        or (not link.allow_statuses and settings.allow_statuses)
        or (not link.allow_griot and settings.allow_griot)
        or (not link.allow_baba and settings.allow_baba)
    )
    if loosening:
        raise parental.forbid("pin_required", "Pour assouplir un réglage, il faut le code PIN de ton parent.")
    _write_settings(db, user, link, settings)
    db.commit()
    return {"settings": _settings_json(link, parental.age_group_of(user))}


@router.post("/me/requests/{request_id}/ask")
def ask_parent(request_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    link = parental.active_link_of_child(db, current_user["user_id"])
    row = db.get(ParentalRequest, request_id)
    if link is None or row is None or row.link_id != link.id:
        raise HTTPException(status_code=404, detail="Demande introuvable")
    if row.status == "WAITING":
        row.status = "ASKED"
        db.commit()
    return {"status": row.status}


@router.post("/me/requests/{request_id}/dismiss")
def dismiss_request(request_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    link = parental.active_link_of_child(db, current_user["user_id"])
    row = db.get(ParentalRequest, request_id)
    if link is None or row is None or row.link_id != link.id:
        raise HTTPException(status_code=404, detail="Demande introuvable")
    row.status = "DISMISSED"
    row.decided_at = datetime.utcnow()
    db.commit()
    return {"status": row.status}


# ── Côté parent ──────────────────────────────────────────────────────────


def _pending_by_code(db: Session, code: str) -> ParentalLink:
    link = (
        db.query(ParentalLink)
        .filter(ParentalLink.pairing_code == code.strip().upper(), ParentalLink.status == "PENDING")
        .first()
    )
    if link is None or not link.code_expires_at or link.code_expires_at <= datetime.utcnow():
        raise HTTPException(status_code=404, detail="Ce code n'est plus valable. Demande à ton enfant d'en afficher un nouveau.")
    return link


def _require_parent_account(parent: User) -> None:
    if parental.age_group_of(parent) in (parental.TEEN, parental.CHILD):
        raise parental.forbid("age_restricted", "Un parent doit avoir 18 ans ou plus.", min_age=parental.ADULT_AGE)


@router.get("/lookup/{code}")
def lookup(code: str, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    parent = _me(db, current_user)
    _require_parent_account(parent)
    link = _pending_by_code(db, code)
    if link.child_id == parent.id:
        raise HTTPException(status_code=400, detail="C'est ton propre code")
    child = db.get(User, link.child_id)
    return {"child_name": child.full_name, "age": parental.age_of(child), "age_group": parental.age_group_of(child)}


def _write_settings(db: Session, child: User, link: ParentalLink, settings: Settings) -> None:
    link.who_can_contact = settings.who_can_contact
    link.allow_groups = settings.allow_groups
    link.show_profile = settings.show_profile
    link.allow_statuses = settings.allow_statuses
    link.allow_griot = settings.allow_griot
    link.allow_baba = settings.allow_baba
    _apply_privacy(db, child, link)


@router.post("/confirm")
def confirm(body: ConfirmBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Le parent a scanné le code : il confirme être parent (ou représentant
    légal) et majeur, crée son PIN et règle le compte."""
    parent = _me(db, current_user)
    _require_parent_account(parent)
    if not (body.is_parent and body.is_adult):
        raise HTTPException(status_code=422, detail="Il faut confirmer être le parent ou le représentant légal, et majeur.")
    body.settings.validate_who()
    link = _pending_by_code(db, body.code)
    if link.child_id == parent.id:
        raise HTTPException(status_code=400, detail="Tu ne peux pas être ton propre parent")
    child = db.get(User, link.child_id)
    parental.set_pin(link, body.pin)
    link.parent_id = parent.id
    link.status = "ACTIVE"
    link.pairing_code = None
    link.code_expires_at = None
    link.confirmed_at = datetime.utcnow()
    _write_settings(db, child, link, body.settings)
    db.commit()
    return {"link_id": link.id, "child_name": child.full_name}


def _my_link(db: Session, parent_id: int, link_id: int) -> ParentalLink:
    link = db.get(ParentalLink, link_id)
    if link is None or link.parent_id != parent_id or link.status != "ACTIVE":
        raise HTTPException(status_code=404, detail="Enfant introuvable")
    return link


@router.get("/children")
def my_children(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Les enfants accompagnés, avec alertes et demandes. Aucun message."""
    links = (
        db.query(ParentalLink)
        .filter(ParentalLink.parent_id == current_user["user_id"], ParentalLink.status == "ACTIVE")
        .order_by(ParentalLink.id)
        .all()
    )
    items = []
    for link in links:
        child = db.get(User, link.child_id)
        group = parental.age_group_of(child)
        if group not in (parental.TEEN, parental.CHILD):
            # Le contrôle s'arrête seul à 18 ans.
            link.status = "ENDED"
            link.ended_at = datetime.utcnow()
            db.commit()
            continue
        alerts = (
            db.query(ParentalAlert).filter(ParentalAlert.link_id == link.id)
            .order_by(ParentalAlert.created_at.desc(), ParentalAlert.id.desc()).limit(20).all()
        )
        requests = (
            db.query(ParentalRequest)
            .filter(ParentalRequest.link_id == link.id, ParentalRequest.status == "ASKED")
            .order_by(ParentalRequest.id.desc()).all()
        )
        items.append({
            "link_id": link.id,
            "child": {"id": child.id, "name": child.full_name, "age": parental.age_of(child), "age_group": group},
            "since": link.confirmed_at.isoformat() if link.confirmed_at else None,
            "settings": _settings_json(link, group),
            "alerts": [
                {"id": a.id, "kind": a.kind, "detail": a.detail, "created_at": a.created_at.isoformat()}
                for a in alerts
            ],
            "requests": [
                {"id": r.id, "created_at": r.created_at.isoformat(), "other": _other_json(db, r.other_user_id)}
                for r in requests
            ],
        })
    return {"items": items}


@router.post("/children/{link_id}/verify-pin")
def verify_pin(link_id: int, body: PinBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Ouvre l'écran des réglages (« protégés par le PIN »)."""
    link = _my_link(db, current_user["user_id"], link_id)
    parental.check_pin(db, link, body.pin)
    db.commit()
    return {"ok": True}


@router.put("/children/{link_id}/settings")
def update_settings(
    link_id: int, body: SettingsBody,
    current_user: dict = Depends(get_current_user), db: Session = Depends(get_db),
):
    body.settings.validate_who()
    link = _my_link(db, current_user["user_id"], link_id)
    parental.check_pin(db, link, body.pin)
    child = db.get(User, link.child_id)
    _write_settings(db, child, link, body.settings)
    db.commit()
    return {"settings": _settings_json(link, parental.age_group_of(child))}


@router.post("/children/{link_id}/requests/{request_id}/decide")
def decide(
    link_id: int, request_id: int, body: DecideBody,
    current_user: dict = Depends(get_current_user), db: Session = Depends(get_db),
):
    link = _my_link(db, current_user["user_id"], link_id)
    parental.check_pin(db, link, body.pin)
    row = db.get(ParentalRequest, request_id)
    if row is None or row.link_id != link.id or row.status not in ("ASKED", "WAITING"):
        raise HTTPException(status_code=404, detail="Demande introuvable")
    row.status = "APPROVED" if body.approve else "REFUSED"
    row.decided_at = datetime.utcnow()
    if body.approve:
        exists = db.query(ParentalApprovedContact.id).filter(
            ParentalApprovedContact.link_id == link.id, ParentalApprovedContact.user_id == row.other_user_id
        ).first()
        if exists is None:
            db.add(ParentalApprovedContact(link_id=link.id, user_id=row.other_user_id))
    db.commit()
    return {"status": row.status}


@router.post("/children/{link_id}/unlink")
def unlink(link_id: int, body: PinBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Le parent arrête l'accompagnement : le compte redevient verrouillé
    tant qu'un parent n'a pas repris le contrôle (sauf à 18 ans)."""
    link = _my_link(db, current_user["user_id"], link_id)
    parental.check_pin(db, link, body.pin)
    link.status = "ENDED"
    link.ended_at = datetime.utcnow()
    db.commit()
    return {"ended": True}
