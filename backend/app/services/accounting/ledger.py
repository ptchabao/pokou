"""Moteur comptable : écritures en partie double, validation, numérotation
sans trou, extourne, lettrage, clôture d'exercice.

Séparation des responsabilités : celui qui a SAISI une écriture (ou un
document qui la génère) ne peut pas la VALIDER, sauf le super-administrateur
(qui n'a pas de rôle au-dessus de lui ; son action reste tracée au journal
d'audit). Voir `check_segregation`.
"""
from __future__ import annotations

import calendar
from datetime import date, datetime, timedelta
from decimal import ROUND_HALF_UP, Decimal
from typing import Iterable, Optional

from fastapi import HTTPException
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models import AuditLog, User, UserRole
from app.models.accounting import (
    AccAccount, AccEntry, AccEntryLine, AccFiscalYear, AccJournal, AccPeriod, AccSequence, AccTier,
)
from app.services.accounting.chart import seed_reference

MONTHS_FR = ["janv.", "févr.", "mars", "avr.", "mai", "juin", "juil.", "août", "sept.", "oct.", "nov.", "déc."]


class AccError(HTTPException):
    def __init__(self, detail: str, status: int = 422):
        super().__init__(status_code=status, detail=detail)


def money(value) -> int:
    """Décimal → entier XOF (arrondi commercial, jamais de float)."""
    return int(Decimal(str(value)).quantize(Decimal(1), rounding=ROUND_HALF_UP))


def audit(db: Session, actor: User, action: str, entity_type: str, entity_id: Optional[int], changes=None, request=None):
    db.add(AuditLog(
        user_id=actor.id, action=action, entity_type=entity_type, entity_id=entity_id, changes=changes,
        ip_address=(request.client.host if request and request.client else None),
        user_agent=(request.headers.get("user-agent", "")[:500] if request else None),
    ))


# ── Amorçage ──────────────────────────────────────────────────────────────

def create_fiscal_year(db: Session, start: date, end: date, label: Optional[str] = None) -> AccFiscalYear:
    if end <= start:
        raise AccError("La fin de l'exercice doit suivre son début")
    if (end - start).days > 400:
        raise AccError("Un exercice dure au plus 12 mois (13 mois exceptionnellement)")
    overlap = db.query(AccFiscalYear).filter(AccFiscalYear.start_date <= end, AccFiscalYear.end_date >= start).first()
    if overlap:
        raise AccError(f"Chevauche l'exercice {overlap.label}", 409)
    label = label or (str(start.year) if start.year == end.year else f"{start.year}-{end.year}")
    if db.query(AccFiscalYear).filter(AccFiscalYear.label == label).first():
        label = f"{label} ({start.isoformat()})"
    fy = AccFiscalYear(label=label, start_date=start, end_date=end, status="OPEN")
    db.add(fy)
    db.flush()
    cur = date(start.year, start.month, 1)
    while cur <= end:
        last = date(cur.year, cur.month, calendar.monthrange(cur.year, cur.month)[1])
        db.add(AccPeriod(fiscal_year_id=fy.id, label=f"{MONTHS_FR[cur.month - 1]} {cur.year}",
                         start_date=max(cur, start), end_date=min(last, end)))
        cur = last + timedelta(days=1)
    db.flush()
    return fy


def ensure_bootstrap(db: Session) -> None:
    """Plan, journaux, devises et TVA par défaut ; un exercice sur l'année en
    cours s'il n'y en a aucun. Idempotent."""
    if db.query(AccAccount.id).first() is None or db.query(AccJournal.id).count() < 6:
        seed_reference(db.connection())
        db.flush()
    if db.query(AccFiscalYear.id).first() is None:
        y = date.today().year
        create_fiscal_year(db, date(y, 1, 1), date(y, 12, 31))
        db.commit()


# ── Recherches ────────────────────────────────────────────────────────────

def period_of(db: Session, day: date) -> AccPeriod:
    p = db.query(AccPeriod).filter(AccPeriod.start_date <= day, AccPeriod.end_date >= day).first()
    if p is None:
        raise AccError(f"Aucun exercice ne couvre le {day.isoformat()}")
    return p


def assert_open(db: Session, day: date) -> AccPeriod:
    p = period_of(db, day)
    if p.fiscal_year.status != "OPEN":
        raise AccError(f"L'exercice {p.fiscal_year.label} est clos : aucune écriture n'est possible", 409)
    if p.locked:
        raise AccError(f"La période {p.label} est verrouillée : aucune écriture n'est possible", 409)
    return p


def fiscal_year_of(db: Session, fy_id: Optional[int]) -> AccFiscalYear:
    if fy_id is None:
        today = date.today()
        fy = (db.query(AccFiscalYear).filter(AccFiscalYear.start_date <= today, AccFiscalYear.end_date >= today).first()
              or db.query(AccFiscalYear).order_by(AccFiscalYear.start_date.desc()).first())
    else:
        fy = db.get(AccFiscalYear, fy_id)
    if fy is None:
        raise AccError("Exercice introuvable", 404)
    return fy


def is_super(user: User) -> bool:
    return user.role == UserRole.SUPER_ADMIN


def check_segregation(user: User, created_by: int) -> None:
    if created_by == user.id and not is_super(user):
        raise AccError("Séparation des responsabilités : tu ne peux pas valider ce que tu as saisi toi-même", 403)


# ── Écritures ─────────────────────────────────────────────────────────────

def _check_lines(db: Session, lines: list[dict]) -> list[dict]:
    if len(lines) < 2:
        raise AccError("Une écriture comporte au moins deux lignes")
    out, debit, credit = [], 0, 0
    for i, ln in enumerate(lines, 1):
        d, c = ln.get("debit", 0) or 0, ln.get("credit", 0) or 0
        if isinstance(d, float) or isinstance(c, float):
            raise AccError("Les montants sont des entiers (FCFA)")
        if d < 0 or c < 0 or (d > 0) == (c > 0):
            raise AccError(f"Ligne {i} : un montant au débit OU au crédit, strictement positif")
        acc = db.get(AccAccount, ln["account_id"])
        if acc is None or not acc.is_active:
            raise AccError(f"Ligne {i} : compte introuvable ou inactif")
        if acc.is_header:
            raise AccError(f"Ligne {i} : le compte {acc.code} est un compte de regroupement, utilise un sous-compte")
        tier_id = ln.get("tier_id")
        if acc.is_collective:
            if not tier_id:
                raise AccError(f"Ligne {i} : le compte collectif {acc.code} exige un tiers")
        if tier_id:
            tier = db.get(AccTier, tier_id)
            if tier is None or not tier.is_active:
                raise AccError(f"Ligne {i} : tiers introuvable")
            if not acc.is_collective:
                raise AccError(f"Ligne {i} : un tiers ne s'impute que sur un compte collectif")
            if tier.collective_account_id != acc.id and not (
                    (acc.code.startswith("419") and tier.kind == "CLIENT") or (acc.code.startswith("409") and tier.kind == "FOURNISSEUR")):
                raise AccError(f"Ligne {i} : le tiers {tier.name} est rattaché au compte {tier.collective_account.code}")
        debit += d
        credit += c
        out.append({"line_no": i, "account_id": acc.id, "tier_id": tier_id or None, "label": ln.get("label"),
                    "debit": int(d), "credit": int(c), "due_date": ln.get("due_date"),
                    "cost_center_id": ln.get("cost_center_id")})
    if debit != credit:
        raise AccError(f"Écriture déséquilibrée : débit {debit} ≠ crédit {credit} (écart {debit - credit})")
    return out


def create_entry(db: Session, user: User, *, journal_id: int, entry_date: date, label: str, lines: list[dict],
                 reference: Optional[str] = None, source: str = "MANUAL", source_id: Optional[int] = None,
                 created_by: Optional[int] = None) -> AccEntry:
    journal = db.get(AccJournal, journal_id)
    if journal is None or not journal.is_active:
        raise AccError("Journal introuvable")
    period = assert_open(db, entry_date)
    clean = _check_lines(db, lines)
    entry = AccEntry(journal_id=journal.id, fiscal_year_id=period.fiscal_year_id, period_id=period.id,
                     entry_date=entry_date, label=label, reference=reference, status="DRAFT", source=source,
                     source_id=source_id, created_by=created_by or user.id)
    entry.lines = [AccEntryLine(**c) for c in clean]
    db.add(entry)
    db.flush()
    return entry


def update_draft(db: Session, entry: AccEntry, *, journal_id, entry_date, label, lines, reference) -> AccEntry:
    if entry.status != "DRAFT":
        raise AccError("Une écriture validée est immuable : corrige-la par extourne", 409)
    if entry.source != "MANUAL":
        raise AccError("Cette écriture est générée : modifie son document d'origine", 409)
    period = assert_open(db, entry_date)
    clean = _check_lines(db, lines)
    entry.journal_id, entry.entry_date, entry.label, entry.reference = journal_id, entry_date, label, reference
    entry.fiscal_year_id, entry.period_id = period.fiscal_year_id, period.id
    entry.lines.clear()
    db.flush()
    entry.lines.extend(AccEntryLine(**c) for c in clean)
    db.flush()
    return entry


def next_number(db: Session, scope: str, fy_id: int) -> int:
    """Incrémente la séquence DANS la transaction de l'appelant : si la
    validation échoue, le numéro n'est pas consommé (pas de trou)."""
    seq = (db.query(AccSequence).filter(AccSequence.scope == scope, AccSequence.fiscal_year_id == fy_id)
           .with_for_update().first())
    if seq is None:
        seq = AccSequence(scope=scope, fiscal_year_id=fy_id, last_number=0)
        db.add(seq)
        db.flush()
    seq.last_number += 1
    db.flush()
    return seq.last_number


def validate_entry(db: Session, entry: AccEntry, user: User) -> AccEntry:
    if entry.status != "DRAFT":
        raise AccError("Cette écriture est déjà validée", 409)
    check_segregation(user, entry.created_by)
    period = assert_open(db, entry.entry_date)
    clean = _check_lines(db, [{
        "account_id": l.account_id, "tier_id": l.tier_id, "label": l.label, "debit": l.debit,
        "credit": l.credit} for l in entry.lines])  # ré-vérifie l'équilibre
    del clean
    journal = db.get(AccJournal, entry.journal_id)
    n = next_number(db, f"JRN:{journal.code}", period.fiscal_year_id)
    year = period.fiscal_year.end_date.year
    entry.number = f"{journal.code}-{year}-{n:06d}"
    entry.fiscal_year_id, entry.period_id = period.fiscal_year_id, period.id
    entry.status = "VALIDATED"
    entry.validated_by = user.id
    entry.validated_at = datetime.utcnow()
    db.flush()
    from app.services.accounting import trade
    trade.after_validate(db, entry, user)
    return entry


def delete_draft(db: Session, entry: AccEntry) -> None:
    if entry.status != "DRAFT":
        raise AccError("Une écriture validée ne se supprime pas : corrige-la par extourne", 409)
    from app.models.accounting import AccDepreciation
    db.query(AccDepreciation).filter(AccDepreciation.entry_id == entry.id).update({AccDepreciation.entry_id: None})
    db.delete(entry)
    db.flush()


def reverse_entry(db: Session, entry: AccEntry, user: User, on: Optional[date] = None, reason: str = "") -> AccEntry:
    """Extourne : une nouvelle écriture validée qui inverse l'originale."""
    if entry.status != "VALIDATED":
        raise AccError("Seule une écriture validée s'extourne (un brouillon se supprime)", 409)
    if entry.reversed_by_id or entry.source == "REVERSAL":
        raise AccError("Cette écriture est déjà extournée, ou est elle-même une extourne", 409)
    if entry.source in ("SALE", "PURCHASE", "PAYMENT", "CLOSING", "OPENING"):
        raise AccError("Écriture liée à un document : annule le document (facture, règlement) plutôt que l'écriture", 409)
    return _reverse(db, entry, user, on, reason)


def _reverse(db: Session, entry: AccEntry, user: User, on: Optional[date], reason: str = "") -> AccEntry:
    if any(l.lettering_code for l in entry.lines):
        raise AccError("Des lignes sont lettrées : délettre-les d'abord", 409)
    day = on or date.today()
    rev = create_entry(
        db, user, journal_id=entry.journal_id, entry_date=day,
        label=f"Extourne de {entry.number}" + (f" — {reason}" if reason else ""),
        reference=entry.number, source="REVERSAL", source_id=entry.id,
        lines=[{"account_id": l.account_id, "tier_id": l.tier_id, "label": l.label,
                "debit": l.credit, "credit": l.debit, "cost_center_id": l.cost_center_id} for l in entry.lines],
    )
    rev.reverses_entry_id = entry.id
    # L'extourne exige accounting.validate (route) : elle EST l'acte du valideur.
    _force_validate(db, rev, user)
    entry.reversed_by_id = rev.id
    db.flush()
    for acc_id, tier_id in {(l.account_id, l.tier_id) for l in entry.lines if l.tier_id}:
        pair = [l for e in (entry, rev) for l in e.lines if l.account_id == acc_id and l.tier_id == tier_id]
        if sum(l.debit - l.credit for l in pair) == 0:
            _letter(db, pair)
    return rev


def _force_validate(db: Session, entry: AccEntry, user: User) -> None:
    """Validation par l'auteur d'une extourne (l'acte est déjà celui d'un valideur)."""
    period = assert_open(db, entry.entry_date)
    journal = db.get(AccJournal, entry.journal_id)
    n = next_number(db, f"JRN:{journal.code}", period.fiscal_year_id)
    entry.number = f"{journal.code}-{period.fiscal_year.end_date.year}-{n:06d}"
    entry.status, entry.validated_by, entry.validated_at = "VALIDATED", user.id, datetime.utcnow()
    db.flush()


# ── Lettrage ──────────────────────────────────────────────────────────────

def _next_letter(db: Session) -> str:
    last = db.query(func.max(AccEntryLine.lettering_code)).scalar()
    n = int(last[1:]) + 1 if last and last[1:].isdigit() else 1
    return f"L{n:06d}"


def _letter(db: Session, lines: Iterable[AccEntryLine]) -> str:
    lines = list(lines)
    code = _next_letter(db)
    now = datetime.utcnow()
    for l in lines:
        l.lettering_code, l.lettered_at = code, now
    db.flush()
    return code


def letter_lines(db: Session, ids: list[int]) -> str:
    lines = db.query(AccEntryLine).filter(AccEntryLine.id.in_(ids)).all()
    if len(lines) != len(set(ids)) or len(lines) < 2:
        raise AccError("Sélectionne au moins deux lignes existantes")
    if len({(l.account_id, l.tier_id) for l in lines}) != 1 or lines[0].tier_id is None:
        raise AccError("Le lettrage se fait sur un même compte de tiers et un même tiers")
    if any(l.lettering_code for l in lines):
        raise AccError("Une des lignes est déjà lettrée", 409)
    if any(l.entry.status != "VALIDATED" for l in lines):
        raise AccError("Seules les écritures validées se lettrent", 409)
    gap = sum(l.debit - l.credit for l in lines)
    if gap != 0:
        raise AccError(f"Le lettrage exige un solde nul (écart {gap})")
    return _letter(db, lines)


def unletter(db: Session, code: str) -> int:
    lines = db.query(AccEntryLine).filter(AccEntryLine.lettering_code == code).all()
    if not lines:
        raise AccError("Lettre inconnue", 404)
    for l in lines:
        l.lettering_code = l.lettered_at = None
    db.flush()
    return len(lines)


def auto_letter(db: Session, account_id: Optional[int] = None, tier_id: Optional[int] = None) -> dict:
    """Lettrage automatique : par référence d'écriture identique (solde nul),
    puis par montants égaux et opposés (les plus anciens d'abord)."""
    q = (db.query(AccEntryLine).join(AccEntry).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
         .filter(AccEntryLine.tier_id.isnot(None), AccEntryLine.lettering_code.is_(None), AccEntry.status == "VALIDATED"))
    if account_id:
        q = q.filter(AccEntryLine.account_id == account_id)
    if tier_id:
        q = q.filter(AccEntryLine.tier_id == tier_id)
    lines = q.order_by(AccEntry.entry_date, AccEntryLine.id).all()
    by_key: dict[tuple, list] = {}
    for l in lines:
        by_key.setdefault((l.account_id, l.tier_id), []).append(l)
    done_ref = done_amt = 0
    for group in by_key.values():
        refs: dict[str, list] = {}
        for l in group:
            if l.entry.reference:
                refs.setdefault(l.entry.reference.strip().lower(), []).append(l)
        used = set()
        for items in refs.values():
            if len(items) >= 2 and sum(i.debit - i.credit for i in items) == 0:
                _letter(db, items)
                used.update(i.id for i in items)
                done_ref += 1
        rest = [l for l in group if l.id not in used]
        debits = [l for l in rest if l.debit > 0]
        credits = [l for l in rest if l.credit > 0]
        for d in debits:
            for c in credits:
                if c.lettering_code is None and d.lettering_code is None and c.credit == d.debit:
                    _letter(db, [d, c])
                    done_amt += 1
                    break
    return {"by_reference": done_ref, "by_amount": done_amt}


# ── Clôture ───────────────────────────────────────────────────────────────

def balances_by_account(db: Session, fy_id: int, classes: Iterable[int], exclude_sources: Iterable[str] = ()) -> dict[int, int]:
    q = (db.query(AccEntryLine.account_id, func.sum(AccEntryLine.debit - AccEntryLine.credit))
         .join(AccEntry).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
         .filter(AccEntry.fiscal_year_id == fy_id, AccEntry.status == "VALIDATED", AccAccount.class_no.in_(list(classes))))
    for s in exclude_sources:
        q = q.filter(AccEntry.source != s)
    return {a: int(b) for a, b in q.group_by(AccEntryLine.account_id).all() if b}


def closing_checks(db: Session, fy: AccFiscalYear) -> list[dict]:
    issues = []
    drafts = db.query(AccEntry).filter(AccEntry.fiscal_year_id == fy.id, AccEntry.status == "DRAFT").count()
    if drafts:
        issues.append({"level": "blocking", "message": f"{drafts} écriture(s) en brouillon à valider ou supprimer"})
    from app.models.accounting import AccDepreciation
    pend = (db.query(AccDepreciation).filter(AccDepreciation.entry_id.is_(None), AccDepreciation.period_start <= fy.end_date,
                                             AccDepreciation.period_start >= fy.start_date).count())
    if pend:
        issues.append({"level": "warning", "message": f"{pend} dotation(s) aux amortissements non comptabilisée(s)"})
    unl = (db.query(AccEntryLine).join(AccEntry).filter(AccEntry.fiscal_year_id == fy.id, AccEntryLine.tier_id.isnot(None),
                                                       AccEntryLine.lettering_code.is_(None)).count())
    if unl:
        issues.append({"level": "info", "message": f"{unl} ligne(s) de tiers non lettrée(s) (reportées en à-nouveaux)"})
    return issues


def close_fiscal_year(db: Session, fy: AccFiscalYear, user: User) -> dict:
    if fy.status == "CLOSED":
        raise AccError("Cet exercice est déjà clos", 409)
    if any(i["level"] == "blocking" for i in closing_checks(db, fy)):
        raise AccError("Des écritures en brouillon bloquent la clôture", 409)
    prev = db.query(AccFiscalYear).filter(AccFiscalYear.end_date < fy.start_date, AccFiscalYear.status == "OPEN").first()
    if prev:
        raise AccError(f"Clôture d'abord l'exercice précédent ({prev.label})", 409)
    od = db.query(AccJournal).filter(AccJournal.code == "OD").one()
    an = db.query(AccJournal).filter(AccJournal.code == "AN").one()
    code = lambda c: db.query(AccAccount).filter(AccAccount.code == c).one()
    # 1. Résultat : solde des comptes de gestion (classes 6, 7, 8) vers 131 / 139.
    bal = balances_by_account(db, fy.id, [6, 7, 8])
    result = -sum(bal.values())  # produits − charges (crédit − débit)
    lines = [{"account_id": a, "debit": -b if b < 0 else 0, "credit": b if b > 0 else 0,
              "label": "Solde du compte de gestion"} for a, b in bal.items()]
    if result > 0:
        lines.append({"account_id": code("131").id, "debit": 0, "credit": result, "label": "Résultat : bénéfice"})
    elif result < 0:
        lines.append({"account_id": code("139").id, "debit": -result, "credit": 0, "label": "Résultat : perte"})
    closing_id = None
    if len(lines) >= 2:
        e = create_entry(db, user, journal_id=od.id, entry_date=fy.end_date, label=f"Détermination du résultat {fy.label}",
                         lines=lines, source="CLOSING")
        _force_validate(db, e, user)
        closing_id = e.id
    # 2. Exercice suivant et à-nouveaux.
    nxt = db.query(AccFiscalYear).filter(AccFiscalYear.start_date == fy.end_date + timedelta(days=1)).first()
    if nxt is None:
        s = fy.end_date + timedelta(days=1)
        nxt = create_fiscal_year(db, s, date(s.year, 12, 31) if s.month == 1 else date(s.year + 1, s.month, 1) - timedelta(days=1))
    rows = (db.query(AccEntryLine.account_id, AccEntryLine.tier_id, func.sum(AccEntryLine.debit - AccEntryLine.credit))
            .join(AccEntry).join(AccAccount, AccEntryLine.account_id == AccAccount.id)
            .filter(AccEntry.fiscal_year_id == fy.id, AccEntry.status == "VALIDATED", AccAccount.class_no.in_([1, 2, 3, 4, 5]))
            .group_by(AccEntryLine.account_id, AccEntryLine.tier_id).all())
    opening = [{"account_id": a, "tier_id": t, "debit": int(b) if b > 0 else 0, "credit": -int(b) if b < 0 else 0,
                "label": "À-nouveau"} for a, t, b in rows if b]
    opening_id = None
    if len(opening) >= 2:
        o = create_entry(db, user, journal_id=an.id, entry_date=nxt.start_date,
                         label=f"À-nouveaux de l'exercice {fy.label}", lines=opening, source="OPENING")
        _force_validate(db, o, user)
        opening_id = o.id
        nxt.opening_entry_id = o.id
    for p in fy.periods:
        p.locked, p.locked_at, p.locked_by = True, datetime.utcnow(), user.id
    fy.status, fy.closed_at, fy.closed_by = "CLOSED", datetime.utcnow(), user.id
    fy.result_amount, fy.closing_entry_id, fy.opening_entry_id = result, closing_id, opening_id
    db.flush()
    return {"result": result, "closing_entry_id": closing_id, "opening_entry_id": opening_id, "next_fiscal_year": nxt.label}
