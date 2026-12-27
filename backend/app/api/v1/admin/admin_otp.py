"""Console : « Codes de connexion ».

Combien de codes chaque numéro a demandés, par quel canal ils sont partis,
ce qu'est devenu chacun (vérifié, faux, expiré, refusé), et si le compte est
allé au bout de l'inscription — pour que le support voie qui bloque à
l'inscription sans mettre à jour les applis (au Togo, les SMS de Moov
arrivent mal).

Lecture : `otp.view`. Déblocage d'un numéro : `otp.manage`, motif
obligatoire, journalisé. Le code n'est nulle part : ni dans le journal, ni
dans les réponses, ni dans l'export.
"""
from datetime import date, datetime, time
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request, Response
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import User
from app.services.auth import otp_journal, otp_service

router = APIRouter(prefix="/admin/otp", tags=["Administration — codes de connexion"])

_STATUS_PATTERN = "^(never_registered|registered|not_activated|activated|active|disabled|deleted)$"
_SORT_PATTERN = "^(last_request|requests_total|requests_24h|requests_7d|wrong_codes|phone|name|status)$"
_EXPORT_LIMIT = 10000


def _phone(raw: str) -> str:
    try:
        return otp_service.normalize_phone(raw)
    except otp_service.OTPInvalidError as exc:
        raise HTTPException(status_code=422, detail="Numéro invalide") from exc


def _bounds(date_from: Optional[date], date_to: Optional[date]):
    since = datetime.combine(date_from, time.min) if date_from else None
    until = datetime.combine(date_to, time.max) if date_to else None
    return since, until


def _filtered(db: Session, q, status, country, min_requests, locked, date_from, date_to, sort, direction):
    since, until = _bounds(date_from, date_to)
    rows = otp_journal.phone_rows(db, since=since, until=until)
    return otp_journal.filter_rows(
        rows, q=q, status=status, country=country, min_requests=min_requests, locked=locked,
        sort=sort, direction=direction,
    )


@router.get("/summary")
def otp_summary(
    user: User = Depends(require_permission("otp.view")),
    db: Session = Depends(get_db),
):
    """Tuiles : codes du jour et des 7 jours, taux de vérification, numéros
    bloqués à l'inscription, répartition par canal, et depuis quand le
    journal compte."""
    return otp_journal.summary(db)


@router.get("/numbers")
def otp_numbers(
    q: Optional[str] = Query(None, max_length=80),
    status: Optional[str] = Query(None, pattern=_STATUS_PATTERN),
    country: Optional[str] = Query(None, min_length=2, max_length=2),
    min_requests: Optional[int] = Query(None, ge=1, le=10000),
    locked: Optional[bool] = None,
    date_from: Optional[date] = None,
    date_to: Optional[date] = None,
    sort: str = Query("last_request", pattern=_SORT_PATTERN),
    dir: str = Query("desc", pattern="^(asc|desc)$"),
    page: int = Query(1, ge=1),
    size: int = Query(25, ge=1, le=100),
    user: User = Depends(require_permission("otp.view")),
    db: Session = Depends(get_db),
):
    """Une ligne par numéro ayant demandé au moins un code (90 jours)."""
    rows = _filtered(db, q, status, country, min_requests, locked, date_from, date_to, sort, dir)
    start = (page - 1) * size
    return {
        "items": rows[start:start + size],
        "total": len(rows),
        "page": page,
        "size": size,
        **otp_journal.journal_bounds(db),
    }


@router.get("/export.csv")
def otp_export(
    request: Request,
    q: Optional[str] = Query(None, max_length=80),
    status: Optional[str] = Query(None, pattern=_STATUS_PATTERN),
    country: Optional[str] = Query(None, min_length=2, max_length=2),
    min_requests: Optional[int] = Query(None, ge=1, le=10000),
    locked: Optional[bool] = None,
    date_from: Optional[date] = None,
    date_to: Optional[date] = None,
    sort: str = Query("last_request", pattern=_SORT_PATTERN),
    dir: str = Query("desc", pattern="^(asc|desc)$"),
    user: User = Depends(require_permission("otp.view")),
    db: Session = Depends(get_db),
):
    """Export CSV de la liste filtrée (UTF-8 avec BOM, pour Excel), au plus
    10 000 numéros. Aucun code. L'export est journalisé : il contient des
    numéros de téléphone."""
    rows = _filtered(db, q, status, country, min_requests, locked, date_from, date_to, sort, dir)[:_EXPORT_LIMIT]
    filters = {k: (v.isoformat() if isinstance(v, date) else v) for k, v in {
        "q": q, "status": status, "country": country, "min_requests": min_requests, "locked": locked,
        "date_from": date_from, "date_to": date_to,
    }.items() if v is not None}
    _audit(db, user, "otp_export", "otp_phone", None, {"rows": len(rows), "filters": filters}, request)
    db.commit()
    stamp = datetime.utcnow().strftime("%Y%m%d-%H%M")
    content = "﻿" + otp_journal.to_csv(rows)
    return Response(
        content=content.encode("utf-8"),
        media_type="text/csv; charset=utf-8",
        headers={"Content-Disposition": f'attachment; filename="pokou-codes-connexion-{stamp}.csv"'},
    )


@router.get("/numbers/{phone}")
def otp_number(
    phone: str,
    user: User = Depends(require_permission("otp.view")),
    db: Session = Depends(get_db),
):
    """La fiche d'un numéro : statut du compte, verrouillage en cours et
    chronologie de chaque demande (heure, canal, issue)."""
    detail = otp_journal.phone_detail(db, _phone(phone))
    if detail is None:
        raise HTTPException(status_code=404, detail="Aucune demande de code ni aucun compte pour ce numéro")
    return detail


@router.get("/numbers/{phone}/twilio")
def otp_number_twilio(
    phone: str,
    user: User = Depends(require_permission("otp.view")),
    db: Session = Depends(get_db),
):
    """« Voir chez Twilio » : relit, à la demande, l'état de remise des
    messages et des tentatives Verify de ce numéro."""
    try:
        return otp_journal.twilio_delivery(db, _phone(phone))
    except otp_journal.TwilioNotConfigured as exc:
        raise HTTPException(status_code=409, detail=str(exc)) from exc


class UnblockBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=280)


@router.post("/numbers/{phone}/unblock")
def otp_number_unblock(
    phone: str,
    body: UnblockBody,
    request: Request,
    user: User = Depends(require_permission("otp.manage")),
    db: Session = Depends(get_db),
):
    """« Débloquer ce numéro » : lève la limite de demandes et le
    verrouillage en cours, sans rien effacer du journal. La personne peut
    redemander un code tout de suite. Motif obligatoire, journalisé."""
    normalized = _phone(phone)
    neutralized = otp_journal.unblock(db, normalized)
    account = db.query(User.id).filter(User.phone == normalized).scalar()
    _audit(
        db, user, "otp_unblock", "user" if account else "otp_phone", account,
        {"phone": normalized, "reason": body.reason.strip(), "neutralized_codes": neutralized},
        request,
    )
    db.commit()
    detail = otp_journal.phone_detail(db, normalized)
    return {"phone": normalized, "neutralized_codes": neutralized, "lock": detail["lock"] if detail else None}
