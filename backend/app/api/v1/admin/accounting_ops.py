"""Comptabilité — ventes, achats, règlements, trésorerie, immobilisations,
rapprochement bancaire, états financiers, TVA, tableau de bord."""
from datetime import date
from decimal import Decimal
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import Field
from sqlalchemy.orm import Session

from app.api.v1.admin.accounting import Body, _get, _names, entry_json
from app.core.database import get_db
from app.models import User
from app.models.accounting import (
    AccAsset, AccBankLine, AccBankStatement, AccEntry, AccInvoice, AccPayment, AccTier, AccTreasuryAccount,
)
from app.services.accounting import ledger, ops, reports, trade
from app.services.accounting.deps import Amt, PosAmt, csv_response, done, gate

router = APIRouter(prefix="/admin/accounting", tags=["Comptabilité"])
VIEW, ENTRY, VALIDATE, CLOSE, SETTINGS = (gate(f"accounting.{p}") for p in ("view", "entry", "validate", "close", "settings"))

KIND_LABELS = {"QUOTE": "Devis", "INVOICE": "Facture", "CREDIT_NOTE": "Avoir", "PURCHASE": "Facture fournisseur",
               "PURCHASE_CREDIT": "Avoir fournisseur"}


# ── Ventes et achats ──────────────────────────────────────────────────────

def invoice_json(db: Session, i: AccInvoice, lines: bool = True) -> dict:
    out = {"id": i.id, "kind": i.kind, "kind_label": KIND_LABELS[i.kind], "number": i.number, "reference": i.reference,
           "status": i.status, "date": i.invoice_date.isoformat(), "due_date": i.due_date.isoformat() if i.due_date else None,
           "tier_id": i.tier_id, "tier": i.tier.name, "total_ht": i.total_ht, "total_vat": i.total_vat, "total_ttc": i.total_ttc,
           "paid": i.paid_amount, "remaining": i.total_ttc - i.paid_amount if i.status in ("VALIDATED", "PAID") else None,
           "entry_id": i.entry_id, "origin_id": i.origin_id, "notes": i.notes,
           "created_by": _names(db, {i.created_by}).get(i.created_by), "created_by_id": i.created_by,
           "overdue": bool(i.status == "VALIDATED" and i.due_date and i.due_date < date.today())}
    if lines:
        out["lines"] = [{"id": l.id, "label": l.label, "quantity": str(l.quantity), "unit_price": l.unit_price,
                         "account_id": l.account_id, "account": l.account.code, "vat_rate": float(l.vat_rate),
                         "cost_center_id": l.cost_center_id, "total_ht": l.total_ht} for l in i.lines]
    return out


class InvLine(Body):
    label: str = Field(min_length=1, max_length=255)
    quantity: Decimal = Field(Decimal(1), gt=0, max_digits=14, decimal_places=3)
    unit_price: Amt
    account_id: int
    vat_rate: Decimal = Field(Decimal(0), ge=0, le=50, max_digits=6, decimal_places=3)
    cost_center_id: Optional[int] = None


class InvoiceIn(Body):
    kind: str = Field(pattern="^(QUOTE|INVOICE|CREDIT_NOTE|PURCHASE|PURCHASE_CREDIT)$")
    tier_id: int
    invoice_date: date
    due_date: Optional[date] = None
    reference: Optional[str] = Field(None, max_length=80)
    notes: Optional[str] = Field(None, max_length=2000)
    origin_id: Optional[int] = None
    lines: list[InvLine] = Field(min_length=1, max_length=200)


def _lines(body) -> list[dict]:
    return [l.model_dump() for l in body.lines]


@router.get("/invoices")
def list_invoices(kinds: str = Query("INVOICE,CREDIT_NOTE"), status: Optional[str] = None, tier_id: Optional[int] = None,
                  page: int = Query(1, ge=1), size: int = Query(25, ge=1, le=100),
                  user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = db.query(AccInvoice).filter(AccInvoice.kind.in_(kinds.split(",")))
    if status:
        q = q.filter(AccInvoice.status == status)
    if tier_id:
        q = q.filter(AccInvoice.tier_id == tier_id)
    total = q.count()
    rows = q.order_by(AccInvoice.invoice_date.desc(), AccInvoice.id.desc()).offset((page - 1) * size).limit(size).all()
    return {"items": [invoice_json(db, i, False) for i in rows], "total": total, "page": page, "size": size}


@router.get("/invoices/{inv_id}")
def get_invoice(inv_id: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    i = _get(db, AccInvoice, inv_id, "Document")
    out = invoice_json(db, i)
    out["entry"] = entry_json(db, db.get(AccEntry, i.entry_id)) if i.entry_id else None
    return out


@router.post("/invoices", status_code=201)
def create_invoice(body: InvoiceIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    i = trade.create_invoice(db, user, kind=body.kind, tier_id=body.tier_id, invoice_date=body.invoice_date, lines=_lines(body),
                             due_date=body.due_date, reference=body.reference, notes=body.notes, origin_id=body.origin_id)
    done(db, user, "acc_invoice_create", "acc_invoice", i.id, {"kind": i.kind, "ttc": i.total_ttc}, request)
    return invoice_json(db, i)


@router.put("/invoices/{inv_id}")
def update_invoice(inv_id: int, body: InvoiceIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    i = _get(db, AccInvoice, inv_id, "Document")
    trade.update_invoice(db, i, lines=_lines(body), tier_id=body.tier_id, invoice_date=body.invoice_date, due_date=body.due_date,
                         reference=body.reference, notes=body.notes)
    done(db, user, "acc_invoice_update", "acc_invoice", i.id, {"ttc": i.total_ttc}, request)
    return invoice_json(db, i)


@router.delete("/invoices/{inv_id}")
def delete_invoice(inv_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    i = _get(db, AccInvoice, inv_id, "Document")
    if i.status != "DRAFT" and not (i.kind == "QUOTE" and i.status in ("SENT", "REFUSED")):
        raise HTTPException(409, "Seul un brouillon se supprime ; une facture validée s'annule ou se corrige par un avoir")
    db.delete(i)
    done(db, user, "acc_invoice_delete", "acc_invoice", inv_id, {"kind": i.kind}, request)
    return {"ok": True}


@router.post("/invoices/{inv_id}/validate")
def validate_invoice(inv_id: int, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    i = _get(db, AccInvoice, inv_id, "Document")
    trade.validate_invoice(db, i, user)
    done(db, user, "acc_invoice_validate", "acc_invoice", i.id, {"number": i.number, "entry_id": i.entry_id, "ttc": i.total_ttc}, request)
    return invoice_json(db, i)


class ReasonBody(Body):
    reason: str = Field("", max_length=200)


@router.post("/invoices/{inv_id}/cancel")
def cancel_invoice(inv_id: int, body: ReasonBody, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    i = _get(db, AccInvoice, inv_id, "Document")
    trade.cancel_invoice(db, i, user, body.reason)
    done(db, user, "acc_invoice_cancel", "acc_invoice", i.id, {"number": i.number, "reason": body.reason}, request)
    return invoice_json(db, i)


@router.post("/invoices/{inv_id}/send")
def send_quote(inv_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    q = _get(db, AccInvoice, inv_id, "Devis")
    trade.send_quote(db, q)
    done(db, user, "acc_quote_send", "acc_invoice", q.id, {"number": q.number}, request)
    return invoice_json(db, q)


@router.post("/invoices/{inv_id}/refuse")
def refuse_quote(inv_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    q = _get(db, AccInvoice, inv_id, "Devis")
    if q.kind != "QUOTE" or q.status not in ("DRAFT", "SENT"):
        raise HTTPException(409, "Devis non refusable")
    q.status = "REFUSED"
    done(db, user, "acc_quote_refuse", "acc_invoice", q.id, None, request)
    return invoice_json(db, q)


@router.post("/invoices/{inv_id}/convert")
def convert_quote(inv_id: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    q = _get(db, AccInvoice, inv_id, "Devis")
    inv = trade.convert_quote(db, q, user)
    done(db, user, "acc_quote_convert", "acc_invoice", q.id, {"invoice_id": inv.id}, request)
    return invoice_json(db, inv)


class ApplyAdvance(Body):
    payment_id: int


@router.post("/invoices/{inv_id}/apply-advance")
def apply_advance(inv_id: int, body: ApplyAdvance, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    inv = _get(db, AccInvoice, inv_id, "Facture")
    adv = _get(db, AccPayment, body.payment_id, "Acompte")
    e = trade.apply_advance(db, adv, inv, user)
    done(db, user, "acc_advance_apply", "acc_invoice", inv.id, {"payment_id": adv.id, "entry": e.number}, request)
    return invoice_json(db, inv)


@router.get("/receivables-payables")
def receivables_payables(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    """Créances et dettes ouvertes (factures validées non soldées)."""
    def rows(kinds):
        q = db.query(AccInvoice).filter(AccInvoice.kind.in_(kinds), AccInvoice.status == "VALIDATED").order_by(AccInvoice.due_date)
        return [invoice_json(db, i, False) for i in q.all() if i.total_ttc > i.paid_amount]
    return {"receivables": rows(["INVOICE"]), "payables": rows(["PURCHASE"]),
            "customer_credits": rows(["CREDIT_NOTE"]), "supplier_credits": rows(["PURCHASE_CREDIT"])}


# ── Trésorerie ────────────────────────────────────────────────────────────

@router.get("/treasury")
def treasury(user: User = Depends(VIEW), db: Session = Depends(get_db)):
    items = [{"id": t.id, "kind": t.kind, "label": t.label, "account": t.account.code, "bank_name": t.bank_name, "iban": t.iban,
              "balance": trade.treasury_balance(db, t)} for t in db.query(AccTreasuryAccount).filter(AccTreasuryAccount.is_active.is_(True))]
    return {"items": items, "total": sum(i["balance"] for i in items)}


class TreasuryIn(Body):
    kind: str = Field(pattern="^(BANK|CASH)$")
    label: str = Field(min_length=2, max_length=120)
    account_code: Optional[str] = Field(None, max_length=12)
    bank_name: Optional[str] = Field(None, max_length=120)
    iban: Optional[str] = Field(None, max_length=40)


@router.post("/treasury", status_code=201)
def add_treasury(body: TreasuryIn, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    t = trade.create_treasury_account(db, body.kind, body.label, body.account_code, body.bank_name, body.iban)
    done(db, user, "acc_treasury_create", "acc_treasury", t.id, {"label": t.label, "account": t.account.code}, request)
    return {"id": t.id, "account": t.account.code}


def payment_json(db: Session, p: AccPayment) -> dict:
    tier = db.get(AccTier, p.tier_id) if p.tier_id else None
    t = db.get(AccTreasuryAccount, p.treasury_account_id)
    to = db.get(AccTreasuryAccount, p.to_treasury_account_id) if p.to_treasury_account_id else None
    return {"id": p.id, "kind": p.kind, "status": p.status, "date": p.payment_date.isoformat(), "amount": p.amount,
            "tier": tier.name if tier else None, "tier_id": p.tier_id, "invoice_id": p.invoice_id, "treasury": t.label,
            "treasury_account_id": t.id, "to_treasury": to.label if to else None, "method": p.method, "reference": p.reference,
            "label": p.label, "entry_id": p.entry_id, "created_by": _names(db, {p.created_by}).get(p.created_by), "created_by_id": p.created_by}


class PaymentIn(Body):
    kind: str = Field(pattern="^(RECEIPT|DISBURSEMENT|TRANSFER|ADVANCE_IN|ADVANCE_OUT)$")
    payment_date: date
    amount: PosAmt
    treasury_account_id: int
    to_treasury_account_id: Optional[int] = None
    tier_id: Optional[int] = None
    invoice_id: Optional[int] = None
    method: Optional[str] = Field(None, max_length=20)
    reference: Optional[str] = Field(None, max_length=80)
    label: Optional[str] = Field(None, max_length=255)


@router.get("/payments")
def list_payments(kinds: Optional[str] = None, status: Optional[str] = None, page: int = Query(1, ge=1), size: int = Query(25, ge=1, le=100),
                  user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = db.query(AccPayment)
    if kinds:
        q = q.filter(AccPayment.kind.in_(kinds.split(",")))
    if status:
        q = q.filter(AccPayment.status == status)
    total = q.count()
    rows = q.order_by(AccPayment.payment_date.desc(), AccPayment.id.desc()).offset((page - 1) * size).limit(size).all()
    return {"items": [payment_json(db, p) for p in rows], "total": total, "page": page, "size": size}


@router.post("/payments", status_code=201)
def create_payment(body: PaymentIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    p = trade.create_payment(db, user, **body.model_dump())
    done(db, user, "acc_payment_create", "acc_payment", p.id, {"kind": p.kind, "amount": p.amount}, request)
    return payment_json(db, p)


@router.delete("/payments/{pid}")
def delete_payment(pid: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    p = _get(db, AccPayment, pid, "Opération")
    if p.status != "DRAFT":
        raise HTTPException(409, "Une opération validée ne se supprime pas : extourne son écriture depuis le document")
    db.delete(p)
    done(db, user, "acc_payment_delete", "acc_payment", pid, {"amount": p.amount}, request)
    return {"ok": True}


@router.post("/payments/{pid}/validate")
def validate_payment(pid: int, request: Request, user: User = Depends(VALIDATE), db: Session = Depends(get_db)):
    p = _get(db, AccPayment, pid, "Opération")
    trade.validate_payment(db, p, user)
    done(db, user, "acc_payment_validate", "acc_payment", p.id, {"entry_id": p.entry_id, "amount": p.amount, "invoice_id": p.invoice_id}, request)
    return payment_json(db, p)


# ── Immobilisations ───────────────────────────────────────────────────────

def asset_json(a: AccAsset, as_of: date, schedule: bool = False) -> dict:
    nbv = ops.net_book_value(a, as_of)
    out = {"id": a.id, "code": a.code, "label": a.label, "acquisition_date": a.acquisition_date.isoformat(),
           "service_date": a.service_date.isoformat(), "cost": a.cost, "residual_value": a.residual_value,
           "life_months": a.life_months, "asset_account": a.asset_account_id, "status": a.status, **nbv,
           "posted": sum(d.amount for d in a.schedule if d.entry_id)}
    if schedule:
        out["schedule"] = [{"period": d.period_start.isoformat(), "amount": d.amount, "entry_id": d.entry_id} for d in a.schedule]
    return out


class AssetIn(Body):
    code: str = Field(min_length=2, max_length=30)
    label: str = Field(min_length=2, max_length=160)
    acquisition_date: date
    service_date: date
    cost: PosAmt
    residual_value: Amt = 0
    life_months: int = Field(ge=1, le=600)
    asset_account_id: int
    depreciation_account_id: Optional[int] = None
    expense_account_id: Optional[int] = None


@router.get("/assets")
def list_assets(as_of: Optional[date] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    day = as_of or date.today()
    items = [asset_json(a, day) for a in db.query(AccAsset).order_by(AccAsset.code)]
    return {"items": items, "as_of": day.isoformat(), "total_cost": sum(i["cost"] for i in items), "total_net": sum(i["net"] for i in items)}


@router.get("/assets/{asset_id}")
def get_asset(asset_id: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    return asset_json(_get(db, AccAsset, asset_id, "Immobilisation"), date.today(), True)


@router.post("/assets", status_code=201)
def create_asset(body: AssetIn, request: Request, user: User = Depends(SETTINGS), db: Session = Depends(get_db)):
    a = ops.create_asset(db, user, **body.model_dump())
    done(db, user, "acc_asset_create", "acc_asset", a.id, {"code": a.code, "cost": a.cost, "months": a.life_months}, request)
    return asset_json(a, date.today(), True)


class DepreciationRun(Body):
    through: date


@router.post("/assets/depreciation/run")
def run_depreciation(body: DepreciationRun, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    e = ops.run_depreciation(db, user, body.through)
    done(db, user, "acc_depreciation_run", "acc_entry", e.id if e else None, {"through": str(body.through), "entry": e.id if e else None}, request)
    return {"entry": entry_json(db, e) if e else None, "message": None if e else "Aucune dotation à comptabiliser."}


# ── Rapprochement bancaire ────────────────────────────────────────────────

class StatementIn(Body):
    treasury_account_id: int
    label: str = Field(min_length=2, max_length=160)
    content: str = Field(min_length=10, max_length=2_000_000)


def _statement_json(db: Session, st: AccBankStatement, lines: bool = False) -> dict:
    ls = db.query(AccBankLine).filter(AccBankLine.statement_id == st.id).order_by(AccBankLine.line_date, AccBankLine.id).all()
    out = {"id": st.id, "label": st.label, "treasury_account_id": st.treasury_account_id, "imported_at": st.imported_at.isoformat(),
           "lines": len(ls), "matched": sum(1 for l in ls if l.matched_line_id), "total": sum(l.amount for l in ls)}
    if lines:
        out["items"] = [{"id": l.id, "date": l.line_date.isoformat(), "label": l.label, "amount": l.amount, "reference": l.reference,
                         "matched_line_id": l.matched_line_id} for l in ls]
    return out


@router.get("/bank/statements")
def statements(treasury_account_id: Optional[int] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    q = db.query(AccBankStatement)
    if treasury_account_id:
        q = q.filter(AccBankStatement.treasury_account_id == treasury_account_id)
    return {"items": [_statement_json(db, s) for s in q.order_by(AccBankStatement.id.desc()).limit(100)]}


@router.post("/bank/statements/import", status_code=201)
def import_statement(body: StatementIn, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    t = _get(db, AccTreasuryAccount, body.treasury_account_id, "Compte de trésorerie")
    st = ops.import_statement(db, user, t, body.label, body.content)
    done(db, user, "acc_bank_import", "acc_bank_statement", st.id, {"label": st.label}, request)
    return _statement_json(db, st)


@router.get("/bank/statements/{sid}")
def statement(sid: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    st = _get(db, AccBankStatement, sid, "Relevé")
    t = db.get(AccTreasuryAccount, st.treasury_account_id)
    out = _statement_json(db, st, True)
    taken = {x for (x,) in db.query(AccBankLine.matched_line_id).filter(AccBankLine.matched_line_id.isnot(None))}
    from app.models.accounting import AccEntryLine
    unmatched = (db.query(AccEntryLine).join(AccEntry).filter(AccEntryLine.account_id == t.account_id, AccEntry.status == "VALIDATED")
                 .order_by(AccEntry.entry_date).all())
    out["ledger_balance"] = trade.treasury_balance(db, t)
    out["ledger_unmatched"] = [{"id": l.id, "date": l.entry.entry_date.isoformat(), "label": l.label or l.entry.label, "amount": l.debit - l.credit,
                                "number": l.entry.number} for l in unmatched if l.id not in taken]
    return out


@router.get("/bank/lines/{lid}/candidates")
def bank_candidates(lid: int, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    bl = _get(db, AccBankLine, lid, "Ligne de relevé")
    t = db.get(AccTreasuryAccount, db.get(AccBankStatement, bl.statement_id).treasury_account_id)
    return {"items": [{"id": l.id, "date": l.entry.entry_date.isoformat(), "label": l.label or l.entry.label, "number": l.entry.number,
                       "amount": l.debit - l.credit} for l in ops.candidates(db, bl, t)]}


class MatchBody(Body):
    entry_line_id: int


@router.post("/bank/lines/{lid}/match")
def bank_match(lid: int, body: MatchBody, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    bl = _get(db, AccBankLine, lid, "Ligne de relevé")
    ops.match(db, bl, body.entry_line_id, user)
    done(db, user, "acc_bank_match", "acc_bank_line", bl.id, {"entry_line_id": body.entry_line_id, "amount": bl.amount}, request)
    return {"ok": True}


@router.delete("/bank/lines/{lid}/match")
def bank_unmatch(lid: int, request: Request, user: User = Depends(ENTRY), db: Session = Depends(get_db)):
    bl = _get(db, AccBankLine, lid, "Ligne de relevé")
    bl.matched_line_id = bl.matched_by = bl.matched_at = None
    done(db, user, "acc_bank_unmatch", "acc_bank_line", bl.id, None, request)
    return {"ok": True}


# ── États financiers, TVA, tableau de bord ────────────────────────────────

@router.get("/reports/balance-sheet")
def balance_sheet(fiscal_year_id: Optional[int] = None, format: Optional[str] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = ledger.fiscal_year_of(db, fiscal_year_id)
    data = reports.balance_sheet(db, fy.id)
    if format == "csv":
        rows = [["ACTIF", "Brut", "Amort./dépréc.", "Net"]]
        for s in data["assets"]:
            rows.append([s["title"], "", "", s["net"]])
            rows += [[i["label"], i["gross"], i["depreciation"], i["net"]] for i in s["items"]]
        rows.append(["TOTAL ACTIF", "", "", data["total_assets"]])
        rows.append(["PASSIF", "", "", "Montant"])
        for s in data["liabilities"]:
            rows.append([s["title"], "", "", s["amount"]])
            rows += [[i["label"], "", "", i["amount"]] for i in s["items"]]
        rows.append(["TOTAL PASSIF", "", "", data["total_liabilities"]])
        return csv_response(reports.to_csv(["Rubrique", "Brut", "Amortissements", "Net / Montant"], rows[1:]), f"bilan-{fy.label}.csv")
    return {**data, "fiscal_year": {"id": fy.id, "label": fy.label, "status": fy.status}}


@router.get("/reports/income-statement")
def income_statement(fiscal_year_id: Optional[int] = None, format: Optional[str] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = ledger.fiscal_year_of(db, fiscal_year_id)
    data = reports.income_statement(db, fy.id)
    if format == "csv":
        return csv_response(reports.to_csv(["Rubrique", "Montant (produits +, charges −)"], [[l["label"], l["amount"]] for l in data["lines"]]),
                            f"compte-de-resultat-{fy.label}.csv")
    return {**data, "fiscal_year": {"id": fy.id, "label": fy.label, "status": fy.status}}


@router.get("/reports/vat")
def vat(start: date, end: date, format: Optional[str] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    if end < start:
        raise HTTPException(422, "La fin précède le début")
    data = reports.vat_return(db, start, end)
    if format == "csv":
        rows = [["TVA collectée (443)", r["code"], r["label"], r["amount"]] for r in data["collected"]]
        rows += [["TVA récupérable (445)", r["code"], r["label"], r["amount"]] for r in data["deductible"]]
        rows += [["TVA due", "", "", data["vat_due"]], ["Crédit de TVA", "", "", data["vat_credit"]]]
        return csv_response(reports.to_csv(["Rubrique", "Compte", "Libellé", "Montant"], rows), "declaration-tva.csv")
    return data


@router.get("/reports/dashboard")
def dashboard(fiscal_year_id: Optional[int] = None, user: User = Depends(VIEW), db: Session = Depends(get_db)):
    fy = ledger.fiscal_year_of(db, fiscal_year_id)
    return reports.dashboard(db, fy.id)
