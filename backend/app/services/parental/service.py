"""Âge, contrôle parental et compte géré par le parent.

Une seule source de vérité pour toute la question « cette personne a-t-elle
le droit ? » : les routes des modules 18+ appellent `require_adult`, les
routes sociales appellent `require_service(...)` ou `require_can_interact`.

Règles (maquette du 21 décembre, section 22) :

- Kory, Assimé, Honam et Pokou certifié : 18 ans et plus.
- 13 à 17 ans : le contrôle parental est obligatoire. Le parent lie le compte
  (code à scanner, PIN), règle qui peut écrire et appeler l'enfant, ce que
  voient les autres, et les services ouverts ; il reçoit des alertes. Il ne
  lit jamais les messages (chiffrés de bout en bout).
- Moins de 13 ans : compte géré par le parent, messages et appels seulement,
  avec des contacts approuvés un par un.
- À 18 ans le contrôle s'arrête seul : l'âge est recalculé à chaque appel.

Un compte SANS date de naissance (compte ancien) n'est pas traité en mineur
ici : c'est l'application qui la lui demande avant d'ouvrir un module 18+.
"""
import secrets
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import Depends, HTTPException
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.security import get_current_user, hash_password, verify_password
from app.models import Contact, User
from app.models.parental import (
    ParentalAlert,
    ParentalApprovedContact,
    ParentalLink,
    ParentalRequest,
)

ADULT_AGE = 18
CHILD_AGE = 13
PAIRING_VALIDITY = timedelta(minutes=10)
PIN_MAX_FAILURES = 5
PIN_LOCK = timedelta(minutes=15)

# Tranches d'âge exposées à l'application. La date elle-même ne sort jamais.
UNKNOWN, ADULT, TEEN, CHILD = "unknown", "adult", "teen", "child"


def age_on(birth: date, today: Optional[date] = None) -> int:
    today = today or date.today()
    return today.year - birth.year - ((today.month, today.day) < (birth.month, birth.day))


def age_of(user: Optional[User]) -> Optional[int]:
    if user is None or user.birth_date is None:
        return None
    return age_on(user.birth_date)


def age_group_of(user: Optional[User]) -> str:
    age = age_of(user)
    if age is None:
        return UNKNOWN
    if age >= ADULT_AGE:
        return ADULT
    return TEEN if age >= CHILD_AGE else CHILD


def forbid(code: str, message: str, **extra) -> HTTPException:
    return HTTPException(status_code=403, detail={"code": code, "message": message, **extra})


# ── Modules réservés aux 18 ans ──────────────────────────────────────────


def require_adult(
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
) -> None:
    """Dépendance des routes de Kory, Assimé, Honam et Pokou certifié : un
    mineur connu reçoit un 403 explicite."""
    user = db.get(User, current_user["user_id"])
    if user is not None and age_group_of(user) in (TEEN, CHILD):
        raise forbid(
            "age_restricted",
            "Ce service est réservé aux personnes de 18 ans et plus.",
            min_age=ADULT_AGE,
        )


# ── Liens parentaux ─────────────────────────────────────────────────────


def active_link_of_child(db: Session, child_id: int) -> Optional[ParentalLink]:
    return (
        db.query(ParentalLink)
        .filter(ParentalLink.child_id == child_id, ParentalLink.status == "ACTIVE")
        .order_by(ParentalLink.id.desc())
        .first()
    )


def new_pairing_code() -> str:
    # Sans caractères ambigus (0/O, 1/I) : le code se recopie à la main quand
    # la caméra du parent ne lit pas le QR.
    alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
    return "".join(secrets.choice(alphabet) for _ in range(8))


def set_pin(link: ParentalLink, pin: str) -> None:
    if not (pin.isdigit() and len(pin) == 6):
        raise HTTPException(status_code=400, detail="Le code PIN parental compte 6 chiffres.")
    link.pin_hash = hash_password(pin)
    link.pin_failures = 0
    link.pin_locked_until = None


def check_pin(db: Session, link: ParentalLink, pin: Optional[str]) -> None:
    """Le PIN protège les réglages. Cinq échecs verrouillent quinze minutes."""
    now = datetime.utcnow()
    if link.pin_locked_until and link.pin_locked_until > now:
        raise forbid("pin_locked", "Trop d'essais. Réessaie dans quelques minutes.")
    if not pin or not link.pin_hash or not verify_password(pin, link.pin_hash):
        link.pin_failures = (link.pin_failures or 0) + 1
        if link.pin_failures >= PIN_MAX_FAILURES:
            link.pin_locked_until = now + PIN_LOCK
            link.pin_failures = 0
        db.commit()
        raise forbid("pin_wrong", "Code PIN parental incorrect.")
    link.pin_failures = 0
    link.pin_locked_until = None


# ── Ce qu'un compte mineur peut faire ───────────────────────────────────


def restrictions(db: Session, user_id: int) -> Optional[dict]:
    """None pour un adulte (ou un compte sans date de naissance). Sinon les
    droits EFFECTIFS du mineur."""
    user = db.get(User, user_id)
    group = age_group_of(user)
    if group not in (TEEN, CHILD):
        return None
    link = active_link_of_child(db, user_id)
    if link is None:
        return {
            "group": group, "link": None, "locked": True,
            "groups": False, "statuses": False, "baba": False,
            # Griot est pour tous les âges ; avant 13 ans il faut l'accord du parent.
            "griot": group == TEEN, "approved_only": True,
        }
    child = group == CHILD
    return {
        "group": group, "link": link, "locked": False,
        "groups": bool(link.allow_groups) and not child,
        "statuses": bool(link.allow_statuses) and not child,
        "baba": bool(link.allow_baba) and not child,
        "griot": bool(link.allow_griot),
        "approved_only": child or link.who_can_contact == "APPROVED",
    }


def _locked_error(rules: dict) -> HTTPException:
    if rules["group"] == CHILD:
        return forbid("managed_required", "Un parent doit d'abord gérer ce compte.")
    return forbid("parental_required", "Un parent doit d'abord activer le contrôle parental.")


def require_service(service: str):
    """Dépendance : ferme une route sociale (statuses, groups, baba, griot)
    aux mineurs dont le parent ne l'a pas ouverte."""

    def dependency(
        current_user: dict = Depends(get_current_user),
        db: Session = Depends(get_db),
    ) -> None:
        rules = restrictions(db, current_user["user_id"])
        if rules is None or rules[service]:
            return
        if rules["locked"]:
            raise _locked_error(rules)
        raise forbid(
            "parental_restricted",
            "Ce service est fermé sur ce compte par le contrôle parental.",
            service=service,
        )

    return dependency


def _is_allowed_for_child(db: Session, rules: dict, child_id: int, other_id: int) -> bool:
    link: Optional[ParentalLink] = rules["link"]
    if link is None:
        return False
    if other_id == link.parent_id:
        return True
    approved = (
        db.query(ParentalApprovedContact.id)
        .filter(ParentalApprovedContact.link_id == link.id, ParentalApprovedContact.user_id == other_id)
        .first()
    )
    if approved:
        return True
    if rules["approved_only"]:
        return False
    return (
        db.query(Contact.id)
        .filter(Contact.owner_user_id == child_id, Contact.contact_user_id == other_id)
        .first()
        is not None
    )


def require_can_interact(db: Session, actor_id: int, other_id: int) -> None:
    """Écrire ou appeler : si l'un des deux est un mineur, l'autre doit être
    autorisé par son parent. Le refus est neutre côté expéditeur (il
    n'apprend rien du contrôle parental) ; la demande est mémorisée pour que
    l'enfant puisse la soumettre à son parent."""
    for child_id, other in ((other_id, actor_id), (actor_id, other_id)):
        rules = restrictions(db, child_id)
        if rules is None:
            continue
        if rules["locked"]:
            if child_id == actor_id:
                raise _locked_error(rules)
            raise forbid("parental_blocked", "Cette personne ne peut pas recevoir de messages pour le moment.")
        if _is_allowed_for_child(db, rules, child_id, other):
            continue
        link: ParentalLink = rules["link"]
        existing = (
            db.query(ParentalRequest)
            .filter(
                ParentalRequest.link_id == link.id,
                ParentalRequest.other_user_id == other,
                ParentalRequest.status.in_(["WAITING", "ASKED"]),
            )
            .first()
        )
        if existing is None:
            db.add(ParentalRequest(
                link_id=link.id, other_user_id=other,
                # L'enfant qui écrit le premier veut manifestement cette personne.
                status="ASKED" if child_id == actor_id else "WAITING",
            ))
            db.commit()
        elif child_id == actor_id and existing.status == "WAITING":
            existing.status = "ASKED"
            db.commit()
        if child_id == actor_id:
            raise forbid("parental_pending", "Ton parent doit d'abord accepter cette personne.")
        raise forbid("parental_blocked", "Cette personne ne peut pas recevoir de messages pour le moment.")


# ── Alertes au parent ───────────────────────────────────────────────────


def alert(db: Session, child_id: int, kind: str, detail: Optional[str] = None) -> None:
    """Prévient le parent (nouveau contact, groupe, nom ou photo). Sans lien
    actif, rien. N'enregistre jamais de contenu de message."""
    link = active_link_of_child(db, child_id)
    if link is None:
        return
    db.add(ParentalAlert(link_id=link.id, kind=kind, detail=(detail or "")[:120] or None))
    db.commit()
