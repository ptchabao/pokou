"""États : balances, grand livre, balance âgée, bilan et compte de résultat
SYSCOHADA, TVA, tableau de bord. Seules les écritures VALIDÉES comptent."""
from __future__ import annotations

import csv
import io
from datetime import date, timedelta
from typing import Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models.accounting import (
    AccAccount, AccCostCenter, AccEntry, AccEntryLine, AccFiscalYear, AccInvoice, AccTier, AccTreasuryAccount,
)
from app.services.accounting import trade


def _lines(db: Session, fy_id: Optional[int] = None, start: Optional[date] = None, end: Optional[date] = None):
    q = db.query(AccEntryLine).join(AccEntry).filter(AccEntry.status == "VALIDATED")
    if fy_id:
        q = q.filter(AccEntry.fiscal_year_id == fy_id)
    if start:
        q = q.filter(AccEntry.entry_date >= start)
    if end:
        q = q.filter(AccEntry.entry_date <= end)
    return q


# ── Balance ───────────────────────────────────────────────────────────────

def trial_balance(db: Session, fy_id: int, start=None, end=None, auxiliary: bool = False, kind: Optional[str] = None) -> dict:
    """Balance générale (par compte) ou auxiliaire (par tiers). Colonnes :
    à-nouveaux, mouvements, soldes. Contrôle : Σ débits = Σ crédits."""
    q = _lines(db, fy_id, start, end).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
    rows: dict = {}
    if auxiliary:
        q = q.join(AccTier, AccEntryLine.tier_id == AccTier.id)
        if kind:
            q = q.filter(AccTier.kind == kind)
        keys = [AccTier.id, AccTier.code, AccTier.name, AccTier.kind]
    else:
        keys = [AccAccount.id, AccAccount.code, AccAccount.label, AccAccount.class_no]
    data = q.with_entities(*keys, AccEntry.source == "OPENING", func.sum(AccEntryLine.debit), func.sum(AccEntryLine.credit)) \
        .group_by(*keys, AccEntry.source == "OPENING").all()
    for ident, code, label, extra, is_open, d, c in data:
        r = rows.setdefault(ident, {"id": ident, "code": code, "label": label, "extra": extra,
                                    "open_debit": 0, "open_credit": 0, "debit": 0, "credit": 0})
        if is_open:
            r["open_debit"] += int(d or 0); r["open_credit"] += int(c or 0)
        else:
            r["debit"] += int(d or 0); r["credit"] += int(c or 0)
    out = []
    for r in sorted(rows.values(), key=lambda r: r["code"]):
        net = r["open_debit"] + r["debit"] - r["open_credit"] - r["credit"]
        r["balance_debit"], r["balance_credit"] = (net, 0) if net > 0 else (0, -net)
        out.append(r)
    keys_sum = ["open_debit", "open_credit", "debit", "credit", "balance_debit", "balance_credit"]
    totals = {k: sum(r[k] for r in out) for k in keys_sum}
    if auxiliary:
        # Contrôle : la balance auxiliaire se réconcilie avec les comptes collectifs de la générale.
        coll = (_lines(db, fy_id, start, end).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
                .filter(AccAccount.is_collective.is_(True))
                .with_entities(func.coalesce(func.sum(AccEntryLine.debit), 0), func.coalesce(func.sum(AccEntryLine.credit), 0)).one())
        balanced = True if kind else (
            (totals["open_debit"] + totals["debit"], totals["open_credit"] + totals["credit"]) == (int(coll[0]), int(coll[1])))
    else:
        balanced = (totals["open_debit"] + totals["debit"] == totals["open_credit"] + totals["credit"]
                    and totals["balance_debit"] == totals["balance_credit"])
    return {"rows": out, "totals": totals, "balanced": balanced}


def general_ledger(db: Session, account_id: Optional[int] = None, tier_id: Optional[int] = None, fy_id=None, start=None, end=None) -> dict:
    q = _lines(db, fy_id, start, end)
    if account_id:
        q = q.filter(AccEntryLine.account_id == account_id)
    if tier_id:
        q = q.filter(AccEntryLine.tier_id == tier_id)
    items, run, td, tc = [], 0, 0, 0
    for l in q.order_by(AccEntry.entry_date, AccEntry.id, AccEntryLine.line_no).all():
        run += l.debit - l.credit
        td += l.debit; tc += l.credit
        items.append({"line_id": l.id, "date": l.entry.entry_date.isoformat(), "number": l.entry.number, "journal": l.entry.journal.code,
                      "account": l.account.code, "tier": l.tier.name if l.tier else None, "label": l.label or l.entry.label,
                      "debit": l.debit, "credit": l.credit, "balance": run, "lettering": l.lettering_code})
    return {"rows": items, "total_debit": td, "total_credit": tc, "balance": run}


def journal_listing(db: Session, journal_id: int, fy_id: Optional[int], start=None, end=None) -> dict:
    q = db.query(AccEntry).filter(AccEntry.journal_id == journal_id, AccEntry.status == "VALIDATED")
    if fy_id:
        q = q.filter(AccEntry.fiscal_year_id == fy_id)
    if start:
        q = q.filter(AccEntry.entry_date >= start)
    if end:
        q = q.filter(AccEntry.entry_date <= end)
    items, td, tc = [], 0, 0
    for e in q.order_by(AccEntry.entry_date, AccEntry.number).all():
        d = sum(l.debit for l in e.lines); c = sum(l.credit for l in e.lines)
        td += d; tc += c
        items.append({"id": e.id, "number": e.number, "date": e.entry_date.isoformat(), "label": e.label,
                      "debit": d, "credit": c, "source": e.source})
    return {"rows": items, "total_debit": td, "total_credit": tc}


# ── Balance âgée ──────────────────────────────────────────────────────────

BUCKETS = [("not_due", "Non échu"), ("d30", "1 à 30 j"), ("d60", "31 à 60 j"), ("d90", "61 à 90 j"), ("d90p", "Plus de 90 j")]


def aged_balance(db: Session, side: str, as_of: Optional[date] = None) -> dict:
    """`side` : « receivable » (clients, 41x) ou « payable » (fournisseurs, 40x)."""
    as_of = as_of or date.today()
    kinds = ("CLIENT",) if side == "receivable" else ("FOURNISSEUR",)
    sign = 1 if side == "receivable" else -1
    lines = (db.query(AccEntryLine).join(AccEntry).join(AccTier, AccEntryLine.tier_id == AccTier.id)
             .filter(AccEntry.status == "VALIDATED", AccEntryLine.lettering_code.is_(None), AccTier.kind.in_(kinds),
                     AccEntry.entry_date <= as_of).all())
    # Par tiers : les crédits non lettrés (règlements partiels) s'imputent sur les
    # plus anciennes échéances ; le reste se range par retard.
    per_tier: dict[int, list] = {}
    for l in lines:
        per_tier.setdefault(l.tier_id, []).append(l)
    by: dict[int, dict] = {}
    for tid, ls in per_tier.items():
        r = by[tid] = {"tier_id": tid, "tier": ls[0].tier.name, "code": ls[0].tier.code, "total": 0, **{k: 0 for k, _ in BUCKETS}}
        items = sorted(((l.due_date or l.entry.entry_date, sign * (l.debit - l.credit)) for l in ls), key=lambda x: x[0])
        credit = -sum(a for _, a in items if a < 0)
        for due, amount in items:
            if amount <= 0:
                continue
            used = min(credit, amount)
            credit -= used
            amount -= used
            if not amount:
                continue
            late = (as_of - due).days
            b = "not_due" if late <= 0 else "d30" if late <= 30 else "d60" if late <= 60 else "d90" if late <= 90 else "d90p"
            r[b] += amount
        if credit:
            r["not_due"] -= credit
        r["total"] = sum(r[k] for k, _ in BUCKETS)
    rows = sorted((r for r in by.values() if r["total"]), key=lambda r: r["code"])
    totals = {k: sum(r[k] for r in rows) for k, _ in BUCKETS} | {"total": sum(r["total"] for r in rows)}
    return {"as_of": as_of.isoformat(), "buckets": [{"key": k, "label": l} for k, l in BUCKETS], "rows": rows, "totals": totals}


# ── Bilan et compte de résultat SYSCOHADA ─────────────────────────────────
#
# Rubriques regroupées à partir des préfixes de comptes. « brut » : préfixes
# d'actif ; « contra » : amortissements et dépréciations qui en viennent en
# déduction. Les comptes de tiers et de trésorerie sont classés à l'actif ou au
# passif selon le SIGNE de leur solde (compte collectif par compte).

ASSET_SECTIONS = [
    ("Actif immobilisé", [
        ("Immobilisations incorporelles", ["21"], ["281", "291"]),
        ("Immobilisations corporelles", ["22", "23", "24"], ["282", "283", "284", "292", "293", "294"]),
        ("Avances et acomptes versés sur immobilisations", ["25"], ["295"]),
        ("Immobilisations financières", ["26", "27"], ["296", "297"]),
    ]),
    ("Actif circulant", [
        ("Stocks et encours", ["31", "32", "33", "34", "35", "36", "37", "38"], ["39"]),
        ("Fournisseurs, avances versées", ["409"], []),
        ("Clients et comptes rattachés", ["41"], ["491"]),
        ("Autres créances", ["42", "43", "44", "45", "46", "47", "48"], ["498"]),
    ]),
    ("Trésorerie-actif", [
        ("Titres de placement", ["50"], ["590"]),
        ("Valeurs à encaisser", ["51"], []),
        ("Banques, établissements financiers, caisse", ["52", "53", "54", "55", "57", "58"], ["591", "592", "593", "594"]),
    ]),
]
LIAB_SECTIONS = [
    ("Capitaux propres et ressources assimilées", [
        ("Capital", ["10"]), ("Primes et réserves", ["11"]), ("Report à nouveau", ["12"]),
        ("Subventions d'investissement et provisions réglementées", ["14", "15"]),
    ]),
    ("Dettes financières et ressources assimilées", [
        ("Emprunts et dettes financières", ["16", "17", "18"]), ("Provisions financières pour risques et charges", ["19"]),
    ]),
    ("Passif circulant", [
        ("Clients, avances reçues", ["419"]), ("Fournisseurs d'exploitation", ["40"]),
        ("Dettes fiscales et sociales", ["42", "43", "44"]), ("Autres dettes", ["45", "46", "47", "48"]),
        ("Provisions pour risques à court terme", ["499"]),
    ]),
    ("Trésorerie-passif", [("Banques, crédits de trésorerie et découverts", ["52", "53", "56", "57", "58", "50", "51", "54", "55"])]),
]
# Les comptes 13 (résultat) sont traités à part ; ceux de passif « 4x » et trésorerie sont répartis par signe.
_ASSET_FIXED = ("2", "3")
_PASSIF_FIXED = ("1",)


def _first_match(code: str, groups):
    best = None
    for gi, prefixes in groups:
        for p in prefixes:
            if code.startswith(p) and (best is None or len(p) > best[1]):
                best = (gi, len(p))
    return best[0] if best else None


def _balances(db: Session, fy_id: int) -> tuple[dict, int]:
    rows = (db.query(AccAccount.code, AccAccount.class_no, func.sum(AccEntryLine.debit - AccEntryLine.credit))
            .join(AccEntryLine, AccEntryLine.account_id == AccAccount.id).join(AccEntry)
            .filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "VALIDATED").group_by(AccAccount.code, AccAccount.class_no).all())
    bal = {c: int(b) for c, k, b in rows if b and k <= 5}
    # Résultat en attente (exercice non clos) ou nul (clos : déjà viré en 131/139).
    result = -sum(int(b) for c, k, b in rows if b and k >= 6)
    return bal, result


def balance_sheet(db: Session, fy_id: int) -> dict:
    bal, result = _balances(db, fy_id)
    assets_groups, liab_groups = {}, {}
    ai = {}
    for si, (sec, items) in enumerate(ASSET_SECTIONS):
        for ii, (label, brut, contra) in enumerate(items):
            ai[(si, ii)] = {"label": label, "gross": 0, "depreciation": 0, "net": 0}
            assets_groups[(si, ii)] = brut + contra
    li = {}
    for si, (sec, items) in enumerate(LIAB_SECTIONS):
        for ii, (label, prefixes) in enumerate(items):
            li[(si, ii)] = {"label": label, "amount": 0}
            liab_groups[(si, ii)] = prefixes
    contra_of = {(si, ii): contra for si, (_, items) in enumerate(ASSET_SECTIONS) for ii, (_, _, contra) in enumerate(items)}
    result_equity = result
    # Résultat réel du bilan : 13x + résultat en attente.
    for code, b in bal.items():
        if code.startswith("13"):
            result_equity += -b
            continue
        placed = False
        if code[0] in _PASSIF_FIXED or code.startswith(("419", "499")):
            key = _first_match(code, list(liab_groups.items()))
            if key is not None:
                li[key]["amount"] += -b; placed = True
        elif code[0] in _ASSET_FIXED or code.startswith(("409",)):
            key = _first_match(code, [(k, v) for k, v in assets_groups.items()])
            if key is not None:
                is_contra = any(code.startswith(c) for c in contra_of[key])
                if is_contra:
                    ai[key]["depreciation"] += -b
                else:
                    ai[key]["gross"] += b
                placed = True
        else:  # classes 4 et 5 : selon le signe du solde
            if b > 0:
                key = _first_match(code, list(assets_groups.items()))
                if key is not None:
                    ai[key]["gross"] += b; placed = True
            else:
                key = _first_match(code, list(liab_groups.items()))
                if key is not None:
                    li[key]["amount"] += -b; placed = True
        if not placed:  # filet : un compte hors rubrique ne fausse jamais l'équilibre
            tgt = (ai[(1, 3)], "gross", b) if b > 0 else (li[(2, 3)], "amount", -b)
            tgt[0][tgt[1]] += tgt[2]
    for a in ai.values():
        a["net"] = a["gross"] - a["depreciation"]
    asset_sections = [{"title": sec, "items": [ai[(si, ii)] for ii in range(len(items))]} for si, (sec, items) in enumerate(ASSET_SECTIONS)]
    for s in asset_sections:
        s["net"] = sum(i["net"] for i in s["items"])
    # Le résultat entre dans les capitaux propres.
    li[(0, 0)]["amount"] += 0
    liab_sections = [{"title": sec, "items": [li[(si, ii)] for ii in range(len(items))]} for si, (sec, items) in enumerate(LIAB_SECTIONS)]
    liab_sections[0]["items"].append({"label": "Résultat net de l'exercice", "amount": result_equity})
    for s in liab_sections:
        s["amount"] = sum(i["amount"] for i in s["items"])
    ta, tp = sum(s["net"] for s in asset_sections), sum(s["amount"] for s in liab_sections)
    return {"assets": asset_sections, "liabilities": liab_sections, "total_assets": ta, "total_liabilities": tp,
            "result": result_equity, "balanced": ta == tp}


#: Compte de résultat : (clé, libellé, préfixes). Les montants sont « crédit −
#: débit » : produits positifs, charges négatives, donc les sous-totaux sont
#: de simples sommes.
IS_OPERATING = [
    ("sales_goods", "Ventes de marchandises", ["701"]),
    ("purch_goods", "Achats de marchandises", ["601"]),
    ("stock_goods", "Variations de stocks de marchandises", ["603", "6031"]),
    ("MARGE", "MARGE COMMERCIALE", None),
    ("sales_prod", "Ventes de produits fabriqués", ["702", "703", "704"]),
    ("services", "Travaux et services vendus", ["705", "706"]),
    ("accessory", "Produits accessoires", ["707"]),
    ("stored", "Production stockée (déstockage)", ["73"]),
    ("fixed_prod", "Production immobilisée", ["72"]),
    ("grants", "Subventions d'exploitation", ["71"]),
    ("other_inc", "Autres produits", ["75"]),
    ("transfers", "Transferts de charges d'exploitation", ["781"]),
    ("reprises", "Reprises d'exploitation", ["79", "791", "798", "799"]),
    ("purch_raw", "Achats de matières premières et fournitures", ["602", "604", "605", "608"]),
    ("stock_raw", "Variations de stocks d'approvisionnements", ["6032", "6033"]),
    ("transport", "Transports", ["61"]),
    ("services_ext", "Services extérieurs", ["62", "63"]),
    ("taxes", "Impôts et taxes", ["64"]),
    ("other_chg", "Autres charges", ["65"]),
    ("staff", "Charges de personnel", ["66"]),
    ("depr", "Dotations aux amortissements et provisions", ["68", "69"]),
]
IS_FINANCIAL = [
    ("fin_inc", "Revenus financiers et produits assimilés", ["77", "787"]),
    ("fin_chg", "Frais financiers et charges assimilées", ["67"]),
]
IS_HAO = [
    ("hao_sales", "Produits des cessions d'immobilisations", ["82"]),
    ("hao_inc", "Autres produits HAO", ["84", "86", "88"]),
    ("hao_book", "Valeurs comptables des cessions d'immobilisations", ["81"]),
    ("hao_chg", "Autres charges HAO", ["83", "85"]),
]
IS_FINAL = [("workers", "Participation des travailleurs", ["87"]), ("tax", "Impôts sur le résultat", ["89"])]


def income_statement(db: Session, fy_id: int) -> dict:
    """Compte de résultat SYSCOHADA simplifié : produits − charges, SANS
    l'écriture de clôture (il reste lisible une fois l'exercice clos)."""
    rows = (db.query(AccAccount.code, func.sum(AccEntryLine.credit - AccEntryLine.debit))
            .join(AccEntryLine, AccEntryLine.account_id == AccAccount.id).join(AccEntry)
            .filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "VALIDATED", AccEntry.source != "CLOSING",
                    AccAccount.class_no >= 6, AccAccount.class_no <= 8).group_by(AccAccount.code).all())
    net = {c: int(v) for c, v in rows if v}
    prefix_key = {p: k for grp in (IS_OPERATING, IS_FINANCIAL, IS_HAO, IS_FINAL) for k, _, ps in grp if ps for p in ps}
    values: dict[str, int] = {}
    orphans = {"op": 0, "hao": 0}
    for code, v in net.items():
        match = max((p for p in prefix_key if code.startswith(p)), key=len, default=None)
        if match:
            values[prefix_key[match]] = values.get(prefix_key[match], 0) + v
        else:
            orphans["hao" if code[0] == "8" else "op"] += v
    def block(group):
        return [{"label": lab, "amount": values.get(k, 0), "subtotal": False} for k, lab, ps in group if ps]
    out = []
    marge_done = False
    op_total = 0
    for k, lab, ps in IS_OPERATING:
        if ps is None:
            m = op_total
            out.append({"label": lab, "amount": m, "subtotal": True})
            continue
        amount = values.get(k, 0)
        op_total += amount
        out.append({"label": lab, "amount": amount, "subtotal": False})
    if orphans["op"]:
        out.append({"label": "Autres éléments d'exploitation (hors rubrique)", "amount": orphans["op"], "subtotal": False})
        op_total += orphans["op"]
    out.append({"label": "RÉSULTAT D'EXPLOITATION", "amount": op_total, "subtotal": True})
    fin = block(IS_FINANCIAL)
    fin_total = sum(l["amount"] for l in fin)
    out += fin + [{"label": "RÉSULTAT FINANCIER", "amount": fin_total, "subtotal": True}]
    ordinary = op_total + fin_total
    out.append({"label": "RÉSULTAT DES ACTIVITÉS ORDINAIRES", "amount": ordinary, "subtotal": True})
    hao = block(IS_HAO)
    if orphans["hao"]:
        hao.append({"label": "Autres éléments HAO (hors rubrique)", "amount": orphans["hao"], "subtotal": False})
    hao_total = sum(l["amount"] for l in hao)
    out += hao + [{"label": "RÉSULTAT HORS ACTIVITÉS ORDINAIRES", "amount": hao_total, "subtotal": True}]
    final = block(IS_FINAL)
    result = ordinary + hao_total + sum(l["amount"] for l in final)
    out += final + [{"label": "RÉSULTAT NET", "amount": result, "subtotal": True}]
    revenue = sum(v for c, v in net.items() if c.startswith("70"))
    return {"lines": out, "result": result, "operating": op_total, "financial": fin_total, "ordinary": ordinary,
            "hao": hao_total, "revenue": revenue, "check": result == sum(net.values())}


def to_csv(header: list[str], rows: list[list]) -> str:
    buf = io.StringIO()
    w = csv.writer(buf, delimiter=";")
    w.writerow(header)
    w.writerows(rows)
    return "﻿" + buf.getvalue()


# ── TVA ───────────────────────────────────────────────────────────────────

def vat_return(db: Session, start: date, end: date) -> dict:
    """TVA calculée depuis les comptes 443 (collectée) et 445 (récupérable) :
    due = collectée − récupérable ; si négatif, crédit de TVA."""
    def per_account(prefix: str, sign: int):
        rows = (db.query(AccAccount.code, AccAccount.label, func.sum(AccEntryLine.debit), func.sum(AccEntryLine.credit))
                .join(AccEntryLine, AccEntryLine.account_id == AccAccount.id).join(AccEntry)
                .filter(AccEntry.status == "VALIDATED", AccEntry.entry_date >= start, AccEntry.entry_date <= end,
                        AccAccount.code.like(f"{prefix}%"), AccAccount.is_header.is_(False)).group_by(AccAccount.code, AccAccount.label).all())
        return [{"code": c, "label": l, "amount": sign * (int(d or 0) - int(cr or 0))} for c, l, d, cr in rows]
    collected = per_account("443", -1)
    deductible = per_account("445", +1)
    tc, td = sum(r["amount"] for r in collected), sum(r["amount"] for r in deductible)
    revenue = (db.query(func.sum(AccEntryLine.credit - AccEntryLine.debit)).join(AccEntry).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
               .filter(AccEntry.status == "VALIDATED", AccEntry.entry_date >= start, AccEntry.entry_date <= end,
                       AccAccount.code.like("70%")).scalar() or 0)
    due = tc - td
    return {"start": start.isoformat(), "end": end.isoformat(), "collected": collected, "deductible": deductible,
            "total_collected": tc, "total_deductible": td, "vat_due": due if due > 0 else 0,
            "vat_credit": -due if due < 0 else 0, "sales_ht": int(revenue)}


# ── Tableau de bord ───────────────────────────────────────────────────────

def dashboard(db: Session, fy_id: int, today: Optional[date] = None) -> dict:
    today = today or date.today()
    treasury = []
    for t in db.query(AccTreasuryAccount).filter(AccTreasuryAccount.is_active.is_(True)).all():
        treasury.append({"id": t.id, "label": t.label, "kind": t.kind, "balance": trade.treasury_balance(db, t)})
    fy = db.get(AccFiscalYear, fy_id)
    monthly: dict[str, dict] = {}
    month = func.strftime("%Y-%m", AccEntry.entry_date) if db.bind.dialect.name == "sqlite" else func.to_char(AccEntry.entry_date, "YYYY-MM")
    q = (db.query(month, AccAccount.class_no, func.sum(AccEntryLine.credit - AccEntryLine.debit))
         .join(AccEntryLine, AccEntryLine.entry_id == AccEntry.id).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
         .filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "VALIDATED", AccEntry.source != "CLOSING",
                 AccAccount.class_no.in_([6, 7])).group_by(month, AccAccount.class_no).all())
    for m, k, v in q:
        r = monthly.setdefault(m, {"month": m, "revenue": 0, "expenses": 0})
        if k == 7: r["revenue"] += int(v or 0)
        else: r["expenses"] += -int(v or 0)
    rec, pay = aged_balance(db, "receivable", today), aged_balance(db, "payable", today)
    def overdue(a): return sum(a["totals"][k] for k in ("d30", "d60", "d90", "d90p"))
    revenue = sum(r["revenue"] for r in monthly.values())
    expenses = sum(r["expenses"] for r in monthly.values())
    return {
        "fiscal_year": {"id": fy.id, "label": fy.label, "status": fy.status},
        "treasury_total": sum(t["balance"] for t in treasury), "treasury": treasury,
        "revenue": revenue, "expenses": expenses, "result": revenue - expenses,
        "receivables": rec["totals"]["total"], "receivables_overdue": overdue(rec),
        "payables": pay["totals"]["total"], "payables_overdue": overdue(pay),
        "monthly": [monthly[k] for k in sorted(monthly)],
        "drafts": db.query(AccEntry).filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "DRAFT").count(),
    }


# ── Centres de coûts ──────────────────────────────────────────────────────

def cost_center_report(db: Session, fy_id: int) -> list[dict]:
    rows = (db.query(AccCostCenter.id, AccCostCenter.code, AccCostCenter.label, AccAccount.class_no,
                     func.sum(AccEntryLine.credit - AccEntryLine.debit))
            .join(AccEntryLine, AccEntryLine.cost_center_id == AccCostCenter.id).join(AccEntry)
            .join(AccAccount, AccEntryLine.account_id == AccAccount.id)
            .filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "VALIDATED", AccAccount.class_no.in_([6, 7]))
            .group_by(AccCostCenter.id, AccCostCenter.code, AccCostCenter.label, AccAccount.class_no).all())
    out: dict = {}
    for i, c, l, k, v in rows:
        r = out.setdefault(i, {"id": i, "code": c, "label": l, "revenue": 0, "expenses": 0, "result": 0})
        if k == 7: r["revenue"] += int(v)
        else: r["expenses"] += -int(v)
        r["result"] = r["revenue"] - r["expenses"]
    for cc in db.query(AccCostCenter).all():
        out.setdefault(cc.id, {"id": cc.id, "code": cc.code, "label": cc.label, "revenue": 0, "expenses": 0, "result": 0})
    return sorted(out.values(), key=lambda r: r["code"])
