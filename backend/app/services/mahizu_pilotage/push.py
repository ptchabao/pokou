"""L'envoi des indicateurs à Mahizu : ce qui est dû, ce qui manque, et
l'état du branchement.

Un tour (`push_due`) : pour chaque source, les périodes TERMINÉES des
30 derniers jours (heure + 2 min ; jour à 00 h 15 UTC ; Twilio à 2 h UTC)
qui ne figurent pas encore dans le registre `mahizu_pilotage_rows`. Au
premier lancement, c'est le rattrapage des 30 jours ; ensuite, une heure ou
un jour à la fois ; après une panne, ce qui manque. Les identifiants de
ligne stables protègent de tout doublon, même si le registre se perd.

Garanties :
- sans clé : rien ne part, rien n'est tenté (`{"enabled": False}`) ;
- une erreur de Mahizu (ou de Twilio) est journalisée et inscrite dans
  l'état, jamais levée : l'appelant (ordonnanceur, console) continue, et le
  tour suivant réessaie ;
- clé refusée (401) : plus d'essai pendant une heure avec la MÊME clé ;
- source pleine (413) : l'erreur s'affiche dans la console.
"""
from __future__ import annotations

import csv
import hashlib
import io
import json
import logging
from datetime import datetime, timedelta
from typing import Any, Optional

from sqlalchemy.orm import Session

from app.services.mahizu_pilotage import client as mahizu
from app.services.mahizu_pilotage import config as pilotage_config
from app.services.mahizu_pilotage import metrics, twilio_usage
from app.services.mahizu_pilotage.sources import SOURCES, SourceDef
from app.services.settings_service import get_setting, set_setting

logger = logging.getLogger(__name__)

BACKFILL_DAYS = 30
STATE_KEY = "mahizu_pilotage_state"
MAX_ERRORS = 10
AUTH_PAUSE = timedelta(hours=1)
LOCK_NAME = "mahizu_pilotage_push"
LOCK_TTL_SECONDS = 900


# ── État (réglage système JSON) ─────────────────────────────────────────

def _iso(value: Optional[datetime]) -> Optional[str]:
    return value.replace(microsecond=0).isoformat() + "Z" if value else None


def read_state(db: Session) -> dict:
    raw = get_setting(db, STATE_KEY)
    try:
        state = json.loads(raw) if raw else {}
    except ValueError:
        state = {}
    return state if isinstance(state, dict) else {}


def _write_state(db: Session, state: dict) -> None:
    set_setting(db, STATE_KEY, json.dumps(state, ensure_ascii=False))


def _fingerprint(api_key: str) -> str:
    """Pour reconnaître « la même clé » sans la garder : 12 caractères d'une
    empreinte SHA-256, qui ne permettent pas de la retrouver."""
    return hashlib.sha256(api_key.encode()).hexdigest()[:12]


def _add_error(state: dict, now: datetime, source: Optional[str], message: str) -> None:
    errors = list(state.get("errors") or [])
    errors.insert(0, {"at": _iso(now), "source": source, "message": str(message)[:300]})
    state["errors"] = errors[:MAX_ERRORS]


# ── Périodes dues ───────────────────────────────────────────────────────

def due_periods(source: SourceDef, now: datetime, backfill_days: int = BACKFILL_DAYS) -> list[datetime]:
    """Les périodes terminées (délai compris) des `backfill_days` derniers jours."""
    floor = metrics.hour_start if source.period == "hour" else metrics.day_start
    current = floor(now - timedelta(days=backfill_days))
    out = []
    while current + source.length + source.delay <= now:
        out.append(current)
        current += source.length
    return out


def _ledger_ids(db: Session, datasource_id: str) -> set[str]:
    from app.models import MahizuPilotageRow

    return {
        r for (r,) in db.query(MahizuPilotageRow.row_id).filter(MahizuPilotageRow.datasource_id == datasource_id).all()
    }


def _activity_history(db: Session, before: datetime) -> dict[str, Optional[int]]:
    from app.models import MahizuPilotageRow

    rows = (
        db.query(MahizuPilotageRow.row_values)
        .filter(MahizuPilotageRow.source_key == "activite_jour",
                MahizuPilotageRow.period_start >= before - timedelta(days=BACKFILL_DAYS + 8))
        .all()
    )
    out: dict[str, Optional[int]] = {}
    for (values,) in rows:
        if isinstance(values, dict) and values.get("date") and values.get("utilisateurs_actifs_jour") is not None:
            out[values["date"]] = values["utilisateurs_actifs_jour"]
    return out


def build_rows(db: Session, source: SourceDef, periods: list[datetime], now: datetime) -> list[dict]:
    """Les lignes prêtes à partir : `id` stable + colonnes de la source, dans
    l'ordre de la source, rien d'autre."""
    if not periods:
        return []
    periods = sorted(periods)
    if source.key == "inscriptions_heure":
        values = metrics.inscriptions_heure(db, periods, now)
    elif source.key == "inscriptions_jour":
        values = metrics.inscriptions_jour(db, periods, now)
    elif source.key == "paiements_jour":
        values = metrics.paiements_jour(db, periods, now)
    elif source.key == "activite_jour":
        values = metrics.activite_jour(db, periods, now, history=_activity_history(db, min(periods)))
    elif source.key == "twilio_jour":
        start = (min(periods) - timedelta(days=7)).date()
        end = max(periods).date()
        costs = twilio_usage.daily_costs(start, end)
        last = max(periods)
        balance = twilio_usage.balance_usd() if last + timedelta(days=1) <= now < last + timedelta(days=2) else None
        values = metrics.twilio_jour(costs, periods, now, balance)
    else:  # pragma: no cover
        raise ValueError(source.key)
    rows = []
    for period, value in zip(periods, values):
        row = {"id": source.row_id(period)}
        row.update({c: value.get(c) for c in source.columns})
        rows.append(row)
    return rows


def to_csv(source: SourceDef, rows: list[dict]) -> str:
    """Le CSV de création d'une source : l'en-tête (id + colonnes) et une
    première ligne réelle — c'est elle qui fixe le schéma chez Mahizu."""
    buffer = io.StringIO()
    writer = csv.writer(buffer, lineterminator="\n")
    header = ["id", *source.columns]
    writer.writerow(header)
    for row in rows:
        writer.writerow(["" if row.get(c) is None else row.get(c) for c in header])
    return buffer.getvalue()


# ── Sources chez Mahizu ─────────────────────────────────────────────────

def _created_id(payload: Any) -> Optional[str]:
    if isinstance(payload, dict):
        for key in ("id", "datasource_id"):
            if payload.get(key) is not None:
                return str(payload[key])
        inner = payload.get("datasource") or payload.get("data")
        if isinstance(inner, dict) and inner.get("id") is not None:
            return str(inner["id"])
    return None


def find_or_create(db: Session, api: mahizu.MahizuClient, source: SourceDef, slot: Optional[int],
                   first_row: dict) -> tuple[str, bool]:
    """L'identifiant Mahizu de la source : retrouvée par son nom, sinon créée
    (upload d'un CSV avec `first_row`), puis mémorisée. Rend (id, créée)."""
    name = source.name_for(slot)
    for item in api.all_datasources():
        if str(item.get("name") or "").strip() == name and item.get("id") is not None:
            ds_id = str(item["id"])
            set_setting(db, source.setting_key(slot), ds_id)
            logger.info("[MAHIZU] Source retrouvée : %s (id %s)", name, ds_id)
            return ds_id, False
    created = api.upload_datasource(name, to_csv(source, [first_row]), filename=f"{source.key}.csv")
    ds_id = _created_id(created)
    if not ds_id:
        raise mahizu.MahizuError("Création de la source : Mahizu n'a pas rendu d'identifiant")
    set_setting(db, source.setting_key(slot), ds_id)
    logger.info("[MAHIZU] Source créée : %s (id %s)", name, ds_id)
    return ds_id, True


def _record(db: Session, source: SourceDef, ds_id: str, rows: list[dict], periods: dict[str, datetime],
            outcome: str, now: datetime) -> None:
    from app.models import MahizuPilotageRow

    existing = _ledger_ids(db, ds_id)
    for row in rows:
        if row["id"] in existing:
            continue
        db.add(MahizuPilotageRow(
            source_key=source.key, datasource_id=ds_id, row_id=row["id"], period_start=periods[row["id"]],
            outcome=outcome, row_values={k: v for k, v in row.items() if k != "id"}, sent_at=now,
        ))
    db.commit()


def _push_slot(db: Session, api: mahizu.MahizuClient, source: SourceDef, slot: Optional[int],
               periods: list[datetime], now: datetime, retried: bool = False) -> dict:
    ds_id = get_setting(db, source.setting_key(slot)) or None
    sent = _ledger_ids(db, ds_id) if ds_id else set()
    missing = [p for p in periods if source.row_id(p) not in sent]
    result = {"datasource_id": ds_id, "rows": 0, "inserted": 0, "duplicate": 0, "created": False}
    if not missing:
        return result
    rows = build_rows(db, source, missing, now)
    by_id = {source.row_id(p): p for p in missing}
    if not ds_id:
        # La ligne la plus récente fixe le schéma : elle est complète (le
        # solde Twilio, les actifs du jour ne sont connus que pour elle).
        first = rows[-1]
        ds_id, created = find_or_create(db, api, source, slot, first)
        result.update(datasource_id=ds_id, created=created)
        if created:
            _record(db, source, ds_id, [first], by_id, "uploaded", now)
            rows = rows[:-1]
            result["rows"] += 1
            result["inserted"] += 1
        else:
            already = _ledger_ids(db, ds_id)
            rows = [r for r in rows if r["id"] not in already]
    try:
        for start in range(0, len(rows), mahizu.ROWS_PER_CALL):
            chunk = rows[start:start + mahizu.ROWS_PER_CALL]
            answer = api.append_rows(ds_id, chunk)
            result["rows"] += len(chunk)
            result["inserted"] += int((answer or {}).get("inserted") or 0)
            result["duplicate"] += int((answer or {}).get("duplicate") or 0)
            _record(db, source, ds_id, chunk, by_id, "sent", now)
    except mahizu.MahizuNotFound:
        # Source supprimée chez Mahizu, ou clé d'un autre compte : on
        # l'oublie, on la retrouve ou la recrée, et on renvoie (une fois).
        db.rollback()
        from app.models import SystemSetting

        db.query(SystemSetting).filter(SystemSetting.key == source.setting_key(slot)).delete()
        db.commit()
        if retried:
            raise
        logger.warning("[MAHIZU] Source %s introuvable chez Mahizu : recréation", source.name_for(slot))
        return _push_slot(db, api, source, slot, periods, now, retried=True)
    return result


def push_source(db: Session, api: mahizu.MahizuClient, source: SourceDef, now: datetime) -> dict:
    periods = due_periods(source, now)
    slots: dict[Optional[int], list[datetime]] = {}
    for p in periods:
        slots.setdefault(source.slot(p), []).append(p)
    totals = {"rows": 0, "inserted": 0, "duplicate": 0, "created": [], "datasources": {}}
    for slot, items in sorted(slots.items(), key=lambda kv: kv[0] or 0):
        r = _push_slot(db, api, source, slot, items, now)
        totals["rows"] += r["rows"]
        totals["inserted"] += r["inserted"]
        totals["duplicate"] += r["duplicate"]
        if r["created"]:
            totals["created"].append(source.name_for(slot))
        if r["datasource_id"]:
            totals["datasources"][source.name_for(slot)] = r["datasource_id"]
    return totals


# ── Le tour complet ─────────────────────────────────────────────────────

def push_due(db: Session, now: Optional[datetime] = None, *, api: Optional[mahizu.MahizuClient] = None,
             force: bool = False) -> dict:
    """Envoie ce qui est dû. Ne lève jamais : le bilan dit ce qui a échoué.
    `force` (bouton « Envoyer maintenant ») passe outre la pause d'une heure
    après une clé refusée."""
    now = now or datetime.utcnow()
    config = pilotage_config.load(db)
    if not config.enabled:
        return {"enabled": False, "sources": {}}
    state = read_state(db)
    fingerprint = _fingerprint(config.api_key)
    paused_until = state.get("auth_paused_until")
    if (not force and paused_until and state.get("auth_failed_key") == fingerprint
            and paused_until > _iso(now)):
        return {"enabled": True, "skipped": "clé refusée par Mahizu : nouvel essai après " + paused_until,
                "sources": {}}
    api = api or mahizu.MahizuClient(config.api_key, config.base_url)
    summary: dict[str, Any] = {"enabled": True, "sources": {}, "errors": []}
    full = dict(state.get("full") or {})
    for source in SOURCES:
        if source.key == "twilio_jour" and not twilio_usage.configured():
            summary["sources"][source.key] = {"skipped": "Twilio non configuré"}
            continue
        try:
            result = push_source(db, api, source, now)
            summary["sources"][source.key] = result
            for ds in result.get("datasources", {}).values():
                full.pop(ds, None)
        except mahizu.MahizuUnauthorized as exc:
            db.rollback()
            logger.error("[MAHIZU] %s", exc)
            summary["errors"].append({"source": source.key, "message": str(exc)})
            _add_error(state, now, source.key, str(exc))
            state["auth_failed_key"] = fingerprint
            state["auth_paused_until"] = _iso(now + AUTH_PAUSE)
            break
        except mahizu.MahizuSourceFull as exc:
            db.rollback()
            logger.error("[MAHIZU] %s : %s", source.name, exc)
            summary["errors"].append({"source": source.key, "message": str(exc)})
            _add_error(state, now, source.key, str(exc))
            full[source.key] = _iso(now)
        except (mahizu.MahizuError, twilio_usage.TwilioUsageError) as exc:
            db.rollback()
            logger.warning("[MAHIZU] Envoi %s en échec : %s", source.key, exc)
            summary["errors"].append({"source": source.key, "message": str(exc)})
            _add_error(state, now, source.key, str(exc))
        except Exception as exc:  # noqa: BLE001 — une panne ne doit rien casser
            db.rollback()
            logger.exception("[MAHIZU] Envoi %s : erreur inattendue", source.key)
            summary["errors"].append({"source": source.key, "message": f"{type(exc).__name__}"})
            _add_error(state, now, source.key, f"Erreur inattendue ({type(exc).__name__})")
    else:
        if state.get("auth_failed_key") == fingerprint:
            state.pop("auth_failed_key", None)
            state.pop("auth_paused_until", None)
    state["full"] = full
    state["last_attempt_at"] = _iso(now)
    sent = sum(int(s.get("rows") or 0) for s in summary["sources"].values() if isinstance(s, dict))
    if not summary["errors"]:
        state["last_success_at"] = _iso(now)
        if sent:
            state["last_rows_at"] = _iso(now)
    state["last_result"] = {
        "at": _iso(now), "rows": sent, "errors": len(summary["errors"]),
    }
    _write_state(db, state)
    summary["rows"] = sent
    return summary


def run_locked(owner: str, now: Optional[datetime] = None, *, force: bool = False,
               db: Optional[Session] = None) -> dict:
    """Un tour sous verrou distribué (ordonnanceur ou bouton de la console) :
    deux tours ne se chevauchent jamais. Sans `db`, une session est ouverte
    (et refermée) pour le tour."""
    from app.core import distributed_lock
    from app.core.database import SessionLocal

    if not distributed_lock.acquire(LOCK_NAME, LOCK_TTL_SECONDS, owner):
        return {"enabled": True, "skipped": "Un envoi est déjà en cours", "busy": True, "sources": {}}
    own = db is None
    session = SessionLocal() if own else db
    try:
        return push_due(session, now, force=force)
    finally:
        if own:
            session.close()
        distributed_lock.release(LOCK_NAME, owner)


# ── Lecture (console) ───────────────────────────────────────────────────

def sources_status(db: Session, now: Optional[datetime] = None) -> list[dict]:
    """Chaque source : nom, identifiant Mahizu, lignes envoyées, reste avant
    le plafond de 10 000, dernière période envoyée."""
    from sqlalchemy import func

    from app.models import MahizuPilotageRow, SystemSetting

    now = now or datetime.utcnow()
    stored = {
        k: v for k, v in db.query(SystemSetting.key, SystemSetting.value)
        .filter(SystemSetting.key.like("mahizu_pilotage_ds_%")).all()
    }
    out = []
    for source in SOURCES:
        slots = [None]
        if source.yearly:
            years = sorted({source.slot(datetime(int(k.rsplit("_", 1)[1]), 1, 1))
                            for k in stored if k.startswith(source.setting_key(None) + "_")
                            and k.rsplit("_", 1)[1].isdigit()} | {source.slot(now)})
            slots = years
        for slot in slots:
            ds_id = stored.get(source.setting_key(slot))
            count, last = 0, None
            if ds_id:
                count, last = db.query(func.count(MahizuPilotageRow.id), func.max(MahizuPilotageRow.period_start)) \
                    .filter(MahizuPilotageRow.datasource_id == ds_id).one()
            out.append({
                "key": source.key,
                "name": source.name_for(slot),
                "period": source.period,
                "description": source.description,
                "columns": ["id", *source.columns],
                "datasource_id": ds_id,
                "rows": int(count or 0),
                "capacity": mahizu.SOURCE_CAPACITY,
                "remaining": mahizu.SOURCE_CAPACITY - int(count or 0),
                "last_period": _iso(last),
                "current": slot is None or slot == source.slot(now),
            })
    return out
