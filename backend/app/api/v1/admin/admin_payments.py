"""Console : la configuration de PayDunya et les paiements récents.

PayDunya est le seul fournisseur mobile money (Semoa retiré le 26 déc. 2026,
Stripe reste pour la carte). Ses clés, son mode et le nom de boutique se
règlent ici ; à défaut, les variables d'environnement `PAYDUNYA_*` servent
(voir services/payments/paydunya_settings.py). Relues à chaque paiement :
aucun redéploiement.

Règles des secrets (clé principale, clé privée, jeton) :
- jamais renvoyés en clair : seuls les 4 derniers caractères ;
- un champ vide à l'enregistrement CONSERVE la valeur existante ;
- chaque modification est inscrite au journal d'audit, sans la valeur ;
- réservé à `settings.manage` (administrateur, super-administrateur),
  comme les autres réglages sensibles.
"""
import re
from typing import Annotated, Any, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import MarketplacePayment, SystemSetting, User
from app.services.payments import paydunya_settings
from app.services.payments.paydunya_client import provider as paydunya
from app.services.settings_service import set_setting

router = APIRouter(prefix="/admin/payments", tags=["Administration"])

MANAGE = "settings.manage"
_KEY_PATTERN = re.compile(r"^[A-Za-z0-9_\-]{8,255}$")
_FIELD_LABELS = {"master_key": "Clé principale", "private_key": "Clé privée", "token": "Jeton"}

#: Fournisseur enregistré → libellé de la console. « semoa » : paiements
#: HISTORIQUES, toujours affichés.
PROVIDER_LABELS = {
    "paydunya": "PayDunya",
    "stripe": "Stripe",
    "web": "Page pokou.app (moyen non choisi)",
    "test": "Simulé",
    "semoa": "Semoa (historique)",
}


def _rows(db: Session) -> list[SystemSetting]:
    return db.query(SystemSetting).filter(
        SystemSetting.key.in_(list(paydunya_settings.SETTING_KEYS.values()))).all()


def _config_json(db: Session) -> dict[str, Any]:
    config = paydunya_settings.load(db)
    rows = _rows(db)
    latest = max((r for r in rows if r.updated_at), key=lambda r: r.updated_at, default=None)
    updated_by = None
    if latest is not None and latest.updated_by_admin_id:
        admin = db.get(User, latest.updated_by_admin_id)
        updated_by = (admin.full_name or admin.email or admin.phone) if admin else None
    return {
        "configured": config.is_configured(),
        "mode": config.mode,
        "mode_source": config.sources.get("mode"),
        "store_name": config.store_name,
        "store_name_source": config.sources.get("store_name"),
        "fields": {
            name: {
                "label": _FIELD_LABELS[name],
                "configured": bool(getattr(config, name)),
                # Les 4 derniers caractères, jamais plus.
                "last4": paydunya_settings.masked(getattr(config, name)),
                "source": config.sources.get(name),
            }
            for name in paydunya_settings.SECRET_FIELDS
        },
        "ipn_url": paydunya_settings.ipn_url(),
        "base_url": config.base_url,
        "updated_at": latest.updated_at.isoformat() if latest is not None else None,
        "updated_by": updated_by,
    }


@router.get("/paydunya")
def get_paydunya(user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    return _config_json(db)


SecretField = Literal["master_key", "private_key", "token", "store_name"]


class PayDunyaBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    #: Vide ou absent : la valeur existante est conservée.
    master_key: Optional[Annotated[str, Field(max_length=255)]] = None
    private_key: Optional[Annotated[str, Field(max_length=255)]] = None
    token: Optional[Annotated[str, Field(max_length=255)]] = None
    mode: Literal["test", "live"]
    store_name: Optional[Annotated[str, Field(max_length=100)]] = None
    #: Valeurs de la console à effacer (retour à la variable d'environnement).
    clear: Annotated[list[SecretField], Field(max_length=4)] = []


@router.put("/paydunya")
def put_paydunya(
    body: PayDunyaBody, request: Request,
    user: User = Depends(require_permission(MANAGE)),
    db: Session = Depends(get_db),
):
    before = paydunya_settings.load(db)
    keys = paydunya_settings.SETTING_KEYS
    replaced: list[str] = []
    new_secrets: dict[str, str] = {}
    for name in paydunya_settings.SECRET_FIELDS:
        value = (getattr(body, name) or "").strip()
        if not value:
            continue
        if not _KEY_PATTERN.fullmatch(value):
            raise HTTPException(status_code=422, detail=f"{_FIELD_LABELS[name]} : format invalide "
                                                        "(8 caractères au moins : lettres, chiffres, - et _)")
        new_secrets[name] = value
    store_name = " ".join((body.store_name or "").split())
    if body.store_name is not None and body.store_name.strip() and len(store_name) < 2:
        raise HTTPException(status_code=422, detail="Nom de boutique trop court")

    # La clé privée dit son mode (test_private_… / live_private_…) : un
    # mélange ferait échouer chaque paiement, on le refuse tout de suite.
    private = new_secrets.get("private_key") or ("" if "private_key" in body.clear else before.private_key)
    if body.mode == "live" and private.startswith("test_"):
        raise HTTPException(status_code=422, detail="Mode live avec une clé privée de test (test_…)")
    if body.mode == "test" and private.startswith("live_"):
        raise HTTPException(status_code=422, detail="Mode test avec une clé privée de production (live_…)")

    stored = {r.key: r for r in _rows(db)}
    cleared: list[str] = []
    for name in body.clear:
        row = stored.get(keys[name])
        if row is not None and name not in new_secrets and not (name == "store_name" and store_name):
            db.delete(row)
            cleared.append(name)
    for name, value in new_secrets.items():
        set_setting(db, keys[name], value, updated_by_admin_id=user.id)
        replaced.append(name)
    changes: dict[str, Any] = {}
    if replaced:
        changes["replaced"] = replaced
    if cleared:
        changes["cleared"] = cleared
    if (stored.get(keys["mode"]).value if keys["mode"] in stored else None) != body.mode:
        set_setting(db, keys["mode"], body.mode, updated_by_admin_id=user.id)
        if before.mode != body.mode:
            changes["mode"] = {"from": before.mode, "to": body.mode}
    if store_name and store_name != before.store_name:
        set_setting(db, keys["store_name"], store_name, updated_by_admin_id=user.id)
        changes["store_name"] = {"from": before.store_name, "to": store_name}
    # Le journal dit QUOI a changé, jamais la valeur d'un secret.
    _audit(db, user, "paydunya_settings_update", "system_setting", None, changes or {"unchanged": True}, request)
    db.commit()
    return _config_json(db)


@router.post("/paydunya/test")
def test_paydunya(request: Request, user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Crée une facture d'essai NON payée dans le mode enregistré, puis la
    relit : dit si les clés sont valides. Aucun débit."""
    result = paydunya.test_connection(db)
    _audit(db, user, "paydunya_connection_test", "system_setting", None,
           {"mode": result["mode"], "ok": result["ok"]}, request)
    db.commit()
    return result


def _provider_label(payment: MarketplacePayment) -> str:
    if (payment.provider_reference or "").startswith("test-payment-"):
        return PROVIDER_LABELS["test"]
    return PROVIDER_LABELS.get(payment.provider or "", payment.provider or "—")


@router.get("/recent")
def recent_payments(
    provider: Optional[str] = Query(None, max_length=32),
    limit: int = Query(50, ge=1, le=200),
    user: User = Depends(require_permission(MANAGE)),
    db: Session = Depends(get_db),
):
    """Les derniers paiements, avec leur fournisseur — y compris les paiements
    Semoa HISTORIQUES, qui restent lisibles."""
    query = db.query(MarketplacePayment)
    if provider:
        query = query.filter(MarketplacePayment.provider == provider)
    rows = query.order_by(MarketplacePayment.id.desc()).limit(limit).all()
    counts = dict(db.query(MarketplacePayment.provider, func.count(MarketplacePayment.id))
                  .group_by(MarketplacePayment.provider).all())
    semoa_pending = db.query(func.count(MarketplacePayment.id)).filter(
        MarketplacePayment.provider == "semoa", MarketplacePayment.status == "PENDING").scalar() or 0
    return {
        "items": [{
            "id": p.id, "user_id": p.user_id, "kind": p.kind, "amount": p.amount, "currency": p.currency,
            "provider": p.provider, "provider_label": _provider_label(p), "status": p.status,
            "method": (p.metadata_json or {}).get("method"),
            "created_at": p.created_at.isoformat() if p.created_at else None,
            "confirmed_at": p.confirmed_at.isoformat() if p.confirmed_at else None,
        } for p in rows],
        "counts": {k or "—": int(v) for k, v in counts.items()},
        "labels": PROVIDER_LABELS,
        "semoa_pending": int(semoa_pending),
    }
