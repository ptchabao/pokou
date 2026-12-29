"""L'inscription du site pokou.app : `POST /api/inscription`.

Les quatre formulaires de la page d'accueil (`assets/js/pokou.js`) envoient
`{"email": …, "source": …}` en JSON : « Me prévenir de la sortie » en haut
(`accueil`) et en bas de page (`bandeau`), « Inscrire ma pharmacie »
(`pharmacie`), « Devenir coursier » (`coursier`). Sans JavaScript, le
navigateur poste le formulaire lui-même (champs `email`, `source`,
`site_web`) : accepté aussi, puis renvoi vers la page.

- On garde l'adresse, la source et la date, rien d'autre (table
  `site_inscriptions`). Une adresse déjà inscrite pour la même source n'est
  pas réenregistrée, et la réponse est la même (2xx) : la route ne dit pas
  qui est inscrit.
- `site_web` est un piège à robots (champ caché) : rempli, la réponse est
  un succès et rien n'est enregistré.
- Plafond par adresse IP (réglages système `site_inscription_ip_limit_hour`
  et `site_inscription_ip_limit_day`, 0 = pas de plafond), généreux à cause
  du NAT des opérateurs mobiles. Le compteur porte sur une empreinte HMAC de
  l'adresse, jamais sur l'adresse en clair, et n'est jamais écrit en base.
- Aucun e-mail n'est envoyé : aucun outil d'envoi n'est branché. Les
  inscriptions se lisent et s'exportent dans la console (page
  « Inscriptions du site »).
"""
import hashlib
import hmac
import json
import logging
from typing import Optional
from urllib.parse import parse_qs

from fastapi import APIRouter, Depends, Request
from fastapi.responses import JSONResponse, RedirectResponse
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.core.database import get_db
from app.models.site_inscription import SiteInscription
from app.services.auth import otp_guard

logger = logging.getLogger(__name__)

router = APIRouter(tags=["site"], include_in_schema=False)

#: Les valeurs de `source` que la page envoie réellement (index.html).
SOURCES = ("accueil", "bandeau", "pharmacie", "coursier")
DEFAULT_LIMIT_HOUR = 30
DEFAULT_LIMIT_DAY = 200
_MAX_BODY = 4096


def normalize_email(raw: object) -> Optional[str]:
    """L'adresse validée et en minuscules, ou None si elle n'en est pas une."""
    if not isinstance(raw, str):
        return None
    value = raw.strip()
    if not value or len(value) > 254:
        return None
    try:
        from email_validator import EmailNotValidError, validate_email

        checked = validate_email(value, check_deliverability=False)
    except EmailNotValidError:
        return None
    normalized = checked.normalized.lower()
    return normalized if len(normalized) <= 254 else None


def _ip_key(ip: str) -> str:
    secret = get_settings().secret_key.encode("utf-8")
    return hmac.new(secret, ip.encode("utf-8"), hashlib.sha256).hexdigest()[:32]


async def _over_limit(db: Session, request: Request) -> bool:
    ip = otp_guard.client_ip(request)
    if not ip or ip == "inconnu":
        return False
    key = _ip_key(ip)
    hour = otp_guard.setting_limit(db, "site_inscription_ip_limit_hour", DEFAULT_LIMIT_HOUR)
    day = otp_guard.setting_limit(db, "site_inscription_ip_limit_day", DEFAULT_LIMIT_DAY)
    over = False
    if hour > 0 and await otp_guard.count_hit(f"site-inscription-h:{key}", 3600) > hour:
        over = True
    if day > 0 and await otp_guard.count_hit(f"site-inscription-d:{key}", 86400) > day:
        over = True
    return over


async def _payload(request: Request) -> tuple[dict, bool]:
    """(champs, envoyé par le formulaire HTML) ; champs vides si illisible."""
    body = await request.body()
    if len(body) > _MAX_BODY:
        return {}, False
    kind = (request.headers.get("content-type") or "").split(";")[0].strip().lower()
    if kind == "application/x-www-form-urlencoded":
        fields = {k: v[0] for k, v in parse_qs(body.decode("utf-8", "replace")).items()}
        return fields, True
    try:
        data = json.loads(body or b"{}")
    except ValueError:
        return {}, False
    return (data if isinstance(data, dict) else {}), False


def _ok(form: bool, source: str = ""):
    if form:
        anchor = {"pharmacie": "pharmacies", "coursier": "coursiers"}.get(source, "inscription")
        return RedirectResponse(f"/#{anchor}", status_code=303)
    return JSONResponse({"ok": True})


@router.post("/api/inscription")
async def site_inscription(request: Request, db: Session = Depends(get_db)):
    if await _over_limit(db, request):
        return JSONResponse({"detail": "Trop de demandes depuis cette adresse. Réessaie plus tard."},
                            status_code=429, headers={"Retry-After": "3600"})
    data, form = await _payload(request)
    source = data.get("source")
    if data.get("site_web"):
        # Un robot a rempli le champ caché : même réponse qu'un succès.
        return _ok(form, source if isinstance(source, str) else "")
    email = normalize_email(data.get("email"))
    if email is None:
        return JSONResponse({"detail": "Adresse e-mail invalide"}, status_code=422)
    if source not in SOURCES:
        return JSONResponse({"detail": "Formulaire inconnu"}, status_code=422)
    exists = db.query(SiteInscription.id).filter(
        SiteInscription.email == email, SiteInscription.source == source
    ).first()
    if exists is None:
        db.add(SiteInscription(email=email, source=source))
        try:
            db.commit()
        except IntegrityError:
            # Deux envois simultanés de la même adresse : le second est un doublon.
            db.rollback()
    return _ok(form, source)
