"""Immobilisations (amortissement linéaire), rapprochement bancaire,
écritures récurrentes."""
from __future__ import annotations

import calendar
import csv
import io
from datetime import date, datetime, timedelta
from decimal import Decimal
from typing import Optional

from sqlalchemy.orm import Session

from app.models import User
from app.models.accounting import (
    AccAccount, AccAsset, AccBankLine, AccBankStatement, AccDepreciation, AccEntry, AccEntryLine, AccJournal,
    AccRecurring, AccTreasuryAccount,
)
from app.services.accounting import ledger
from app.services.accounting.ledger import AccError

# Compte d'amortissement et de dotation proposés selon le compte d'immobilisation.
DEPR_DEFAULT = {"21": ("281", "6812"), "23": ("283", "6813"), "24": ("284", "6813")}


def _add_months(d: date, n: int) -> date:
    m = d.month - 1 + n
    return date(d.year + m // 12, m % 12 + 1, 1)


def create_asset(db: Session, user: User, *, code: str, label: str, acquisition_date: date, service_date: date, cost: int,
                 residual_value: int, life_months: int, asset_account_id: int,
                 depreciation_account_id: Optional[int] = None, expense_account_id: Optional[int] = None) -> AccAsset:
    if isinstance(cost, float) or cost <= 0 or residual_value < 0 or residual_value >= cost:
        raise AccError("Coût positif et valeur résiduelle inférieure au coût (entiers, FCFA)")
    if life_months < 1 or life_months > 600:
        raise AccError("Durée d'utilisation de 1 à 600 mois")
    if db.query(AccAsset).filter(AccAsset.code == code).first():
        raise AccError("Ce code d'immobilisation existe déjà", 409)
    acc = db.get(AccAccount, asset_account_id)
    if acc is None or acc.class_no != 2 or acc.is_header or acc.code.startswith(("28", "29")):
        raise AccError("Compte d'immobilisation invalide (classe 2, hors 28 et 29)")
    dep = db.get(AccAccount, depreciation_account_id) if depreciation_account_id else None
    exp = db.get(AccAccount, expense_account_id) if expense_account_id else None
    pair = DEPR_DEFAULT.get(acc.code[:2], ("281", "6812"))
    dep = dep or db.query(AccAccount).filter(AccAccount.code == pair[0]).first()
    exp = exp or db.query(AccAccount).filter(AccAccount.code == pair[1]).first()
    if dep is None or exp is None or not dep.code.startswith("28") or not exp.code.startswith("68"):
        raise AccError("Compte d'amortissement (28x) et de dotation (68x) requis")
    a = AccAsset(code=code, label=label, acquisition_date=acquisition_date, service_date=service_date, cost=cost,
                 residual_value=residual_value, life_months=life_months, asset_account_id=acc.id,
                 depreciation_account_id=dep.id, expense_account_id=exp.id, created_by=user.id)
    base = cost - residual_value
    monthly = base // life_months
    first = date(service_date.year, service_date.month, 1)
    done = 0
    for i in range(life_months):
        amount = monthly if i < life_months - 1 else base - done  # le dernier mois absorbe l'arrondi
        done += amount
        a.schedule.append(AccDepreciation(period_start=_add_months(first, i), amount=amount))
    db.add(a)
    db.flush()
    return a


def run_depreciation(db: Session, user: User, through: date) -> Optional[AccEntry]:
    """Une écriture BROUILLON (journal OD) pour les mois d'amortissement échus
    jusqu'à `through` et pas encore comptabilisés. Elle suit la validation
    habituelle (séparation des responsabilités)."""
    end_month = date(through.year, through.month, 1)
    pending = (db.query(AccDepreciation).join(AccAsset).filter(AccDepreciation.entry_id.is_(None), AccAsset.status == "ACTIVE",
                                                              AccDepreciation.period_start <= end_month)
               .order_by(AccDepreciation.period_start).all())
    if not pending:
        return None
    day = date(through.year, through.month, calendar.monthrange(through.year, through.month)[1])
    totals: dict[tuple, int] = {}
    for d in pending:
        key = (d.asset.expense_account_id, d.asset.depreciation_account_id)
        totals[key] = totals.get(key, 0) + d.amount
    lines = []
    for (exp, dep), amount in totals.items():
        lines += [{"account_id": exp, "debit": amount, "credit": 0, "label": "Dotation aux amortissements"},
                  {"account_id": dep, "debit": 0, "credit": amount, "label": "Dotation aux amortissements"}]
    od = db.query(AccJournal).filter(AccJournal.code == "OD").one()
    e = ledger.create_entry(db, user, journal_id=od.id, entry_date=day,
                            label=f"Dotations aux amortissements jusqu'à {day.strftime('%m/%Y')}",
                            lines=lines, source="DEPRECIATION")
    for d in pending:
        d.entry_id = e.id
    db.flush()
    return e


def net_book_value(asset: AccAsset, as_of: date) -> dict:
    due = sum(d.amount for d in asset.schedule if d.period_start <= date(as_of.year, as_of.month, 1))
    return {"depreciated": due, "net": asset.cost - due}


# ── Rapprochement bancaire ────────────────────────────────────────────────

def _num(v: str) -> int:
    v = (v or "").replace(" ", "").replace(" ", "").replace("\xa0", "")
    if not v:
        return 0
    if "," in v and "." not in v:
        v = v.replace(",", ".")
    try:
        d = Decimal(v)
    except Exception:
        raise AccError(f"Montant illisible : {v}")
    if d != d.to_integral_value():
        raise AccError(f"Montant avec décimales (FCFA entiers attendus) : {v}")
    return int(d)


def _day(v: str) -> date:
    v = v.strip()
    for f in ("%Y-%m-%d", "%d/%m/%Y", "%d-%m-%Y"):
        try:
            return datetime.strptime(v, f).date()
        except ValueError:
            pass
    raise AccError(f"Date illisible : {v}")


def import_statement(db: Session, user: User, t: AccTreasuryAccount, label: str, content: str) -> AccBankStatement:
    """CSV (séparateur ; ou ,) : date;libellé;montant[;référence] — ou colonnes
    débit/crédit. Dates JJ/MM/AAAA ou AAAA-MM-JJ. Le montant est signé :
    positif = entrée d'argent sur le compte. Tout ou rien."""
    content = content.lstrip("﻿")
    first = content.splitlines()[0] if content.strip() else ""
    delim = ";" if first.count(";") >= first.count(",") else ","
    rows = list(csv.reader(io.StringIO(content), delimiter=delim))
    if len(rows) < 2:
        raise AccError("Fichier vide")
    head = [h.strip().lower() for h in rows[0]]

    def col(*names):
        for n in names:
            for i, h in enumerate(head):
                if h.startswith(n):
                    return i
        return None
    i_date, i_lab, i_amt = col("date"), col("libell", "label", "description"), col("montant", "amount")
    i_deb, i_cre, i_ref = col("débit", "debit"), col("crédit", "credit"), col("réf", "ref")
    if i_date is None or i_lab is None or (i_amt is None and (i_deb is None or i_cre is None)):
        raise AccError("En-têtes attendus : date, libellé, montant (ou débit et crédit), référence (facultative)")
    parsed = []
    for n, r in enumerate(rows[1:], 2):
        if not any(c.strip() for c in r):
            continue
        amount = _num(r[i_amt]) if i_amt is not None else _num(r[i_cre]) - _num(r[i_deb])
        if amount == 0:
            raise AccError(f"Ligne {n} : montant nul")
        ref = r[i_ref].strip()[:80] if i_ref is not None and len(r) > i_ref and r[i_ref].strip() else None
        parsed.append((_day(r[i_date]), r[i_lab].strip()[:255], amount, ref))
    st = AccBankStatement(treasury_account_id=t.id, label=label, imported_by=user.id)
    db.add(st)
    db.flush()
    for d, lab, amount, ref in parsed:
        db.add(AccBankLine(statement_id=st.id, line_date=d, label=lab, amount=amount, reference=ref))
    db.flush()
    return st


def candidates(db: Session, bl: AccBankLine, t: AccTreasuryAccount, window_days: int = 10) -> list[AccEntryLine]:
    """Lignes comptables non rapprochées du compte, de même montant et sens, à ± fenêtre de dates."""
    q = (db.query(AccEntryLine).join(AccEntry).filter(
        AccEntryLine.account_id == t.account_id, AccEntry.status == "VALIDATED",
        AccEntry.entry_date >= bl.line_date - timedelta(days=window_days),
        AccEntry.entry_date <= bl.line_date + timedelta(days=window_days),
        (AccEntryLine.debit == bl.amount) if bl.amount > 0 else (AccEntryLine.credit == -bl.amount)))
    taken = {x for (x,) in db.query(AccBankLine.matched_line_id).filter(AccBankLine.matched_line_id.isnot(None))}
    return [l for l in q.order_by(AccEntry.entry_date).all() if l.id not in taken]


def match(db: Session, bl: AccBankLine, line_id: int, user: User) -> AccBankLine:
    if bl.matched_line_id:
        raise AccError("Cette ligne est déjà rapprochée", 409)
    line = db.get(AccEntryLine, line_id)
    st = db.get(AccBankStatement, bl.statement_id)
    t = db.get(AccTreasuryAccount, st.treasury_account_id)
    if line is None or line.account_id != t.account_id or line.entry.status != "VALIDATED":
        raise AccError("La ligne comptable doit être une ligne validée du compte de ce relevé")
    if (line.debit - line.credit) != bl.amount:
        raise AccError("Les montants diffèrent : le rapprochement exige le même montant et le même sens")
    if db.query(AccBankLine).filter(AccBankLine.matched_line_id == line_id).first():
        raise AccError("Cette ligne comptable est déjà rapprochée", 409)
    bl.matched_line_id, bl.matched_by, bl.matched_at = line_id, user.id, datetime.utcnow()
    db.flush()
    return bl


# ── Récurrentes ───────────────────────────────────────────────────────────

def run_recurring(db: Session, user: User, upto: date) -> list[AccEntry]:
    """Génère les écritures BROUILLON des modèles échus (une par échéance)."""
    out = []
    for r in db.query(AccRecurring).filter(AccRecurring.is_active.is_(True), AccRecurring.next_date <= upto).all():
        while r.next_date <= upto and (r.end_date is None or r.next_date <= r.end_date):
            out.append(ledger.create_entry(db, user, journal_id=r.journal_id, entry_date=r.next_date, label=r.label,
                                           lines=r.template, source="RECURRING", source_id=r.id))
            nxt = _add_months(date(r.next_date.year, r.next_date.month, 1), 1)
            r.next_date = date(nxt.year, nxt.month, min(r.day_of_month, calendar.monthrange(nxt.year, nxt.month)[1]))
        r.last_run_at = datetime.utcnow()
    db.flush()
    return out
