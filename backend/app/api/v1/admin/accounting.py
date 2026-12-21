"""Comptabilité (SYSCOHADA révisé) — référentiels, écritures, journaux,
balances, lettrage, clôture, audit.

Permissions : accounting.view (lecture), .entry (saisie : brouillons),
.validate (validation et extourne, jamais de ses propres saisies sauf
super-administrateur), .close (verrouillage des périodes, clôture),
.settings (plan, journaux, exercices, devises, TVA, tiers).
Chaque action écrit au journal d'audit.
"""
from datetime import date, datetime, timedelta
from decimal import Decimal
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.models import AuditLog, User
from app.models.accounting import (
    AccAccount, AccAttachment, AccCostCenter, AccCurrency, AccEntry, AccEntryLine, AccFiscalYear, AccJournal,
    AccPeriod, AccRate, AccRecurring, AccSetting, AccTier, AccTreasuryAccount, AccVatRate,
)
from app.services.accounting import ledger, ops, reports, trade
from app.services.accounting.chart import TIER_KINDS, TIER_LABELS
from app.services.accounting.deps import Amt, csv_response, done, gate
from app.services.accounting.ledger import AccError

router = APIRouter(prefix="/admin/accounting", tags=["Comptabilité"])

VIEW, ENTRY, VALIDATE, CLOSE, SETTINGS = (gate(f"accounting.{p}") for p in ("view", "entry", "validate", "close", "settings"))


class Body(BaseModel):
    model_config = ConfigDict(extra="forbid")


# ── Sérialisation ─────────────────────────────────────────────────────────

def account_json(a: AccAccount) -> dict:
    return {"id": a.id, "code": a.code, "label": a.label, "class_no": a.class_no, "is_header": a.is_header,
            "is_collective": a.is_collective, "is_system": a.is_system, "is_active": a.is_active}


def tier_json(t: AccTier) -> dict:
    return {"id": t.id, "kind": t.kind, "kind_label": TIER_LABELS.get(t.kind, t.kind), "code": t.code, "name": t.name,
            "collective": t.collective_account.code, "collective_account_id": t.collective_account_id, "email": t.email,
            "phone": t.phone, "address": t.address, "tax_id": t.tax_id, "payment_terms_days": t.payment_terms_days,
            "is_active": t.is_active}


def _names(db: Session, ids: set) -> dict:
    ids = {i for i in ids if i}
    return {u.id: (u.full_name or u.email or f"#{u.id}") for u in db.query(User).filter(User.id.in_(ids)).all()} if ids else {}


def entry_json(db: Session, e: AccEntry, with_lines: bool = True) -> dict:
    names = _names(db, {e.created_by, e.validated_by})
    out = {"id": e.id, "number": e.number, "status": e.status, "date": e.entry_date.isoformat(), "label": e.label,
           "reference": e.reference, "journal": e.journal.code, "journal_id": e.journal_id, "source": e.source,
           "source_id": e.source_id, "fiscal_year_id": e.fiscal_year_id, "reverses_entry_id": e.reverses_entry_id,
           "reversed_by_id": e.reversed_by_id, "created_by": names.get(e.created_by), "created_by_id": e.created_by,
           "validated_by": names.get(e.validated_by), "validated_at": e.validated_at.isoformat() if e.validated_at else None,
           "total_debit": sum(l.debit for l in e.lines), "total_credit": sum(l.credit for l in e.lines),
           "attachments": db.query(AccAttachment).filter(AccAttachment.entry_id == e.id).count()}
    if with_lines:
        out["lines"] = [{"id": l.id, "account_id": l.account_id, "account": l.account.code, "account_label": l.account.label,
                         "tier_id": l.tier_id, "tier": l.tier.name if l.tier else None, "label": l.label, "debit": l.debit,
                         "credit": l.credit, "due_date": l.due_date.isoformat() if l.due_date else None,
                         "cost_center_id": l.cost_center_id, "lettering": l.lettering_code} for l in e.lines]
    return out


def _get(db: Session, model, id_: int, what: str):
    obj = db.get(model, id_)
    if obj is None:
        raise HTTPException(404, f"{what} introuvable")
    return obj


# ── Référentiels (lecture) ────────────────────────────────────────────────

@router.get("/meta")
def meta(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    today = date.today()
    fys = db.query(AccFiscalYear).order_by(AccFiscalYear.start_date).all()
    current = next((f for f in fys if f.start_date <= today <= f.end_date), fys[-1] if fys else None)
    return {
        "fiscal_years": [{"id": f.id, "label": f.label, "start": f.start_date.isoformat(), "end": f.end_date.isoformat(),
                          "status": f.status} for f in fys],
        "current_fiscal_year_id": current.id if current else None,
        "journals": [{"id": j.id, "code": j.code, "label": j.label, "kind": j.kind} for j in db.query(AccJournal).order_by(AccJournal.code)],
        "treasury": [{"id": t.id, "label": t.label, "kind": t.kind, "account": t.account.code, "account_id": t.account_id}
                     for t in db.query(AccTreasuryAccount).filter(AccTreasuryAccount.is_active.is_(True))],
        "cost_centers": [{"id": c.id, "code": c.code, "label": c.label} for c in db.query(AccCostCenter).filter(AccCostCenter.is_active.is_(True))],
        "vat_rates": [{"id": v.id, "country": v.country, "label": v.label, "rate": float(v.rate), "is_default": v.is_default}
                      for v in db.query(AccVatRate).filter(AccVatRate.is_active.is_(True))],
        "tier_kinds": [{"key": k, "label": l, "collective": TIER_KINDS[k]} for k, l in TIER_LABELS.items()],
        "base_currency": "XOF",
        "can": {"segregation_exempt": ledger.is_super(user)},
    }


@router.get("/accounts")
def list_accounts(q: Optional[str] = None, class_no: Optional[int] = None, postable: bool = False, collective: bool = False,
                  user: User = Depends(VIEW), db: Session = Depends(get_db)):
    query = db.query(AccAccount)
    if q:
        like = f"%{q.strip()}%"
        query = query.filter(or_(AccAccount.code.like(f"{q.strip()}%"), AccAccount.label.ilike(like)))
    if class_no:
        query = query.filter(AccAccount.class_no == class_no)
    if postable:
        query = query.filter(AccAccount.is_header.is_(False), AccAccount.is_active.is_(True))
    if collective:
        query = query.filter(AccAccount.is_collective.is_(True))
    return {"items": [account_json(a) for a in query.order_by(AccAccount.code).limit(1000)]}


class AccountBody(Body):
    code: str = Field(pattern=r"^[0-9]{3,10}$")
    label: str = Field(min_length=2, max_length=200)
    is_collective: bool = False


@router.post("/accounts", status_code=201)
def create_account(body: AccountBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    """Sous-compte personnalisé : il doit descendre d'un compte du plan (son préfixe existe)."""
    if db.query(AccAccount).filter(AccAccount.code == body.code).first():
        raise HTTPException(409, "Ce compte existe déjà")
    parent = next((db.query(AccAccount).filter(AccAccount.code == body.code[:n]).first() for n in range(len(body.code) - 1, 0, -1)
                   if db.query(AccAccount).filter(AccAccount.code == body.code[:n]).first()), None)
    if parent is None:
        raise HTTPException(422, "Le compte doit descendre d'un compte du plan SYSCOHADA (ex. 52xx sous 52)")
    a = AccAccount(code=body.code, label=body.label, class_no=int(body.code[0]), is_header=False,
                   is_collective=body.is_collective, is_system=False)
    db.add(a)
    db.flush()
    done(db, user, "acc_account_create", "acc_account", a.id, {"code": a.code, "label": a.label}, request)
    return account_json(a)


class AccountPatch(Body):
    label: Optional[str] = Field(None, min_length=2, max_length=200)
    is_active: Optional[bool] = None


@router.patch("/accounts/{account_id}")
def patch_account(account_id: int, body: AccountPatch, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    a = _get(db, AccAccount, account_id, "Compte")
    if body.label and a.is_system:
        raise HTTPException(409, "Le libellé d'un compte du plan officiel ne se change pas : crée un sous-compte")
    if body.is_active is False and db.query(AccEntryLine).filter(AccEntryLine.account_id == a.id).first() and a.is_system:
        raise HTTPException(409, "Un compte officiel déjà mouvementé ne se désactive pas")
    if body.label:
        a.label = body.label
    if body.is_active is not None:
        a.is_active = body.is_active
    done(db, user, "acc_account_update", "acc_account", a.id, body.model_dump(exclude_none=True), request)
    return account_json(a)


@router.delete("/accounts/{account_id}")
def delete_account(account_id: int, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    a = _get(db, AccAccount, account_id, "Compte")
    if a.is_system:
        raise HTTPException(409, "Un compte du plan officiel ne se supprime pas")
    if db.query(AccEntryLine).filter(AccEntryLine.account_id == a.id).first():
        raise HTTPException(409, "Ce compte a des mouvements : désactive-le")
    db.delete(a)
    done(db, user, "acc_account_delete", "acc_account", account_id, {"code": a.code}, request)
    return {"ok": True}


# ── Exercices, périodes, journaux ─────────────────────────────────────────

@router.get("/fiscal-years")
def fiscal_years(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return {"items": [{"id": f.id, "label": f.label, "start": f.start_date.isoformat(), "end": f.end_date.isoformat(),
                       "status": f.status, "closed_at": f.closed_at.isoformat() if f.closed_at else None, "result": f.result_amount,
                       "periods": [{"id": p.id, "label": p.label, "start": p.start_date.isoformat(), "end": p.end_date.isoformat(),
                                    "locked": p.locked} for p in f.periods]}
                      for f in db.query(AccFiscalYear).order_by(AccFiscalYear.start_date)]}


class FiscalYearBody(Body):
    start: date
    end: date
    label: Optional[str] = Field(None, max_length=40)


@router.post("/fiscal-years", status_code=201)
def new_fiscal_year(body: FiscalYearBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    fy = ledger.create_fiscal_year(db, body.start, body.end, body.label)
    done(db, user, "acc_fiscal_year_create", "acc_fiscal_year", fy.id, {"label": fy.label}, request)
    return {"id": fy.id, "label": fy.label}


@router.post("/periods/{period_id}/lock")
def lock_period(period_id: int, request: Request, user: User = Depends(CLOSE), db: Session = Depends(get_db)):
    p = _get(db, AccPeriod, period_id, "Période")
    p.locked, p.locked_at, p.locked_by = True, datetime.utcnow(), user.id
    done(db, user, "acc_period_lock", "acc_period", p.id, {"period": p.label}, request)
    return {"ok": True}


@router.post("/periods/{period_id}/unlock")
def unlock_period(period_id: int, request: Request, user: User = Depends(CLOSE), db: Session = Depends(get_db)):
    p = _get(db, AccPeriod, period_id, "Période")
    if p.fiscal_year.status == "CLOSED":
        raise HTTPException(409, "L'exercice est clos : ses périodes restent verrouillées")
    p.locked, p.locked_at, p.locked_by = False, None, None
    done(db, user, "acc_period_unlock", "acc_period", p.id, {"period": p.label}, request)
    return {"ok": True}


class JournalBody(Body):
    code: str = Field(pattern=r"^[A-Z0-9]{2,6}$")
    label: str = Field(min_length=2, max_length=80)
    kind: str = Field(pattern=r"^(VT|AC|BQ|CA|OD|AN)$")


@router.post("/journals", status_code=201)
def create_journal(body: JournalBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    if db.query(AccJournal).filter(AccJournal.code == body.code).first():
        raise HTTPException(409, "Ce code de journal existe déjà")
    j = AccJournal(**body.model_dump())
    db.add(j)
    db.flush()
    done(db, user, "acc_journal_create", "acc_journal", j.id, body.model_dump(), request)
    return {"id": j.id, "code": j.code}


# ── Devises, taux, TVA, réglages ──────────────────────────────────────────

@router.get("/currencies")
def currencies(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    latest = {}
    for r in db.query(AccRate).order_by(AccRate.rate_date):
        latest[r.currency] = r
    return {"items": [{"code": c.code, "label": c.label, "decimals": c.decimals, "is_base": c.is_base,
                       "rate": str(latest[c.code].rate) if c.code in latest else (None if not c.is_base else "1"),
                       "rate_date": latest[c.code].rate_date.isoformat() if c.code in latest else None}
                      for c in db.query(AccCurrency).order_by(AccCurrency.code)],
            "rates": [{"id": r.id, "currency": r.currency, "date": r.rate_date.isoformat(), "rate": str(r.rate)}
                      for r in db.query(AccRate).order_by(AccRate.rate_date.desc()).limit(200)]}


class CurrencyBody(Body):
    code: str = Field(pattern=r"^[A-Z]{3}$")
    label: str = Field(min_length=2, max_length=60)
    decimals: int = Field(ge=0, le=4)


@router.post("/currencies", status_code=201)
def add_currency(body: CurrencyBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    if db.get(AccCurrency, body.code):
        raise HTTPException(409, "Devise déjà définie")
    db.add(AccCurrency(**body.model_dump(), is_base=False))
    done(db, user, "acc_currency_create", "acc_currency", None, body.model_dump(), request)
    return {"ok": True}


class RateBody(Body):
    currency: str = Field(pattern=r"^[A-Z]{3}$")
    rate_date: date
    rate: Decimal = Field(gt=0, max_digits=18, decimal_places=6)


@router.post("/rates", status_code=201)
def add_rate(body: RateBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    cur = db.get(AccCurrency, body.currency)
    if cur is None or cur.is_base:
        raise HTTPException(422, "Devise étrangère inconnue (la devise de tenue est le XOF)")
    row = db.query(AccRate).filter(AccRate.currency == body.currency, AccRate.rate_date == body.rate_date).first()
    if row:
        row.rate = body.rate
    else:
        db.add(AccRate(currency=body.currency, rate_date=body.rate_date, rate=body.rate))
    done(db, user, "acc_rate_set", "acc_currency", None, {"currency": body.currency, "date": str(body.rate_date), "rate": str(body.rate)}, request)
    return {"ok": True}


@router.get("/convert")
def convert(amount: Decimal, from_: str = Query(alias="from"), to: str = "XOF", on: Optional[date] = None,
            user: User = Depends(VIEW), db: Session = Depends(get_db)):
    def rate(code: str) -> Decimal:
        if code == "XOF":
            return Decimal(1)
        q = db.query(AccRate).filter(AccRate.currency == code)
        if on:
            q = q.filter(AccRate.rate_date <= on)
        r = q.order_by(AccRate.rate_date.desc()).first()
        if r is None:
            raise HTTPException(404, f"Aucun taux pour {code}")
        return r.rate
    xof = amount * rate(from_)
    res = xof / rate(to)
    dec = db.get(AccCurrency, to)
    res = res.quantize(Decimal(1) if not dec or dec.decimals == 0 else Decimal(10) ** -dec.decimals)
    return {"amount": str(res), "currency": to}


@router.get("/vat-rates")
def vat_rates(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return {"items": [{"id": v.id, "country": v.country, "label": v.label, "rate": float(v.rate), "is_default": v.is_default,
                       "is_active": v.is_active} for v in db.query(AccVatRate).order_by(AccVatRate.country, AccVatRate.rate)]}


class VatBody(Body):
    country: Optional[str] = Field(None, pattern=r"^[A-Z]{2}$")
    label: str = Field(min_length=2, max_length=80)
    rate: Decimal = Field(ge=0, le=50, max_digits=6, decimal_places=3)
    is_default: bool = False


@router.post("/vat-rates", status_code=201)
def add_vat(body: VatBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    if body.is_default:
        db.query(AccVatRate).filter(AccVatRate.country == body.country).update({AccVatRate.is_default: False})
    v = AccVatRate(**body.model_dump())
    db.add(v)
    db.flush()
    done(db, user, "acc_vat_create", "acc_vat_rate", v.id, {"label": v.label, "rate": str(body.rate), "country": body.country}, request)
    return {"id": v.id}


@router.delete("/vat-rates/{vat_id}")
def del_vat(vat_id: int, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    v = _get(db, AccVatRate, vat_id, "Taux")
    v.is_active = False
    done(db, user, "acc_vat_disable", "acc_vat_rate", v.id, {"label": v.label}, request)
    return {"ok": True}


@router.get("/settings")
def get_settings(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return {k: trade.setting(db, k) for k in trade.DEFAULT_SETTINGS}


@router.put("/settings")
def put_settings(body: dict, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    for k, v in body.items():
        if k not in trade.DEFAULT_SETTINGS or not isinstance(v, str):
            raise HTTPException(422, f"Réglage inconnu : {k}")
        trade.account_by_code(db, v)
        row = db.get(AccSetting, k)
        if row:
            row.value = v
        else:
            db.add(AccSetting(key=k, value=v))
    done(db, user, "acc_settings_update", "acc_setting", None, body, request)
    return get_settings(user, db)


# ── Tiers ─────────────────────────────────────────────────────────────────

@router.get("/tiers")
def list_tiers(kind: Optional[str] = None, q: Optional[str] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    query = db.query(AccTier)
    if kind:
        query = query.filter(AccTier.kind == kind)
    if q:
        query = query.filter(or_(AccTier.name.ilike(f"%{q}%"), AccTier.code.like(f"{q}%")))
    return {"items": [tier_json(t) for t in query.order_by(AccTier.code).limit(500)]}


class TierBody(Body):
    kind: str
    name: str = Field(min_length=2, max_length=160)
    collective_code: Optional[str] = Field(None, max_length=12)
    email: Optional[str] = Field(None, max_length=160)
    phone: Optional[str] = Field(None, max_length=40)
    address: Optional[str] = Field(None, max_length=255)
    tax_id: Optional[str] = Field(None, max_length=60)
    payment_terms_days: int = Field(30, ge=0, le=365)


@router.post("/tiers", status_code=201)
def create_tier(body: TierBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    data = body.model_dump(exclude={"kind", "name", "collective_code"})
    t = trade.create_tier(db, body.kind, body.name, body.collective_code, **data)
    done(db, user, "acc_tier_create", "acc_tier", t.id, {"code": t.code, "name": t.name}, request)
    return tier_json(t)


class TierPatch(Body):
    name: Optional[str] = Field(None, min_length=2, max_length=160)
    email: Optional[str] = None
    phone: Optional[str] = None
    address: Optional[str] = None
    tax_id: Optional[str] = None
    payment_terms_days: Optional[int] = Field(None, ge=0, le=365)
    is_active: Optional[bool] = None


@router.patch("/tiers/{tier_id}")
def patch_tier(tier_id: int, body: TierPatch, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    t = _get(db, AccTier, tier_id, "Tiers")
    for k, v in body.model_dump(exclude_none=True).items():
        setattr(t, k, v)
    done(db, user, "acc_tier_update", "acc_tier", t.id, body.model_dump(exclude_none=True), request)
    return tier_json(t)


# ── Écritures ─────────────────────────────────────────────────────────────

class LineIn(Body):
    account_id: int
    tier_id: Optional[int] = None
    label: Optional[str] = Field(None, max_length=255)
    debit: Amt = 0
    credit: Amt = 0
    due_date: Optional[date] = None
    cost_center_id: Optional[int] = None


class EntryIn(Body):
    journal_id: int
    entry_date: date
    label: str = Field(min_length=2, max_length=255)
    reference: Optional[str] = Field(None, max_length=80)
    lines: list[LineIn] = Field(min_length=2, max_length=200)


@router.get("/entries")
def list_entries(status: Optional[str] = None, journal_id: Optional[int] = None, fiscal_year_id: Optional[int] = None,
                 q: Optional[str] = None, page: int = Query(1, ge=1), size: int = Query(25, ge=1, le=100),
                 user: User = Depends(VIEW), db: Session = Depends(get_db)):
    query = db.query(AccEntry)
    if status:
        query = query.filter(AccEntry.status == status)
    if journal_id:
        query = query.filter(AccEntry.journal_id == journal_id)
    if fiscal_year_id:
        query = query.filter(AccEntry.fiscal_year_id == fiscal_year_id)
    if q:
        query = query.filter(or_(AccEntry.label.ilike(f"%{q}%"), AccEntry.number.ilike(f"%{q}%"), AccEntry.reference.ilike(f"%{q}%")))
    total = query.count()
    rows = query.order_by(AccEntry.entry_date.desc(), AccEntry.id.desc()).offset((page - 1) * size).limit(size).all()
    return {"items": [entry_json(db, e, False) for e in rows], "total": total, "page": page, "size": size}


@router.get("/entries/{entry_id}")
def get_entry(entry_id: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return entry_json(db, _get(db, AccEntry, entry_id, "Écriture"))


@router.post("/entries", status_code=201)
def create_entry(body: EntryIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    e = ledger.create_entry(db, user, journal_id=body.journal_id, entry_date=body.entry_date, label=body.label,
                            reference=body.reference, lines=[l.model_dump() for l in body.lines])
    done(db, user, "acc_entry_create", "acc_entry", e.id, {"label": e.label, "debit": sum(l.debit for l in e.lines)}, request)
    return entry_json(db, e)


@router.put("/entries/{entry_id}")
def update_entry(entry_id: int, body: EntryIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    e = _get(db, AccEntry, entry_id, "Écriture")
    ledger.update_draft(db, e, journal_id=body.journal_id, entry_date=body.entry_date, label=body.label,
                        lines=[l.model_dump() for l in body.lines], reference=body.reference)
    done(db, user, "acc_entry_update", "acc_entry", e.id, {"label": e.label}, request)
    return entry_json(db, e)


@router.delete("/entries/{entry_id}")
def delete_entry(entry_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    e = _get(db, AccEntry, entry_id, "Écriture")
    ledger.delete_draft(db, e)
    done(db, user, "acc_entry_delete", "acc_entry", entry_id, {"label": e.label}, request)
    return {"ok": True}


@router.post("/entries/{entry_id}/validate")
def validate_entry(entry_id: int, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    e = _get(db, AccEntry, entry_id, "Écriture")
    ledger.validate_entry(db, e, user)
    done(db, user, "acc_entry_validate", "acc_entry", e.id,
         {"number": e.number, "created_by": e.created_by, "super_admin_exemption": e.created_by == user.id}, request)
    return entry_json(db, e)


class ReverseBody(Body):
    entry_date: Optional[date] = None
    reason: str = Field("", max_length=200)


@router.post("/entries/{entry_id}/reverse")
def reverse_entry(entry_id: int, body: ReverseBody, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    e = _get(db, AccEntry, entry_id, "Écriture")
    rev = ledger.reverse_entry(db, e, user, body.entry_date, body.reason)
    done(db, user, "acc_entry_reverse", "acc_entry", e.id, {"number": e.number, "reversal": rev.number, "reason": body.reason}, request)
    return entry_json(db, rev)


# ── Écritures récurrentes ─────────────────────────────────────────────────

class RecurringIn(Body):
    label: str = Field(min_length=2, max_length=160)
    journal_id: int
    day_of_month: int = Field(1, ge=1, le=28)
    next_date: date
    end_date: Optional[date] = None
    lines: list[LineIn] = Field(min_length=2)


@router.get("/recurring")
def list_recurring(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return {"items": [{"id": r.id, "label": r.label, "journal": db.get(AccJournal, r.journal_id).code, "next_date": r.next_date.isoformat(),
                       "end_date": r.end_date.isoformat() if r.end_date else None, "is_active": r.is_active,
                       "amount": sum(l.get("debit", 0) for l in r.template)} for r in db.query(AccRecurring).order_by(AccRecurring.next_date)]}


@router.post("/recurring", status_code=201)
def create_recurring(body: RecurringIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    template = [{k: v for k, v in l.model_dump().items() if k in ("account_id", "tier_id", "label", "debit", "credit", "cost_center_id")}
                for l in body.lines]
    ledger._check_lines(db, template)  # équilibre vérifié dès la création du modèle
    r = AccRecurring(label=body.label, journal_id=body.journal_id, template=template, day_of_month=body.day_of_month,
                     next_date=body.next_date, end_date=body.end_date, created_by=user.id)
    db.add(r)
    db.flush()
    done(db, user, "acc_recurring_create", "acc_recurring", r.id, {"label": r.label}, request)
    return {"id": r.id}


@router.post("/recurring/run")
def run_recurring(request: Request, upto: Optional[date] = None, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    made = ops.run_recurring(db, user, upto or date.today())
    done(db, user, "acc_recurring_run", "acc_recurring", None, {"entries": [e.id for e in made]}, request)
    return {"created": len(made), "entry_ids": [e.id for e in made]}


@router.delete("/recurring/{rid}")
def stop_recurring(rid: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    r = _get(db, AccRecurring, rid, "Modèle")
    r.is_active = False
    done(db, user, "acc_recurring_stop", "acc_recurring", r.id, {"label": r.label}, request)
    return {"ok": True}


# ── Journaux, grand livre, balances, lettrage ─────────────────────────────

@router.get("/ledger")
def get_ledger(account_id: Optional[int] = None, tier_id: Optional[int] = None, fiscal_year_id: Optional[int] = None,
               start: Optional[date] = None, end: Optional[date] = None, format: Optional[str] = None,
               user: User = Depends(VIEW), db: Session = Depends(get_db)):
    if not account_id and not tier_id:
        raise HTTPException(422, "Choisis un compte ou un tiers")
    data = reports.general_ledger(db, account_id, tier_id, fiscal_year_id, start, end)
    if format == "csv":
        return csv_response(reports.to_csv(["Date", "Pièce", "Journal", "Compte", "Tiers", "Libellé", "Débit", "Crédit", "Solde", "Lettrage"],
                            [[r["date"], r["number"], r["journal"], r["account"], r["tier"] or "", r["label"], r["debit"], r["credit"],
                              r["balance"], r["lettering"] or ""] for r in data["rows"]]), "grand-livre.csv")
    return data


@router.get("/journals/{journal_id}/listing")
def journal_listing(journal_id: int, fiscal_year_id: Optional[int] = None, start: Optional[date] = None, end: Optional[date] = None,
                    user: User = Depends(VIEW), db: Session = Depends(get_db)):
    _get(db, AccJournal, journal_id, "Journal")
    return reports.journal_listing(db, journal_id, fiscal_year_id, start, end)


@router.get("/balance")
def balance(fiscal_year_id: Optional[int] = None, start: Optional[date] = None, end: Optional[date] = None,
            auxiliary: bool = False, kind: Optional[str] = None, format: Optional[str] = None,
            user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = ledger.fiscal_year_of(db, fiscal_year_id)
    data = reports.trial_balance(db, fy.id, start, end, auxiliary, kind)
    if format == "csv":
        return csv_response(reports.to_csv(["Compte", "Libellé", "À-nouveaux débit", "À-nouveaux crédit", "Mouvements débit",
                                            "Mouvements crédit", "Solde débiteur", "Solde créditeur"],
                            [[r["code"], r["label"], r["open_debit"], r["open_credit"], r["debit"], r["credit"], r["balance_debit"],
                              r["balance_credit"]] for r in data["rows"]] +
                            [["TOTAL", "", *[data["totals"][k] for k in ("open_debit", "open_credit", "debit", "credit", "balance_debit", "balance_credit")]]]),
                            "balance-auxiliaire.csv" if auxiliary else "balance-generale.csv")
    return {**data, "fiscal_year_id": fy.id}


@router.get("/lettering/lines")
def lettering_lines(account_id: Optional[int] = None, tier_id: int = Query(...), lettered: bool = False,
                    user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = (db.query(AccEntryLine).join(AccEntry).filter(AccEntryLine.tier_id == tier_id, AccEntry.status == "VALIDATED"))
    if account_id:
        q = q.filter(AccEntryLine.account_id == account_id)
    q = q.filter(AccEntryLine.lettering_code.isnot(None) if lettered else AccEntryLine.lettering_code.is_(None))
    return {"items": [{"id": l.id, "date": l.entry.entry_date.isoformat(), "number": l.entry.number, "label": l.label or l.entry.label,
                       "reference": l.entry.reference, "account": l.account.code, "account_id": l.account_id, "debit": l.debit,
                       "credit": l.credit, "lettering": l.lettering_code, "due_date": l.due_date.isoformat() if l.due_date else None}
                      for l in q.order_by(AccEntry.entry_date, AccEntryLine.id).limit(500)]}


class LetterBody(Body):
    line_ids: list[int] = Field(min_length=2)


@router.post("/lettering")
def letter(body: LetterBody, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    code = ledger.letter_lines(db, body.line_ids)
    done(db, user, "acc_letter", "acc_entry_line", None, {"code": code, "lines": body.line_ids}, request)
    return {"code": code}


@router.delete("/lettering/{code}")
def unletter(code: str, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    n = ledger.unletter(db, code)
    done(db, user, "acc_unletter", "acc_entry_line", None, {"code": code, "lines": n}, request)
    return {"lines": n}


class AutoLetterBody(Body):
    account_id: Optional[int] = None
    tier_id: Optional[int] = None


@router.post("/lettering/auto")
def auto_letter(body: AutoLetterBody, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    res = ledger.auto_letter(db, body.account_id, body.tier_id)
    done(db, user, "acc_letter_auto", "acc_entry_line", None, res, request)
    return res


@router.get("/aged-balance")
def aged(side: str = Query("receivable", pattern="^(receivable|payable)$"), as_of: Optional[date] = None,
         user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return reports.aged_balance(db, side, as_of)


# ── Clôture ───────────────────────────────────────────────────────────────

@router.get("/closing/{fy_id}/checks")
def closing_checks(fy_id: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = _get(db, AccFiscalYear, fy_id, "Exercice")
    inc = reports.income_statement(db, fy.id)
    return {"fiscal_year": {"id": fy.id, "label": fy.label, "status": fy.status}, "issues": ledger.closing_checks(db, fy),
            "provisional_result": inc["result"]}


@router.post("/closing/{fy_id}/close")
def close_year(fy_id: int, request: Request, user: User = Depends(CLOSE), db: Session = Depends(get_db)):
    fy = _get(db, AccFiscalYear, fy_id, "Exercice")
    res = ledger.close_fiscal_year(db, fy, user)
    done(db, user, "acc_fiscal_year_close", "acc_fiscal_year", fy.id, res, request)
    return res


# ── Centres de coûts (analytique) ─────────────────────────────────────────

@router.get("/cost-centers")
def cost_centers(fiscal_year_id: Optional[int] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = ledger.fiscal_year_of(db, fiscal_year_id)
    return {"items": reports.cost_center_report(db, fy.id), "fiscal_year_id": fy.id}


class CostCenterBody(Body):
    code: str = Field(pattern=r"^[A-Z0-9-]{2,20}$")
    label: str = Field(min_length=2, max_length=120)


@router.post("/cost-centers", status_code=201)
def add_cost_center(body: CostCenterBody, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    if db.query(AccCostCenter).filter(AccCostCenter.code == body.code).first():
        raise HTTPException(409, "Ce code existe déjà")
    c = AccCostCenter(**body.model_dump())
    db.add(c)
    db.flush()
    done(db, user, "acc_cost_center_create", "acc_cost_center", c.id, body.model_dump(), request)
    return {"id": c.id}


# ── Pièces justificatives ─────────────────────────────────────────────────

class AttachBody(Body):
    media_id: int
    entry_id: Optional[int] = None
    invoice_id: Optional[int] = None
    note: Optional[str] = Field(None, max_length=255)


@router.get("/attachments")
def attachments(entry_id: Optional[int] = None, invoice_id: Optional[int] = None, page: int = 1,
                user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = db.query(AccAttachment)
    if entry_id:
        q = q.filter(AccAttachment.entry_id == entry_id)
    if invoice_id:
        q = q.filter(AccAttachment.invoice_id == invoice_id)
    names = _names(db, {a.created_by for a in q.limit(200)})
    return {"items": [{"id": a.id, "media_id": a.media_id, "filename": a.filename, "note": a.note, "entry_id": a.entry_id,
                       "invoice_id": a.invoice_id, "created_by": names.get(a.created_by), "created_at": a.created_at.isoformat()}
                      for a in q.order_by(AccAttachment.id.desc()).limit(200)]}


@router.post("/attachments", status_code=201)
def attach(body: AttachBody, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    from app.models import MediaAsset
    if bool(body.entry_id) == bool(body.invoice_id):
        raise HTTPException(422, "Rattache la pièce à une écriture OU à une facture")
    asset = db.get(MediaAsset, body.media_id)
    if asset is None or asset.uploader_id != user.id:
        raise HTTPException(404, "Fichier introuvable : dépose-le d'abord depuis cette page")
    if body.entry_id:
        _get(db, AccEntry, body.entry_id, "Écriture")
    else:
        from app.models.accounting import AccInvoice
        _get(db, AccInvoice, body.invoice_id, "Facture")
    a = AccAttachment(media_id=asset.id, entry_id=body.entry_id, invoice_id=body.invoice_id, filename=asset.original_filename,
                      note=body.note, created_by=user.id)
    db.add(a)
    db.flush()
    done(db, user, "acc_attachment_add", "acc_attachment", a.id, {"media_id": asset.id, "entry_id": body.entry_id, "invoice_id": body.invoice_id}, request)
    return {"id": a.id}


@router.delete("/attachments/{att_id}")
def detach(att_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    a = _get(db, AccAttachment, att_id, "Pièce")
    db.delete(a)
    done(db, user, "acc_attachment_remove", "acc_attachment", att_id, {"media_id": a.media_id}, request)
    return {"ok": True}


# ── Audit et contrôle interne ─────────────────────────────────────────────

@router.get("/audit")
def accounting_audit(action: Optional[str] = None, page: int = Query(1, ge=1), size: int = Query(30, ge=1, le=100),
                     user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = db.query(AuditLog).filter(AuditLog.action.like("acc\\_%", escape="\\"))
    if action:
        q = q.filter(AuditLog.action == action)
    total = q.count()
    rows = q.order_by(AuditLog.id.desc()).offset((page - 1) * size).limit(size).all()
    names = _names(db, {r.user_id for r in rows})
    return {"items": [{"id": r.id, "action": r.action, "entity_type": r.entity_type, "entity_id": r.entity_id, "changes": r.changes,
                       "actor": names.get(r.user_id), "at": r.created_at.isoformat(), "ip": r.ip_address} for r in rows],
            "total": total, "page": page, "size": size}


@router.get("/controls")
def internal_controls(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    """Contrôles internes automatiques sur les données réelles."""
    out = []
    unbalanced = (db.query(AccEntry.id).join(AccEntryLine).group_by(AccEntry.id)
                  .having(func.sum(AccEntryLine.debit) != func.sum(AccEntryLine.credit)).count())
    out.append({"key": "balanced", "label": "Écritures déséquilibrées", "count": unbalanced, "ok": unbalanced == 0,
                "help": "Doit toujours être 0 : le moteur refuse toute écriture déséquilibrée."})
    selfv = db.query(AccEntry).filter(AccEntry.status == "VALIDATED", AccEntry.created_by == AccEntry.validated_by,
                                      AccEntry.source == "MANUAL").count()
    out.append({"key": "self_validated", "label": "Écritures manuelles validées par leur auteur", "count": selfv, "ok": selfv == 0,
                "help": "Autorisé seulement pour un super-administrateur ; à relire."})
    old = db.query(AccEntry).filter(AccEntry.status == "DRAFT", AccEntry.created_at < datetime.utcnow() - timedelta(days=15)).count()
    out.append({"key": "old_drafts", "label": "Brouillons de plus de 15 jours", "count": old, "ok": old == 0,
                "help": "À valider ou à supprimer."})
    nogap = []
    for fy in db.query(AccFiscalYear):
        for j in db.query(AccJournal):
            nums = sorted(int(n.rsplit("-", 1)[1]) for (n,) in db.query(AccEntry.number).filter(
                AccEntry.fiscal_year_id == fy.id, AccEntry.journal_id == j.id, AccEntry.number.isnot(None)))
            if nums and nums != list(range(1, len(nums) + 1)):
                nogap.append(f"{j.code} {fy.label}")
    out.append({"key": "sequence", "label": "Journaux dont la numérotation a un trou", "count": len(nogap), "ok": not nogap,
                "help": ", ".join(nogap) or "Numérotation continue."})
    return {"items": out}
