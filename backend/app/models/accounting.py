"""Comptabilité SYSCOHADA révisé de la console d'administration.

Règles de conception (voir app/services/accounting) :
- Tous les montants sont des ENTIERS dans la devise de tenue (XOF, 0
  décimale) : jamais de float. Les taux et quantités sont des Numeric.
- Une écriture validée est IMMUABLE : seules les marques de lettrage et de
  rapprochement peuvent encore changer (garde-fous en bas de ce fichier).
- Le numéro définitif n'est attribué qu'à la validation, par une séquence
  par (journal, exercice) incrémentée dans la même transaction : pas de trou.
"""
from datetime import date, datetime

from sqlalchemy import (
    BigInteger, Boolean, Column, Date, DateTime, ForeignKey, Index, Integer, JSON,
    Numeric, String, Text, UniqueConstraint, event,
)
from sqlalchemy.orm import relationship

from app.core.database import Base

Amount = BigInteger  # XOF entier


class AccAccount(Base):
    """Compte du plan comptable (généraux ; les comptes auxiliaires sont
    les tiers, rattachés à un compte collectif)."""
    __tablename__ = "acc_accounts"

    id = Column(Integer, primary_key=True)
    code = Column(String(12), nullable=False, unique=True, index=True)
    label = Column(String(200), nullable=False)
    class_no = Column(Integer, nullable=False, index=True)
    #: Compte de regroupement (classe, compte à 1 ou 2 chiffres) : non imputable.
    is_header = Column(Boolean, nullable=False, default=False)
    #: Compte collectif de tiers : toute ligne exige un tiers.
    is_collective = Column(Boolean, nullable=False, default=False)
    #: Compte du plan officiel (non supprimable) ; sinon sous-compte personnalisé.
    is_system = Column(Boolean, nullable=False, default=False)
    is_active = Column(Boolean, nullable=False, default=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class AccFiscalYear(Base):
    __tablename__ = "acc_fiscal_years"

    id = Column(Integer, primary_key=True)
    label = Column(String(40), nullable=False, unique=True)
    start_date = Column(Date, nullable=False)
    end_date = Column(Date, nullable=False)
    status = Column(String(10), nullable=False, default="OPEN")  # OPEN | CLOSED
    closed_at = Column(DateTime, nullable=True)
    closed_by = Column(Integer, ForeignKey("users.id"), nullable=True)
    closing_entry_id = Column(Integer, nullable=True)
    opening_entry_id = Column(Integer, nullable=True)
    result_amount = Column(Amount, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    periods = relationship("AccPeriod", back_populates="fiscal_year", order_by="AccPeriod.start_date")


class AccPeriod(Base):
    __tablename__ = "acc_periods"
    __table_args__ = (UniqueConstraint("fiscal_year_id", "start_date", name="uq_acc_period"),)

    id = Column(Integer, primary_key=True)
    fiscal_year_id = Column(Integer, ForeignKey("acc_fiscal_years.id"), nullable=False, index=True)
    label = Column(String(20), nullable=False)
    start_date = Column(Date, nullable=False)
    end_date = Column(Date, nullable=False)
    locked = Column(Boolean, nullable=False, default=False)
    locked_at = Column(DateTime, nullable=True)
    locked_by = Column(Integer, ForeignKey("users.id"), nullable=True)

    fiscal_year = relationship("AccFiscalYear", back_populates="periods")


class AccJournal(Base):
    __tablename__ = "acc_journals"

    id = Column(Integer, primary_key=True)
    code = Column(String(6), nullable=False, unique=True)
    label = Column(String(80), nullable=False)
    kind = Column(String(4), nullable=False)  # VT AC BQ CA OD AN
    is_active = Column(Boolean, nullable=False, default=True)


class AccSequence(Base):
    """Compteur sans trou : une ligne par (portée, exercice). La portée est
    « JRN:VT » (pièces d'un journal) ou « DEV » (devis)…"""
    __tablename__ = "acc_sequences"
    __table_args__ = (UniqueConstraint("scope", "fiscal_year_id", name="uq_acc_sequence"),)

    id = Column(Integer, primary_key=True)
    scope = Column(String(30), nullable=False)
    fiscal_year_id = Column(Integer, ForeignKey("acc_fiscal_years.id"), nullable=False)
    last_number = Column(Integer, nullable=False, default=0)


class AccCurrency(Base):
    __tablename__ = "acc_currencies"

    code = Column(String(3), primary_key=True)
    label = Column(String(60), nullable=False)
    decimals = Column(Integer, nullable=False, default=2)
    is_base = Column(Boolean, nullable=False, default=False)


class AccRate(Base):
    """Taux : combien de XOF pour 1 unité de la devise, à une date."""
    __tablename__ = "acc_rates"
    __table_args__ = (UniqueConstraint("currency", "rate_date", name="uq_acc_rate"),)

    id = Column(Integer, primary_key=True)
    currency = Column(String(3), ForeignKey("acc_currencies.code"), nullable=False)
    rate_date = Column(Date, nullable=False)
    rate = Column(Numeric(18, 6), nullable=False)


class AccSetting(Base):
    __tablename__ = "acc_settings"

    key = Column(String(60), primary_key=True)
    value = Column(JSON, nullable=True)


class AccVatRate(Base):
    __tablename__ = "acc_vat_rates"

    id = Column(Integer, primary_key=True)
    country = Column(String(2), nullable=True)  # NULL = tous les pays
    label = Column(String(80), nullable=False)
    rate = Column(Numeric(6, 3), nullable=False)
    is_default = Column(Boolean, nullable=False, default=False)
    is_active = Column(Boolean, nullable=False, default=True)


class AccTier(Base):
    __tablename__ = "acc_tiers"

    id = Column(Integer, primary_key=True)
    kind = Column(String(16), nullable=False, index=True)
    #: Compte auxiliaire : compte collectif + numéro (ex. 41100001).
    code = Column(String(24), nullable=False, unique=True)
    name = Column(String(160), nullable=False)
    collective_account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    email = Column(String(160), nullable=True)
    phone = Column(String(40), nullable=True)
    address = Column(String(255), nullable=True)
    tax_id = Column(String(60), nullable=True)
    payment_terms_days = Column(Integer, nullable=False, default=30)
    is_active = Column(Boolean, nullable=False, default=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    collective_account = relationship("AccAccount")


class AccCostCenter(Base):
    __tablename__ = "acc_cost_centers"

    id = Column(Integer, primary_key=True)
    code = Column(String(20), nullable=False, unique=True)
    label = Column(String(120), nullable=False)
    is_active = Column(Boolean, nullable=False, default=True)


class AccEntry(Base):
    __tablename__ = "acc_entries"
    __table_args__ = (Index("ix_acc_entries_fy_status", "fiscal_year_id", "status"),)

    id = Column(Integer, primary_key=True)
    journal_id = Column(Integer, ForeignKey("acc_journals.id"), nullable=False, index=True)
    fiscal_year_id = Column(Integer, ForeignKey("acc_fiscal_years.id"), nullable=False)
    period_id = Column(Integer, ForeignKey("acc_periods.id"), nullable=False)
    entry_date = Column(Date, nullable=False, index=True)
    #: Numéro définitif (NULL tant que brouillon), unique.
    number = Column(String(40), nullable=True, unique=True)
    reference = Column(String(80), nullable=True)
    label = Column(String(255), nullable=False)
    status = Column(String(10), nullable=False, default="DRAFT")  # DRAFT | VALIDATED
    #: MANUAL SALE PURCHASE PAYMENT REVERSAL DEPRECIATION RECURRING CLOSING OPENING
    source = Column(String(16), nullable=False, default="MANUAL")
    source_id = Column(Integer, nullable=True)
    reverses_entry_id = Column(Integer, ForeignKey("acc_entries.id"), nullable=True)
    reversed_by_id = Column(Integer, nullable=True)
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    validated_by = Column(Integer, ForeignKey("users.id"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    validated_at = Column(DateTime, nullable=True)

    journal = relationship("AccJournal")
    lines = relationship("AccEntryLine", back_populates="entry", order_by="AccEntryLine.line_no",
                         cascade="all, delete-orphan")


class AccEntryLine(Base):
    __tablename__ = "acc_entry_lines"
    __table_args__ = (Index("ix_acc_lines_account_tier", "account_id", "tier_id"),)

    id = Column(Integer, primary_key=True)
    entry_id = Column(Integer, ForeignKey("acc_entries.id", ondelete="CASCADE"), nullable=False, index=True)
    line_no = Column(Integer, nullable=False)
    account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    tier_id = Column(Integer, ForeignKey("acc_tiers.id"), nullable=True)
    label = Column(String(255), nullable=True)
    debit = Column(Amount, nullable=False, default=0)
    credit = Column(Amount, nullable=False, default=0)
    due_date = Column(Date, nullable=True)
    cost_center_id = Column(Integer, ForeignKey("acc_cost_centers.id"), nullable=True)
    lettering_code = Column(String(12), nullable=True, index=True)
    lettered_at = Column(DateTime, nullable=True)

    entry = relationship("AccEntry", back_populates="lines")
    account = relationship("AccAccount")
    tier = relationship("AccTier")


class AccRecurring(Base):
    """Écriture récurrente : un modèle d'écriture rejoué chaque mois (en
    BROUILLON : elle passe ensuite par la validation comme toute saisie)."""
    __tablename__ = "acc_recurring"

    id = Column(Integer, primary_key=True)
    label = Column(String(160), nullable=False)
    journal_id = Column(Integer, ForeignKey("acc_journals.id"), nullable=False)
    template = Column(JSON, nullable=False)  # [{account_id, tier_id, label, debit, credit}]
    day_of_month = Column(Integer, nullable=False, default=1)
    next_date = Column(Date, nullable=False)
    end_date = Column(Date, nullable=True)
    is_active = Column(Boolean, nullable=False, default=True)
    last_run_at = Column(DateTime, nullable=True)
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)


class AccInvoice(Base):
    """Devis, facture, avoir (ventes) ; facture, avoir fournisseur (achats)."""
    __tablename__ = "acc_invoices"

    id = Column(Integer, primary_key=True)
    kind = Column(String(16), nullable=False, index=True)  # QUOTE INVOICE CREDIT_NOTE PURCHASE PURCHASE_CREDIT
    number = Column(String(40), nullable=True, unique=True)
    reference = Column(String(80), nullable=True)  # n° de la facture du fournisseur…
    tier_id = Column(Integer, ForeignKey("acc_tiers.id"), nullable=False, index=True)
    invoice_date = Column(Date, nullable=False)
    due_date = Column(Date, nullable=True)
    #: DRAFT SENT ACCEPTED REFUSED (devis) · DRAFT VALIDATED PAID CANCELED
    status = Column(String(10), nullable=False, default="DRAFT")
    total_ht = Column(Amount, nullable=False, default=0)
    total_vat = Column(Amount, nullable=False, default=0)
    total_ttc = Column(Amount, nullable=False, default=0)
    paid_amount = Column(Amount, nullable=False, default=0)
    entry_id = Column(Integer, ForeignKey("acc_entries.id"), nullable=True)
    origin_id = Column(Integer, nullable=True)  # facture d'origine d'un avoir, devis d'une facture
    notes = Column(Text, nullable=True)
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    validated_by = Column(Integer, ForeignKey("users.id"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    tier = relationship("AccTier")
    lines = relationship("AccInvoiceLine", back_populates="invoice", cascade="all, delete-orphan",
                         order_by="AccInvoiceLine.id")


class AccInvoiceLine(Base):
    __tablename__ = "acc_invoice_lines"

    id = Column(Integer, primary_key=True)
    invoice_id = Column(Integer, ForeignKey("acc_invoices.id", ondelete="CASCADE"), nullable=False, index=True)
    label = Column(String(255), nullable=False)
    quantity = Column(Numeric(14, 3), nullable=False, default=1)
    unit_price = Column(Amount, nullable=False, default=0)
    account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    vat_rate = Column(Numeric(6, 3), nullable=False, default=0)
    cost_center_id = Column(Integer, ForeignKey("acc_cost_centers.id"), nullable=True)
    total_ht = Column(Amount, nullable=False, default=0)

    invoice = relationship("AccInvoice", back_populates="lines")
    account = relationship("AccAccount")


class AccTreasuryAccount(Base):
    __tablename__ = "acc_treasury_accounts"

    id = Column(Integer, primary_key=True)
    kind = Column(String(6), nullable=False)  # BANK | CASH
    label = Column(String(120), nullable=False)
    account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False, unique=True)
    journal_id = Column(Integer, ForeignKey("acc_journals.id"), nullable=False)
    bank_name = Column(String(120), nullable=True)
    iban = Column(String(40), nullable=True)
    is_active = Column(Boolean, nullable=False, default=True)

    account = relationship("AccAccount")
    journal = relationship("AccJournal")


class AccPayment(Base):
    """Opération de trésorerie : encaissement, décaissement, virement interne,
    acompte. À la validation, l'écriture est générée et la facture lettrée."""
    __tablename__ = "acc_payments"

    id = Column(Integer, primary_key=True)
    kind = Column(String(16), nullable=False)  # RECEIPT DISBURSEMENT TRANSFER ADVANCE_IN ADVANCE_OUT
    status = Column(String(10), nullable=False, default="DRAFT")  # DRAFT | VALIDATED
    payment_date = Column(Date, nullable=False)
    amount = Column(Amount, nullable=False)
    tier_id = Column(Integer, ForeignKey("acc_tiers.id"), nullable=True)
    invoice_id = Column(Integer, ForeignKey("acc_invoices.id"), nullable=True)
    treasury_account_id = Column(Integer, ForeignKey("acc_treasury_accounts.id"), nullable=False)
    to_treasury_account_id = Column(Integer, ForeignKey("acc_treasury_accounts.id"), nullable=True)
    method = Column(String(20), nullable=True)
    reference = Column(String(80), nullable=True)
    label = Column(String(255), nullable=True)
    entry_id = Column(Integer, ForeignKey("acc_entries.id"), nullable=True)
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    validated_by = Column(Integer, ForeignKey("users.id"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class AccAsset(Base):
    __tablename__ = "acc_assets"

    id = Column(Integer, primary_key=True)
    code = Column(String(30), nullable=False, unique=True)
    label = Column(String(160), nullable=False)
    acquisition_date = Column(Date, nullable=False)
    service_date = Column(Date, nullable=False)
    cost = Column(Amount, nullable=False)
    residual_value = Column(Amount, nullable=False, default=0)
    life_months = Column(Integer, nullable=False)
    asset_account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    depreciation_account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    expense_account_id = Column(Integer, ForeignKey("acc_accounts.id"), nullable=False)
    status = Column(String(10), nullable=False, default="ACTIVE")  # ACTIVE | DISPOSED
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    schedule = relationship("AccDepreciation", back_populates="asset", order_by="AccDepreciation.period_start",
                            cascade="all, delete-orphan")


class AccDepreciation(Base):
    """Une ligne du plan d'amortissement linéaire (un mois)."""
    __tablename__ = "acc_depreciations"
    __table_args__ = (UniqueConstraint("asset_id", "period_start", name="uq_acc_depreciation"),)

    id = Column(Integer, primary_key=True)
    asset_id = Column(Integer, ForeignKey("acc_assets.id", ondelete="CASCADE"), nullable=False, index=True)
    period_start = Column(Date, nullable=False)
    amount = Column(Amount, nullable=False)
    entry_id = Column(Integer, ForeignKey("acc_entries.id"), nullable=True)

    asset = relationship("AccAsset", back_populates="schedule")


class AccBankStatement(Base):
    __tablename__ = "acc_bank_statements"

    id = Column(Integer, primary_key=True)
    treasury_account_id = Column(Integer, ForeignKey("acc_treasury_accounts.id"), nullable=False, index=True)
    label = Column(String(160), nullable=False)
    imported_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    imported_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class AccBankLine(Base):
    __tablename__ = "acc_bank_lines"

    id = Column(Integer, primary_key=True)
    statement_id = Column(Integer, ForeignKey("acc_bank_statements.id", ondelete="CASCADE"), nullable=False, index=True)
    line_date = Column(Date, nullable=False)
    label = Column(String(255), nullable=False)
    #: Signé : positif = entrée d'argent sur le compte (débit comptable).
    amount = Column(Amount, nullable=False)
    reference = Column(String(80), nullable=True)
    matched_line_id = Column(Integer, ForeignKey("acc_entry_lines.id"), nullable=True, unique=True)
    matched_by = Column(Integer, ForeignKey("users.id"), nullable=True)
    matched_at = Column(DateTime, nullable=True)


class AccAttachment(Base):
    """Pièce justificative (fichier du stockage de médias) d'une écriture ou
    d'une facture."""
    __tablename__ = "acc_attachments"

    id = Column(Integer, primary_key=True)
    media_id = Column(Integer, ForeignKey("media_assets.id"), nullable=False, index=True)
    entry_id = Column(Integer, ForeignKey("acc_entries.id"), nullable=True, index=True)
    invoice_id = Column(Integer, ForeignKey("acc_invoices.id"), nullable=True, index=True)
    filename = Column(String(255), nullable=True)
    note = Column(String(255), nullable=True)
    created_by = Column(Integer, ForeignKey("users.id"), nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


# ── Garde-fous d'immutabilité ─────────────────────────────────────────────
#
# Même si une route oubliait la vérification, l'ORM refuse de modifier ou de
# supprimer une écriture validée (sauf lettrage / contre-écriture).

class ImmutableEntryError(Exception):
    pass


_ENTRY_MUTABLE_AFTER_VALIDATION = {"reversed_by_id"}
_LINE_MUTABLE_AFTER_VALIDATION = {"lettering_code", "lettered_at"}


def _changed(target, allowed: set) -> set:
    from sqlalchemy import inspect
    state = inspect(target)
    return {a.key for a in state.attrs if a.history.has_changes()} - allowed


@event.listens_for(AccEntry, "before_update")
def _entry_before_update(mapper, connection, target):
    from sqlalchemy import inspect
    hist = inspect(target).attrs.status.history
    was_validated = (hist.unchanged and hist.unchanged[0] == "VALIDATED") or (hist.deleted and hist.deleted[0] == "VALIDATED")
    if was_validated and _changed(target, _ENTRY_MUTABLE_AFTER_VALIDATION):
        raise ImmutableEntryError("Une écriture validée ne se modifie pas : elle se corrige par extourne.")


@event.listens_for(AccEntry, "before_delete")
def _entry_before_delete(mapper, connection, target):
    if target.status == "VALIDATED":
        raise ImmutableEntryError("Une écriture validée ne se supprime pas : elle se corrige par extourne.")


def _entry_status_of_line(connection, entry_id):
    from sqlalchemy import select
    return connection.execute(select(AccEntry.__table__.c.status).where(AccEntry.__table__.c.id == entry_id)).scalar()


@event.listens_for(AccEntryLine, "before_update")
def _line_before_update(mapper, connection, target):
    if _entry_status_of_line(connection, target.entry_id) == "VALIDATED" and _changed(target, _LINE_MUTABLE_AFTER_VALIDATION):
        raise ImmutableEntryError("Les lignes d'une écriture validée ne se modifient pas.")


@event.listens_for(AccEntryLine, "before_delete")
def _line_before_delete(mapper, connection, target):
    if _entry_status_of_line(connection, target.entry_id) == "VALIDATED":
        raise ImmutableEntryError("Les lignes d'une écriture validée ne se suppriment pas.")


@event.listens_for(AccEntryLine, "before_insert")
def _line_before_insert(mapper, connection, target):
    if target.entry_id is not None and _entry_status_of_line(connection, target.entry_id) == "VALIDATED":
        raise ImmutableEntryError("On n'ajoute pas de ligne à une écriture validée.")
