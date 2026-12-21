"""Ventes, achats, règlements et trésorerie : chaque document VALIDÉ génère
son écriture en partie double et se lettre au règlement."""
from __future__ import annotations

from datetime import date, timedelta
from decimal import Decimal
from typing import Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models import User
from app.models.accounting import (
    AccAccount, AccEntry, AccEntryLine, AccInvoice, AccInvoiceLine, AccJournal, AccPayment, AccSetting,
    AccTier, AccTreasuryAccount, AccFiscalYear,
)
from app.services.accounting import ledger
from app.services.accounting.ledger import AccError, money

SALES_KINDS = {"INVOICE", "CREDIT_NOTE"}
PURCHASE_KINDS = {"PURCHASE", "PURCHASE_CREDIT"}
CREDIT_KINDS = {"CREDIT_NOTE", "PURCHASE_CREDIT"}

DEFAULT_SETTINGS = {"vat_collected_account": "4431", "vat_deductible_account": "4452",
                    "vat_deductible_assets_account": "4451", "advance_received_account": "4191",
                    "advance_paid_account": "4091", "transfer_account": "585"}


def setting(db: Session, key: str):
    row = db.get(AccSetting, key)
    return row.value if row is not None and row.value is not None else DEFAULT_SETTINGS.get(key)


def account_by_code(db: Session, code: str) -> AccAccount:
    acc = db.query(AccAccount).filter(AccAccount.code == code).first()
    if acc is None:
        raise AccError(f"Le compte {code} (paramétré) n'existe pas dans le plan comptable")
    return acc


def after_validate(db: Session, entry: AccEntry, user: User) -> None:
    """Point d'extension à la validation d'une écriture manuelle (rien à faire
    aujourd'hui : les documents génèrent des écritures déjà validées)."""


# ── Tiers ─────────────────────────────────────────────────────────────────

def create_tier(db: Session, kind: str, name: str, collective_code: Optional[str] = None, **extra) -> AccTier:
    from app.services.accounting.chart import TIER_KINDS
    if kind not in TIER_KINDS:
        raise AccError("Type de tiers inconnu")
    coll = account_by_code(db, collective_code or TIER_KINDS[kind])
    if not coll.is_collective:
        raise AccError(f"Le compte {coll.code} n'est pas un compte collectif de tiers")
    n = db.query(AccTier).filter(AccTier.collective_account_id == coll.id).count() + 1
    code = f"{coll.code}{n:05d}"
    while db.query(AccTier).filter(AccTier.code == code).first():
        n += 1
        code = f"{coll.code}{n:05d}"
    tier = AccTier(kind=kind, name=name, code=code, collective_account_id=coll.id, **extra)
    db.add(tier)
    db.flush()
    return tier


# ── Factures ──────────────────────────────────────────────────────────────

def compute_lines(db: Session, kind: str, raw_lines: list[dict]) -> list[dict]:
    if not raw_lines:
        raise AccError("Une facture comporte au moins une ligne")
    out = []
    for i, ln in enumerate(raw_lines, 1):
        acc = db.get(AccAccount, ln["account_id"])
        if acc is None or acc.is_header or not acc.is_active:
            raise AccError(f"Ligne {i} : compte introuvable ou non imputable")
        if kind in SALES_KINDS | {"QUOTE"} and acc.class_no != 7:
            raise AccError(f"Ligne {i} : une vente s'impute sur un compte de produits (classe 7)")
        if kind in PURCHASE_KINDS and acc.class_no not in (2, 3, 6):
            raise AccError(f"Ligne {i} : un achat s'impute sur un compte de charges, de stock ou d'immobilisation")
        qty = Decimal(str(ln.get("quantity", 1)))
        price = ln.get("unit_price", 0)
        if isinstance(price, float) or qty <= 0 or price < 0:
            raise AccError(f"Ligne {i} : quantité positive et prix entier (FCFA) requis")
        rate = Decimal(str(ln.get("vat_rate", 0)))
        if rate < 0 or rate > 50:
            raise AccError(f"Ligne {i} : taux de TVA invalide")
        out.append({"label": ln["label"], "quantity": qty, "unit_price": int(price), "account_id": acc.id,
                    "vat_rate": rate, "cost_center_id": ln.get("cost_center_id"), "total_ht": money(qty * price)})
    return out


def vat_groups(db: Session, lines) -> dict[tuple, int]:
    """TVA par (taux, immobilisation ou non) : arrondie par groupe, jamais par float."""
    base: dict[tuple, int] = {}
    for l in lines:
        acc = db.get(AccAccount, l["account_id"] if isinstance(l, dict) else l.account_id)
        ht = l["total_ht"] if isinstance(l, dict) else l.total_ht
        rate = l["vat_rate"] if isinstance(l, dict) else l.vat_rate
        key = (Decimal(rate), acc.class_no == 2)
        base[key] = base.get(key, 0) + ht
    return {k: money(Decimal(v) * k[0] / 100) for k, v in base.items() if k[0] > 0}


def _totals(db: Session, lines: list[dict]) -> tuple[int, int, int]:
    ht = sum(l["total_ht"] for l in lines)
    vat = sum(vat_groups(db, lines).values())
    return ht, vat, ht + vat


def create_invoice(db: Session, user: User, *, kind: str, tier_id: int, invoice_date: date, lines: list[dict],
                   due_date: Optional[date] = None, reference: Optional[str] = None, notes: Optional[str] = None,
                   origin_id: Optional[int] = None) -> AccInvoice:
    tier = db.get(AccTier, tier_id)
    if tier is None or not tier.is_active:
        raise AccError("Tiers introuvable")
    if kind in SALES_KINDS | {"QUOTE"} and tier.kind not in ("CLIENT", "PARTENAIRE"):
        raise AccError("Une vente s'adresse à un client")
    if kind in PURCHASE_KINDS and tier.kind not in ("FOURNISSEUR", "PARTENAIRE"):
        raise AccError("Un achat s'adresse à un fournisseur")
    clean = compute_lines(db, kind, lines)
    ht, vat, ttc = _totals(db, clean)
    inv = AccInvoice(kind=kind, tier_id=tier_id, invoice_date=invoice_date, reference=reference, notes=notes,
                     due_date=due_date or invoice_date + timedelta(days=tier.payment_terms_days or 0),
                     status="DRAFT", total_ht=ht, total_vat=vat, total_ttc=ttc, created_by=user.id, origin_id=origin_id)
    inv.lines = [AccInvoiceLine(**c) for c in clean]
    db.add(inv)
    db.flush()
    return inv


def update_invoice(db: Session, inv: AccInvoice, *, lines: list[dict], **fields) -> AccInvoice:
    if inv.status != "DRAFT":
        raise AccError("Seul un brouillon se modifie", 409)
    clean = compute_lines(db, inv.kind, lines)
    for k, v in fields.items():
        if v is not None:
            setattr(inv, k, v)
    inv.total_ht, inv.total_vat, inv.total_ttc = _totals(db, clean)
    inv.lines.clear()
    db.flush()
    inv.lines.extend(AccInvoiceLine(**c) for c in clean)
    db.flush()
    return inv


def validate_invoice(db: Session, inv: AccInvoice, user: User) -> AccInvoice:
    if inv.kind == "QUOTE":
        raise AccError("Un devis ne génère pas d'écriture : convertis-le en facture", 409)
    if inv.status != "DRAFT":
        raise AccError("Ce document est déjà validé", 409)
    ledger.check_segregation(user, inv.created_by)
    ledger.assert_open(db, inv.invoice_date)
    sale = inv.kind in SALES_KINDS
    credit = inv.kind in CREDIT_KINDS
    tier = inv.tier
    coll = tier.collective_account_id
    groups = vat_groups(db, inv.lines)
    # Sens « naturel » : facture de vente = tiers au débit ; achat = tiers au crédit. L'avoir inverse.
    flip = credit
    def side(is_debit: bool, amount: int) -> dict:
        d = is_debit != flip
        return {"debit": amount if d else 0, "credit": 0 if d else amount}
    lines = [{"account_id": coll, "tier_id": tier.id, "label": inv.reference or inv.kind, "due_date": inv.due_date,
              **side(sale, inv.total_ttc)}]
    for l in inv.lines:
        if l.total_ht:
            lines.append({"account_id": l.account_id, "label": l.label, "cost_center_id": l.cost_center_id,
                          **side(not sale, l.total_ht)})
    vat_by_acc: dict[str, int] = {}
    for (rate, is_asset), amount in groups.items():
        code = (setting(db, "vat_collected_account") if sale else
                setting(db, "vat_deductible_assets_account" if is_asset else "vat_deductible_account"))
        vat_by_acc[code] = vat_by_acc.get(code, 0) + amount
    for code, amount in vat_by_acc.items():
        if amount:
            lines.append({"account_id": account_by_code(db, code).id, "label": "TVA", **side(not sale, amount)})
    journal = db.query(AccJournal).filter(AccJournal.code == ("VT" if sale else "AC")).one()
    entry = ledger.create_entry(
        db, user, journal_id=journal.id, entry_date=inv.invoice_date,
        label=f"{ {'INVOICE': 'Facture', 'CREDIT_NOTE': 'Avoir', 'PURCHASE': 'Facture fournisseur', 'PURCHASE_CREDIT': 'Avoir fournisseur'}[inv.kind] } {tier.name}",
        reference=inv.reference, lines=lines, source="SALE" if sale else "PURCHASE", source_id=inv.id,
        created_by=inv.created_by)
    ledger._force_validate(db, entry, user)
    inv.entry_id, inv.number, inv.status, inv.validated_by = entry.id, entry.number, "VALIDATED", user.id
    db.flush()
    return inv


def cancel_invoice(db: Session, inv: AccInvoice, user: User, reason: str = "") -> AccInvoice:
    if inv.status == "DRAFT":
        raise AccError("Un brouillon se supprime, il ne s'annule pas", 409)
    if inv.status != "VALIDATED" or inv.paid_amount:
        raise AccError("Seule une facture validée et sans règlement s'annule (sinon, émets un avoir)", 409)
    entry = db.get(AccEntry, inv.entry_id)
    ledger._reverse(db, entry, user, None, reason or "annulation")
    inv.status = "CANCELED"
    db.flush()
    return inv


def convert_quote(db: Session, quote: AccInvoice, user: User) -> AccInvoice:
    if quote.kind != "QUOTE" or quote.status not in ("SENT", "ACCEPTED", "DRAFT"):
        raise AccError("Devis non convertible", 409)
    inv = create_invoice(db, user, kind="INVOICE", tier_id=quote.tier_id, invoice_date=date.today(), origin_id=quote.id,
                         notes=quote.notes, lines=[{"label": l.label, "quantity": l.quantity, "unit_price": l.unit_price,
                                                    "account_id": l.account_id, "vat_rate": l.vat_rate,
                                                    "cost_center_id": l.cost_center_id} for l in quote.lines])
    quote.status = "ACCEPTED"
    return inv


def send_quote(db: Session, quote: AccInvoice) -> AccInvoice:
    if quote.kind != "QUOTE" or quote.status != "DRAFT":
        raise AccError("Seul un devis en brouillon s'envoie", 409)
    fy = ledger.period_of(db, quote.invoice_date).fiscal_year
    quote.number = f"DEV-{fy.end_date.year}-{ledger.next_number(db, 'DEV', fy.id):06d}"
    quote.status = "SENT"
    return quote


# ── Trésorerie ────────────────────────────────────────────────────────────

def create_treasury_account(db: Session, kind: str, label: str, account_code: Optional[str] = None,
                            bank_name=None, iban=None) -> AccTreasuryAccount:
    if kind not in ("BANK", "CASH"):
        raise AccError("Type : banque ou caisse")
    root = "521" if kind == "BANK" else "571"
    if account_code:
        acc = account_by_code(db, account_code)
        if not acc.code.startswith("52" if kind == "BANK" else "57") or acc.is_header:
            raise AccError("Compte de trésorerie invalide (52x pour une banque, 57x pour une caisse)")
    else:
        n = db.query(AccAccount).filter(AccAccount.code.like(f"{root}%"), func.length(AccAccount.code) == 4).count() + 1
        acc = AccAccount(code=f"{root}{n}", label=label, class_no=5, is_header=False, is_collective=False, is_system=False)
        db.add(acc)
        db.flush()
    if db.query(AccTreasuryAccount).filter(AccTreasuryAccount.account_id == acc.id).first():
        raise AccError("Ce compte est déjà un compte de trésorerie", 409)
    journal = db.query(AccJournal).filter(AccJournal.code == ("BQ" if kind == "BANK" else "CA")).one()
    t = AccTreasuryAccount(kind=kind, label=label, account_id=acc.id, journal_id=journal.id, bank_name=bank_name, iban=iban)
    db.add(t)
    db.flush()
    return t


def treasury_balance(db: Session, t: AccTreasuryAccount, upto: Optional[date] = None) -> int:
    q = (db.query(func.sum(AccEntryLine.debit - AccEntryLine.credit)).join(AccEntry)
         .filter(AccEntryLine.account_id == t.account_id, AccEntry.status == "VALIDATED"))
    if upto:
        q = q.filter(AccEntry.entry_date <= upto)
    return int(q.scalar() or 0)


EXPECTED = {"INVOICE": "RECEIPT", "CREDIT_NOTE": "DISBURSEMENT", "PURCHASE": "DISBURSEMENT", "PURCHASE_CREDIT": "RECEIPT"}


def create_payment(db: Session, user: User, *, kind: str, payment_date: date, amount: int, treasury_account_id: int,
                   tier_id: Optional[int] = None, invoice_id: Optional[int] = None,
                   to_treasury_account_id: Optional[int] = None, method=None, reference=None, label=None) -> AccPayment:
    if kind not in ("RECEIPT", "DISBURSEMENT", "TRANSFER", "ADVANCE_IN", "ADVANCE_OUT"):
        raise AccError("Type d'opération inconnu")
    if isinstance(amount, float) or amount <= 0:
        raise AccError("Le montant est un entier strictement positif (FCFA)")
    src = db.get(AccTreasuryAccount, treasury_account_id)
    if src is None or not src.is_active:
        raise AccError("Compte de trésorerie introuvable")
    if kind == "TRANSFER":
        dst = db.get(AccTreasuryAccount, to_treasury_account_id) if to_treasury_account_id else None
        if dst is None or dst.id == src.id:
            raise AccError("Un virement interne va d'un compte de trésorerie vers un AUTRE")
    elif tier_id is None and not invoice_id:
        raise AccError("Indique le tiers de l'opération")
    inv = None
    if invoice_id:
        inv = db.get(AccInvoice, invoice_id)
        if inv is None or inv.status != "VALIDATED":
            raise AccError("Facture introuvable ou non validée")
        if EXPECTED.get(inv.kind) != kind:
            raise AccError("Le sens du règlement ne correspond pas au type de document")
        if amount > inv.total_ttc - inv.paid_amount:
            raise AccError(f"Le règlement dépasse le reste à payer ({inv.total_ttc - inv.paid_amount})")
        tier_id = inv.tier_id
    if tier_id and db.get(AccTier, tier_id) is None:
        raise AccError("Tiers introuvable")
    ledger.assert_open(db, payment_date)
    p = AccPayment(kind=kind, payment_date=payment_date, amount=amount, tier_id=tier_id, invoice_id=invoice_id,
                   treasury_account_id=src.id, to_treasury_account_id=to_treasury_account_id if kind == "TRANSFER" else None,
                   method=method, reference=reference, label=label, status="DRAFT", created_by=user.id)
    db.add(p)
    db.flush()
    return p


def validate_payment(db: Session, p: AccPayment, user: User) -> AccPayment:
    if p.status != "DRAFT":
        raise AccError("Cette opération est déjà validée", 409)
    ledger.check_segregation(user, p.created_by)
    src = db.get(AccTreasuryAccount, p.treasury_account_id)
    tier = db.get(AccTier, p.tier_id) if p.tier_id else None
    lab = p.label or {"RECEIPT": "Encaissement", "DISBURSEMENT": "Décaissement", "TRANSFER": "Virement interne",
                      "ADVANCE_IN": "Acompte reçu", "ADVANCE_OUT": "Acompte versé"}[p.kind]
    if tier:
        lab += f" {tier.name}"
    journal_id = src.journal_id
    A = p.amount
    if p.kind == "TRANSFER":
        dst = db.get(AccTreasuryAccount, p.to_treasury_account_id)
        via = account_by_code(db, setting(db, "transfer_account"))
        lines = [{"account_id": via.id, "debit": A, "credit": 0, "label": lab},
                 {"account_id": src.account_id, "debit": 0, "credit": A, "label": lab},
                 {"account_id": dst.account_id, "debit": A, "credit": 0, "label": lab},
                 {"account_id": via.id, "debit": 0, "credit": A, "label": lab}]
        journal_id = db.query(AccJournal).filter(AccJournal.code == "OD").one().id
    else:
        if p.kind in ("RECEIPT", "DISBURSEMENT"):
            counter = tier.collective_account_id
        else:
            counter = account_by_code(db, setting(db, "advance_received_account" if p.kind == "ADVANCE_IN" else "advance_paid_account")).id
        incoming = p.kind in ("RECEIPT", "ADVANCE_IN")
        lines = [{"account_id": src.account_id, "debit": A if incoming else 0, "credit": 0 if incoming else A, "label": lab},
                 {"account_id": counter, "tier_id": tier.id, "debit": 0 if incoming else A, "credit": A if incoming else 0, "label": lab}]
    entry = ledger.create_entry(db, user, journal_id=journal_id, entry_date=p.payment_date, label=lab, reference=p.reference,
                                lines=lines, source="PAYMENT", source_id=p.id, created_by=p.created_by)
    ledger._force_validate(db, entry, user)
    p.entry_id, p.status, p.validated_by = entry.id, "VALIDATED", user.id
    db.flush()
    if p.invoice_id:
        inv = db.get(AccInvoice, p.invoice_id)
        inv.paid_amount += A
        if inv.paid_amount >= inv.total_ttc:
            inv.status = "PAID"
            _letter_invoice(db, inv)
    return p


def _letter_invoice(db: Session, inv: AccInvoice) -> None:
    """Lettre la facture avec ses règlements (et imputations d'acomptes) quand
    le solde du tiers sur cette facture est nul."""
    coll = inv.tier.collective_account_id
    entry_ids = [p.entry_id for p in db.query(AccPayment).filter(AccPayment.invoice_id == inv.id, AccPayment.status == "VALIDATED")
                 if p.kind in ("RECEIPT", "DISBURSEMENT")]
    entry_ids += [e.id for e in db.query(AccEntry).filter(AccEntry.source == "PAYMENT", AccEntry.reference == inv.number)]
    lines = [l for l in db.get(AccEntry, inv.entry_id).lines if l.tier_id]
    if entry_ids:
        lines += db.query(AccEntryLine).filter(AccEntryLine.entry_id.in_(entry_ids), AccEntryLine.account_id == coll,
                                               AccEntryLine.tier_id == inv.tier_id).all()
    lines = [l for l in {l.id: l for l in lines}.values() if not l.lettering_code]
    if len(lines) >= 2 and sum(l.debit - l.credit for l in lines) == 0:
        ledger._letter(db, lines)


def apply_advance(db: Session, advance: AccPayment, inv: AccInvoice, user: User) -> AccEntry:
    """Impute un acompte reçu (4191) sur une facture client : Dr 4191 / Cr 411."""
    if advance.kind != "ADVANCE_IN" or advance.status != "VALIDATED" or advance.invoice_id:
        raise AccError("Acompte introuvable, non validé, ou déjà imputé", 409)
    if inv.kind != "INVOICE" or inv.status != "VALIDATED" or inv.tier_id != advance.tier_id:
        raise AccError("La facture doit être une facture client validée du même tiers", 409)
    if advance.amount > inv.total_ttc - inv.paid_amount:
        raise AccError("L'acompte dépasse le reste à payer de la facture", 409)
    adv_acc = account_by_code(db, setting(db, "advance_received_account"))
    tier = db.get(AccTier, advance.tier_id)
    od = db.query(AccJournal).filter(AccJournal.code == "OD").one()
    e = ledger.create_entry(db, user, journal_id=od.id, entry_date=max(date.today(), inv.invoice_date),
                            label=f"Imputation de l'acompte sur {inv.number}", reference=inv.number, source="PAYMENT",
                            source_id=advance.id, created_by=advance.created_by,
                            lines=[{"account_id": adv_acc.id, "tier_id": tier.id, "debit": advance.amount, "credit": 0},
                                   {"account_id": tier.collective_account_id, "tier_id": tier.id, "debit": 0, "credit": advance.amount}])
    ledger._force_validate(db, e, user)
    adv_line = (db.query(AccEntryLine).filter(AccEntryLine.entry_id == advance.entry_id, AccEntryLine.account_id == adv_acc.id).first())
    ledger._letter(db, [adv_line, e.lines[0]])
    advance.invoice_id = inv.id
    inv.paid_amount += advance.amount
    if inv.paid_amount >= inv.total_ttc:
        inv.status = "PAID"
        _letter_invoice(db, inv)
    db.flush()
    return e
