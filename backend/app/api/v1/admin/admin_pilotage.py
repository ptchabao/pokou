"""Console : « Pilotage Mahizu ».

État du branchement (clé, dernier envoi, erreurs, sources et lignes),
réglages (clé API et secret du webhook), « Tester la connexion »,
« Envoyer maintenant », alertes reçues et leur traitement, relecture des
alertes chez Mahizu, règles de surveillance recommandées.

Lecture : `pilotage.view`. Réglages, envois, relecture, traitement :
`pilotage.manage` (administrateurs).

Règles des secrets, comme la page « Paiements » :
- jamais renvoyés en clair : seuls les 4 derniers caractères ;
- un champ vide à l'enregistrement CONSERVE la valeur existante ;
- le journal d'audit dit quel champ a changé, jamais la valeur.

Aucune route ne répond 401 pour une erreur de Mahizu : la console
déconnecte sur un 401. Une clé refusée par Mahizu rend `ok: false`.
"""
import re
from datetime import datetime
from typing import Annotated, Any, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.instance import process_instance_id
from app.core.permissions import permissions_of, require_permission
from app.models import MahizuSignal, SystemSetting, User
from app.services.mahizu_pilotage import client as mahizu
from app.services.mahizu_pilotage import config as pilotage_config
from app.services.mahizu_pilotage import push, rules, signals, sources, twilio_usage
from app.services.settings_service import set_setting

router = APIRouter(prefix="/admin/pilotage", tags=["Administration — pilotage Mahizu"])

VIEW = "pilotage.view"
MANAGE = "pilotage.manage"
_SECRET_PATTERN = re.compile(r"^[A-Za-z0-9_\-.:=+/]{8,255}$")
_FIELD_LABELS = {"api_key": "Clé API", "webhook_secret": "Secret du webhook"}


def _admin_name(db: Session, user_id: Optional[int]) -> Optional[str]:
    if not user_id:
        return None
    admin = db.get(User, user_id)
    return (admin.full_name or admin.email or admin.phone) if admin else None


def _config_json(db: Session) -> dict[str, Any]:
    config = pilotage_config.load(db)
    rows = db.query(SystemSetting).filter(
        SystemSetting.key.in_(list(pilotage_config.SETTING_KEYS.values()))).all()
    latest = max((r for r in rows if r.updated_at), key=lambda r: r.updated_at, default=None)
    return {
        "enabled": config.enabled,
        "base_url": config.base_url,
        "fields": {
            name: {
                "label": _FIELD_LABELS[name],
                "configured": bool(getattr(config, name)),
                # Les 4 derniers caractères, jamais plus.
                "last4": pilotage_config.masked(getattr(config, name)),
                "source": config.sources.get(name),
            }
            for name in pilotage_config.SECRET_FIELDS
        },
        "webhook_url": pilotage_config.webhook_url(),
        "updated_at": latest.updated_at.isoformat() if latest is not None else None,
        "updated_by": _admin_name(db, latest.updated_by_admin_id) if latest is not None else None,
    }


@router.get("/status")
def pilotage_status(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    state = push.read_state(db)
    now = datetime.utcnow()
    hourly = sources.BY_KEY["inscriptions_heure"]
    upcoming = hourly.slot(datetime(now.year + 1, 1, 1))
    open_alerts = db.query(func.count(MahizuSignal.id)).filter(MahizuSignal.handled_at.is_(None)).scalar() or 0
    open_high = db.query(func.count(MahizuSignal.id)).filter(
        MahizuSignal.handled_at.is_(None), MahizuSignal.severity.in_(("HIGH", "CRITICAL"))).scalar() or 0
    return {
        **_config_json(db),
        "twilio_configured": twilio_usage.configured(),
        "last_success_at": state.get("last_success_at"),
        "last_attempt_at": state.get("last_attempt_at"),
        "last_rows_at": state.get("last_rows_at"),
        "last_result": state.get("last_result"),
        "errors": state.get("errors") or [],
        "auth_paused_until": state.get("auth_paused_until"),
        "full": state.get("full") or {},
        "sources": push.sources_status(db, now),
        # La source par heure tourne au 1er janvier : en décembre, la console
        # rappelle de recopier les surveillances sur la source qui vient.
        "rotation_soon": now.month == 12 and upcoming != hourly.slot(now),
        "next_hourly_source": hourly.name_for(upcoming),
        "schedule": [
            {"source": s.name, "description": s.description} for s in sources.SOURCES
        ],
        "backfill_days": push.BACKFILL_DAYS,
        "open_alerts": int(open_alerts),
        "open_high_alerts": int(open_high),
        "can_manage": MANAGE in permissions_of(user),
    }


@router.get("/rules")
def pilotage_rules(user: User = Depends(require_permission(VIEW))):
    names = {s.key: s.name for s in sources.SOURCES}
    return {
        "rules": [
            {**r, "source_name": names.get(r["source"], r["source"]),
             "severity_label": rules.SEVERITY_LABELS.get(r["severity"], r["severity"])}
            for r in rules.RULES
        ],
    }


class SettingsBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    #: Vide ou absent : la valeur existante est conservée.
    api_key: Optional[Annotated[str, Field(max_length=255)]] = None
    webhook_secret: Optional[Annotated[str, Field(max_length=255)]] = None
    #: Valeurs de la console à effacer (retour à la variable d'environnement).
    clear: Annotated[list[Literal["api_key", "webhook_secret"]], Field(max_length=2)] = []


@router.put("/settings")
def put_settings(
    body: SettingsBody, request: Request,
    user: User = Depends(require_permission(MANAGE)),
    db: Session = Depends(get_db),
):
    keys = pilotage_config.SETTING_KEYS
    new_values: dict[str, str] = {}
    for name in pilotage_config.SECRET_FIELDS:
        value = (getattr(body, name) or "").strip()
        if not value:
            continue
        if not _SECRET_PATTERN.fullmatch(value):
            raise HTTPException(status_code=422, detail=f"{_FIELD_LABELS[name]} : format invalide "
                                                        "(8 caractères au moins, sans espace)")
        new_values[name] = value
    stored = {r.key: r for r in db.query(SystemSetting).filter(SystemSetting.key.in_(list(keys.values()))).all()}
    cleared: list[str] = []
    for name in body.clear:
        row = stored.get(keys[name])
        if row is not None and name not in new_values:
            db.delete(row)
            cleared.append(name)
    for name, value in new_values.items():
        set_setting(db, keys[name], value, updated_by_admin_id=user.id)
    changes: dict[str, Any] = {}
    if new_values:
        changes["replaced"] = sorted(new_values)
    if cleared:
        changes["cleared"] = cleared
    # Le journal dit QUOI a changé, jamais la valeur d'un secret.
    _audit(db, user, "mahizu_pilotage_settings_update", "system_setting", None,
           changes or {"unchanged": True}, request)
    db.commit()
    return _config_json(db)


@router.post("/test")
def test_connection(request: Request, user: User = Depends(require_permission(MANAGE)),
                    db: Session = Depends(get_db)):
    """`GET /mahizu/datasources` avec la clé enregistrée : dit si elle est
    acceptée, et combien de sources le compte compte."""
    config = pilotage_config.load(db)
    if not config.enabled:
        result = {"ok": False, "message": "Aucune clé API Mahizu n'est configurée."}
    else:
        try:
            page = mahizu.MahizuClient(config.api_key, config.base_url).list_datasources(skip=0, limit=100)
            items = page.get("items") or []
            names = {s.name for s in sources.SOURCES}
            ours = [i for i in items if any(str(i.get("name") or "").startswith(n) for n in names)]
            result = {"ok": True, "message": f"Clé acceptée. {page.get('total', len(items))} source(s) sur le "
                                             f"compte, dont {len(ours)} de Pokou.",
                      "total": page.get("total", len(items)), "pokou_sources": len(ours)}
        except mahizu.MahizuUnauthorized:
            result = {"ok": False, "message": "Clé refusée par Mahizu (absente, invalide ou désactivée)."}
        except mahizu.MahizuError as exc:
            result = {"ok": False, "message": str(exc)}
    _audit(db, user, "mahizu_pilotage_connection_test", "system_setting", None, {"ok": result["ok"]}, request)
    db.commit()
    return result


@router.post("/push")
def push_now(request: Request, user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """« Envoyer maintenant » : un tour complet, sous le même verrou que
    l'ordonnanceur (deux envois ne se chevauchent jamais)."""
    if not pilotage_config.load(db).enabled:
        raise HTTPException(status_code=409, detail="Aucune clé API Mahizu n'est configurée")
    result = push.run_locked(f"console:{process_instance_id()}", force=True, db=db)
    if result.get("busy"):
        raise HTTPException(status_code=409, detail="Un envoi est déjà en cours : réessaie dans une minute")
    _audit(db, user, "mahizu_pilotage_push", "system_setting", None,
           {"rows": result.get("rows", 0), "errors": len(result.get("errors") or [])}, request)
    db.commit()
    return result


# ── Alertes ─────────────────────────────────────────────────────────────

@router.get("/signals")
def list_signals(
    severity: Optional[str] = Query(None, pattern="^(LOW|MEDIUM|HIGH|CRITICAL)$"),
    handled: Optional[bool] = None,
    q: Optional[str] = Query(None, max_length=80),
    page: int = Query(1, ge=1),
    size: int = Query(25, ge=1, le=100),
    user: User = Depends(require_permission(VIEW)),
    db: Session = Depends(get_db),
):
    query = db.query(MahizuSignal)
    if severity:
        query = query.filter(MahizuSignal.severity == severity)
    if handled is True:
        query = query.filter(MahizuSignal.handled_at.isnot(None))
    elif handled is False:
        query = query.filter(MahizuSignal.handled_at.is_(None))
    if q:
        like = f"%{q.strip()}%"
        query = query.filter(MahizuSignal.title.ilike(like) | MahizuSignal.description.ilike(like))
    total = query.count()
    items = (
        query.order_by(MahizuSignal.received_at.desc(), MahizuSignal.id.desc())
        .offset((page - 1) * size).limit(size).all()
    )
    handlers = {uid: _admin_name(db, uid) for uid in {s.handled_by_id for s in items if s.handled_by_id}}
    return {"items": [signals.to_json(s, handlers) for s in items], "total": total, "page": page, "size": size}


class HandleBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    note: Optional[Annotated[str, Field(max_length=500)]] = None


@router.post("/signals/{signal_id}/handle")
def handle_signal(
    signal_id: int, request: Request, body: Optional[HandleBody] = None,
    user: User = Depends(require_permission(MANAGE)),
    db: Session = Depends(get_db),
):
    signal = db.get(MahizuSignal, signal_id)
    if signal is None:
        raise HTTPException(status_code=404, detail="Alerte introuvable")
    if signal.handled_at is None:
        signal.handled_at = datetime.utcnow()
        signal.handled_by_id = user.id
        signal.handled_note = ((body.note if body else None) or "").strip()[:500] or None
        _audit(db, user, "mahizu_signal_handled", "mahizu_signal", signal.id,
               {"mahizu_id": signal.mahizu_id, "severity": signal.severity}, request)
        db.commit()
    return signals.to_json(signal, {user.id: _admin_name(db, user.id), signal.handled_by_id:
                                    _admin_name(db, signal.handled_by_id)})


@router.post("/signals/replay")
def replay_signals(request: Request, user: User = Depends(require_permission(MANAGE)),
                   db: Session = Depends(get_db)):
    """Relit les 100 dernières alertes chez Mahizu et inscrit celles qui
    manquent (un webhook perdu n'est jamais renvoyé par Mahizu)."""
    config = pilotage_config.load(db)
    if not config.enabled:
        raise HTTPException(status_code=409, detail="Aucune clé API Mahizu n'est configurée")
    try:
        result = signals.replay(db, mahizu.MahizuClient(config.api_key, config.base_url))
    except mahizu.MahizuUnauthorized:
        return {"ok": False, "message": "Clé refusée par Mahizu (absente, invalide ou désactivée)."}
    except mahizu.MahizuError as exc:
        return {"ok": False, "message": str(exc)}
    _audit(db, user, "mahizu_signals_replay", "mahizu_signal", None,
           {"fetched": result["fetched"], "new": result["new"]}, request)
    db.commit()
    return {"ok": True, **result}
