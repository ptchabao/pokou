"""Console : « Inscriptions du site ».

Les adresses laissées sur pokou.app (« Me prévenir de la sortie »,
« Inscrire ma pharmacie », « Devenir coursier »), avec leur source et leur
date — rien d'autre n'est enregistré (voir api/public/inscription.py).

Lecture et export CSV : `users.view`. L'export est journalisé : il contient
des adresses e-mail.
"""
import csv
import io
from datetime import date, datetime, time
from typing import Optional

from fastapi import APIRouter, Depends, Query, Request, Response
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.public.inscription import SOURCES
from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import User
from app.models.site_inscription import SiteInscription

router = APIRouter(prefix="/admin/site-inscriptions", tags=["Administration — inscriptions du site"])

_SOURCE_PATTERN = "^(" + "|".join(SOURCES) + ")$"
_EXPORT_LIMIT = 50000


def _query(db: Session, q: Optional[str], source: Optional[str], date_from: Optional[date], date_to: Optional[date]):
    query = db.query(SiteInscription)
    if q:
        query = query.filter(SiteInscription.email.contains(q.strip().lower()))
    if source:
        query = query.filter(SiteInscription.source == source)
    if date_from:
        query = query.filter(SiteInscription.created_at >= datetime.combine(date_from, time.min))
    if date_to:
        query = query.filter(SiteInscription.created_at <= datetime.combine(date_to, time.max))
    return query.order_by(SiteInscription.created_at.desc(), SiteInscription.id.desc())


def _cell(value: str) -> str:
    """Une adresse qui commencerait par = + - @ serait lue comme une formule
    par un tableur : on la préfixe d'une apostrophe dans l'export."""
    return "'" + value if value[:1] in ("=", "+", "-", "@") else value


def _row(item: SiteInscription) -> dict:
    return {"id": item.id, "email": item.email, "source": item.source,
            "created_at": item.created_at.isoformat() if item.created_at else None}


@router.get("/summary")
def inscriptions_summary(
    user: User = Depends(require_permission("users.view")),
    db: Session = Depends(get_db),
):
    """Le nombre d'inscriptions par source, et le nombre d'adresses distinctes."""
    counts = dict(db.query(SiteInscription.source, func.count(SiteInscription.id))
                  .group_by(SiteInscription.source).all())
    return {
        "by_source": {s: int(counts.get(s, 0)) for s in SOURCES},
        "total": int(sum(counts.values())),
        "distinct_emails": int(db.query(func.count(func.distinct(SiteInscription.email))).scalar() or 0),
    }


@router.get("")
def inscriptions_list(
    q: Optional[str] = Query(None, max_length=120),
    source: Optional[str] = Query(None, pattern=_SOURCE_PATTERN),
    date_from: Optional[date] = None,
    date_to: Optional[date] = None,
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=200),
    user: User = Depends(require_permission("users.view")),
    db: Session = Depends(get_db),
):
    query = _query(db, q, source, date_from, date_to)
    total = query.count()
    items = query.offset((page - 1) * size).limit(size).all()
    return {"items": [_row(i) for i in items], "total": total, "page": page, "size": size}


@router.get("/export.csv")
def inscriptions_export(
    request: Request,
    q: Optional[str] = Query(None, max_length=120),
    source: Optional[str] = Query(None, pattern=_SOURCE_PATTERN),
    date_from: Optional[date] = None,
    date_to: Optional[date] = None,
    user: User = Depends(require_permission("users.view")),
    db: Session = Depends(get_db),
):
    """CSV (UTF-8 avec BOM, pour Excel) : adresse, source, date (UTC)."""
    rows = _query(db, q, source, date_from, date_to).limit(_EXPORT_LIMIT).all()
    filters = {k: (v.isoformat() if isinstance(v, date) else v) for k, v in {
        "q": q, "source": source, "date_from": date_from, "date_to": date_to}.items() if v is not None}
    _audit(db, user, "site_inscriptions_export", "site_inscription", None, {"rows": len(rows), "filters": filters}, request)
    db.commit()
    buffer = io.StringIO()
    writer = csv.writer(buffer, delimiter=";")
    writer.writerow(["email", "source", "date_utc"])
    for item in rows:
        writer.writerow([_cell(item.email), item.source, item.created_at.strftime("%Y-%m-%d %H:%M:%S") if item.created_at else ""])
    stamp = datetime.utcnow().strftime("%Y%m%d-%H%M")
    return Response(
        content=("﻿" + buffer.getvalue()).encode("utf-8"),
        media_type="text/csv; charset=utf-8",
        headers={"Content-Disposition": f'attachment; filename="pokou-inscriptions-site-{stamp}.csv"'},
    )
