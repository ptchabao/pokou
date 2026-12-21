"""Comptabilité SYSCOHADA révisé : plan comptable, exercices, périodes,
journaux, écritures en partie double, tiers, factures, règlements,
immobilisations, rapprochement bancaire, pièces justificatives. Charge le
plan comptable, les journaux, les devises et la TVA par défaut (idempotent),
et donne les permissions accounting.* au rôle ADMIN s'il a une ligne en base.

Revision ID: 0047_comptabilite
Revises: 0045_fusion_phase1
"""
import sqlalchemy as sa
from alembic import op

revision = "0047_comptabilite"
down_revision = "0045_fusion_phase1"
branch_labels = None
depends_on = None

PERMS = ["accounting.view", "accounting.entry", "accounting.validate", "accounting.close", "accounting.settings"]


def upgrade() -> None:
    op.create_table('acc_accounts',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('code', sa.String(length=12), nullable=False),
    sa.Column('label', sa.String(length=200), nullable=False),
    sa.Column('class_no', sa.Integer(), nullable=False),
    sa.Column('is_header', sa.Boolean(), nullable=False),
    sa.Column('is_collective', sa.Boolean(), nullable=False),
    sa.Column('is_system', sa.Boolean(), nullable=False),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.PrimaryKeyConstraint('id')
    )
    with op.batch_alter_table('acc_accounts', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_accounts_class_no'), ['class_no'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_accounts_code'), ['code'], unique=True)
    op.create_table('acc_cost_centers',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('code', sa.String(length=20), nullable=False),
    sa.Column('label', sa.String(length=120), nullable=False),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('code')
    )
    op.create_table('acc_currencies',
    sa.Column('code', sa.String(length=3), nullable=False),
    sa.Column('label', sa.String(length=60), nullable=False),
    sa.Column('decimals', sa.Integer(), nullable=False),
    sa.Column('is_base', sa.Boolean(), nullable=False),
    sa.PrimaryKeyConstraint('code')
    )
    op.create_table('acc_journals',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('code', sa.String(length=6), nullable=False),
    sa.Column('label', sa.String(length=80), nullable=False),
    sa.Column('kind', sa.String(length=4), nullable=False),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('code')
    )
    op.create_table('acc_settings',
    sa.Column('key', sa.String(length=60), nullable=False),
    sa.Column('value', sa.JSON(), nullable=True),
    sa.PrimaryKeyConstraint('key')
    )
    op.create_table('acc_vat_rates',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('country', sa.String(length=2), nullable=True),
    sa.Column('label', sa.String(length=80), nullable=False),
    sa.Column('rate', sa.Numeric(precision=6, scale=3), nullable=False),
    sa.Column('is_default', sa.Boolean(), nullable=False),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_table('acc_rates',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('currency', sa.String(length=3), nullable=False),
    sa.Column('rate_date', sa.Date(), nullable=False),
    sa.Column('rate', sa.Numeric(precision=18, scale=6), nullable=False),
    sa.ForeignKeyConstraint(['currency'], ['acc_currencies.code'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('currency', 'rate_date', name='uq_acc_rate')
    )
    op.create_table('acc_tiers',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('kind', sa.String(length=16), nullable=False),
    sa.Column('code', sa.String(length=24), nullable=False),
    sa.Column('name', sa.String(length=160), nullable=False),
    sa.Column('collective_account_id', sa.Integer(), nullable=False),
    sa.Column('email', sa.String(length=160), nullable=True),
    sa.Column('phone', sa.String(length=40), nullable=True),
    sa.Column('address', sa.String(length=255), nullable=True),
    sa.Column('tax_id', sa.String(length=60), nullable=True),
    sa.Column('payment_terms_days', sa.Integer(), nullable=False),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['collective_account_id'], ['acc_accounts.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('code')
    )
    with op.batch_alter_table('acc_tiers', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_tiers_kind'), ['kind'], unique=False)
    op.create_table('acc_treasury_accounts',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('kind', sa.String(length=6), nullable=False),
    sa.Column('label', sa.String(length=120), nullable=False),
    sa.Column('account_id', sa.Integer(), nullable=False),
    sa.Column('journal_id', sa.Integer(), nullable=False),
    sa.Column('bank_name', sa.String(length=120), nullable=True),
    sa.Column('iban', sa.String(length=40), nullable=True),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.ForeignKeyConstraint(['account_id'], ['acc_accounts.id'], ),
    sa.ForeignKeyConstraint(['journal_id'], ['acc_journals.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('account_id')
    )
    op.create_table('acc_assets',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('code', sa.String(length=30), nullable=False),
    sa.Column('label', sa.String(length=160), nullable=False),
    sa.Column('acquisition_date', sa.Date(), nullable=False),
    sa.Column('service_date', sa.Date(), nullable=False),
    sa.Column('cost', sa.BigInteger(), nullable=False),
    sa.Column('residual_value', sa.BigInteger(), nullable=False),
    sa.Column('life_months', sa.Integer(), nullable=False),
    sa.Column('asset_account_id', sa.Integer(), nullable=False),
    sa.Column('depreciation_account_id', sa.Integer(), nullable=False),
    sa.Column('expense_account_id', sa.Integer(), nullable=False),
    sa.Column('status', sa.String(length=10), nullable=False),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['asset_account_id'], ['acc_accounts.id'], ),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['depreciation_account_id'], ['acc_accounts.id'], ),
    sa.ForeignKeyConstraint(['expense_account_id'], ['acc_accounts.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('code')
    )
    op.create_table('acc_bank_statements',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('treasury_account_id', sa.Integer(), nullable=False),
    sa.Column('label', sa.String(length=160), nullable=False),
    sa.Column('imported_by', sa.Integer(), nullable=False),
    sa.Column('imported_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['imported_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['treasury_account_id'], ['acc_treasury_accounts.id'], ),
    sa.PrimaryKeyConstraint('id')
    )
    with op.batch_alter_table('acc_bank_statements', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_bank_statements_treasury_account_id'), ['treasury_account_id'], unique=False)
    op.create_table('acc_fiscal_years',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('label', sa.String(length=40), nullable=False),
    sa.Column('start_date', sa.Date(), nullable=False),
    sa.Column('end_date', sa.Date(), nullable=False),
    sa.Column('status', sa.String(length=10), nullable=False),
    sa.Column('closed_at', sa.DateTime(), nullable=True),
    sa.Column('closed_by', sa.Integer(), nullable=True),
    sa.Column('closing_entry_id', sa.Integer(), nullable=True),
    sa.Column('opening_entry_id', sa.Integer(), nullable=True),
    sa.Column('result_amount', sa.BigInteger(), nullable=True),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['closed_by'], ['users.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('label')
    )
    op.create_table('acc_recurring',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('label', sa.String(length=160), nullable=False),
    sa.Column('journal_id', sa.Integer(), nullable=False),
    sa.Column('template', sa.JSON(), nullable=False),
    sa.Column('day_of_month', sa.Integer(), nullable=False),
    sa.Column('next_date', sa.Date(), nullable=False),
    sa.Column('end_date', sa.Date(), nullable=True),
    sa.Column('is_active', sa.Boolean(), nullable=False),
    sa.Column('last_run_at', sa.DateTime(), nullable=True),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['journal_id'], ['acc_journals.id'], ),
    sa.PrimaryKeyConstraint('id')
    )
    op.create_table('acc_periods',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('fiscal_year_id', sa.Integer(), nullable=False),
    sa.Column('label', sa.String(length=20), nullable=False),
    sa.Column('start_date', sa.Date(), nullable=False),
    sa.Column('end_date', sa.Date(), nullable=False),
    sa.Column('locked', sa.Boolean(), nullable=False),
    sa.Column('locked_at', sa.DateTime(), nullable=True),
    sa.Column('locked_by', sa.Integer(), nullable=True),
    sa.ForeignKeyConstraint(['fiscal_year_id'], ['acc_fiscal_years.id'], ),
    sa.ForeignKeyConstraint(['locked_by'], ['users.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('fiscal_year_id', 'start_date', name='uq_acc_period')
    )
    with op.batch_alter_table('acc_periods', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_periods_fiscal_year_id'), ['fiscal_year_id'], unique=False)
    op.create_table('acc_sequences',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('scope', sa.String(length=30), nullable=False),
    sa.Column('fiscal_year_id', sa.Integer(), nullable=False),
    sa.Column('last_number', sa.Integer(), nullable=False),
    sa.ForeignKeyConstraint(['fiscal_year_id'], ['acc_fiscal_years.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('scope', 'fiscal_year_id', name='uq_acc_sequence')
    )
    op.create_table('acc_entries',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('journal_id', sa.Integer(), nullable=False),
    sa.Column('fiscal_year_id', sa.Integer(), nullable=False),
    sa.Column('period_id', sa.Integer(), nullable=False),
    sa.Column('entry_date', sa.Date(), nullable=False),
    sa.Column('number', sa.String(length=40), nullable=True),
    sa.Column('reference', sa.String(length=80), nullable=True),
    sa.Column('label', sa.String(length=255), nullable=False),
    sa.Column('status', sa.String(length=10), nullable=False),
    sa.Column('source', sa.String(length=16), nullable=False),
    sa.Column('source_id', sa.Integer(), nullable=True),
    sa.Column('reverses_entry_id', sa.Integer(), nullable=True),
    sa.Column('reversed_by_id', sa.Integer(), nullable=True),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.Column('validated_by', sa.Integer(), nullable=True),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.Column('validated_at', sa.DateTime(), nullable=True),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['fiscal_year_id'], ['acc_fiscal_years.id'], ),
    sa.ForeignKeyConstraint(['journal_id'], ['acc_journals.id'], ),
    sa.ForeignKeyConstraint(['period_id'], ['acc_periods.id'], ),
    sa.ForeignKeyConstraint(['reverses_entry_id'], ['acc_entries.id'], ),
    sa.ForeignKeyConstraint(['validated_by'], ['users.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('number')
    )
    with op.batch_alter_table('acc_entries', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_entries_entry_date'), ['entry_date'], unique=False)
        batch_op.create_index('ix_acc_entries_fy_status', ['fiscal_year_id', 'status'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_entries_journal_id'), ['journal_id'], unique=False)
    op.create_table('acc_depreciations',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('asset_id', sa.Integer(), nullable=False),
    sa.Column('period_start', sa.Date(), nullable=False),
    sa.Column('amount', sa.BigInteger(), nullable=False),
    sa.Column('entry_id', sa.Integer(), nullable=True),
    sa.ForeignKeyConstraint(['asset_id'], ['acc_assets.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['entry_id'], ['acc_entries.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('asset_id', 'period_start', name='uq_acc_depreciation')
    )
    with op.batch_alter_table('acc_depreciations', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_depreciations_asset_id'), ['asset_id'], unique=False)
    op.create_table('acc_entry_lines',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('entry_id', sa.Integer(), nullable=False),
    sa.Column('line_no', sa.Integer(), nullable=False),
    sa.Column('account_id', sa.Integer(), nullable=False),
    sa.Column('tier_id', sa.Integer(), nullable=True),
    sa.Column('label', sa.String(length=255), nullable=True),
    sa.Column('debit', sa.BigInteger(), nullable=False),
    sa.Column('credit', sa.BigInteger(), nullable=False),
    sa.Column('due_date', sa.Date(), nullable=True),
    sa.Column('cost_center_id', sa.Integer(), nullable=True),
    sa.Column('lettering_code', sa.String(length=12), nullable=True),
    sa.Column('lettered_at', sa.DateTime(), nullable=True),
    sa.ForeignKeyConstraint(['account_id'], ['acc_accounts.id'], ),
    sa.ForeignKeyConstraint(['cost_center_id'], ['acc_cost_centers.id'], ),
    sa.ForeignKeyConstraint(['entry_id'], ['acc_entries.id'], ondelete='CASCADE'),
    sa.ForeignKeyConstraint(['tier_id'], ['acc_tiers.id'], ),
    sa.PrimaryKeyConstraint('id')
    )
    with op.batch_alter_table('acc_entry_lines', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_entry_lines_entry_id'), ['entry_id'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_entry_lines_lettering_code'), ['lettering_code'], unique=False)
        batch_op.create_index('ix_acc_lines_account_tier', ['account_id', 'tier_id'], unique=False)
    op.create_table('acc_invoices',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('kind', sa.String(length=16), nullable=False),
    sa.Column('number', sa.String(length=40), nullable=True),
    sa.Column('reference', sa.String(length=80), nullable=True),
    sa.Column('tier_id', sa.Integer(), nullable=False),
    sa.Column('invoice_date', sa.Date(), nullable=False),
    sa.Column('due_date', sa.Date(), nullable=True),
    sa.Column('status', sa.String(length=10), nullable=False),
    sa.Column('total_ht', sa.BigInteger(), nullable=False),
    sa.Column('total_vat', sa.BigInteger(), nullable=False),
    sa.Column('total_ttc', sa.BigInteger(), nullable=False),
    sa.Column('paid_amount', sa.BigInteger(), nullable=False),
    sa.Column('entry_id', sa.Integer(), nullable=True),
    sa.Column('origin_id', sa.Integer(), nullable=True),
    sa.Column('notes', sa.Text(), nullable=True),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.Column('validated_by', sa.Integer(), nullable=True),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['entry_id'], ['acc_entries.id'], ),
    sa.ForeignKeyConstraint(['tier_id'], ['acc_tiers.id'], ),
    sa.ForeignKeyConstraint(['validated_by'], ['users.id'], ),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('number')
    )
    with op.batch_alter_table('acc_invoices', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_invoices_kind'), ['kind'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_invoices_tier_id'), ['tier_id'], unique=False)
    op.create_table('acc_attachments',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('media_id', sa.Integer(), nullable=False),
    sa.Column('entry_id', sa.Integer(), nullable=True),
    sa.Column('invoice_id', sa.Integer(), nullable=True),
    sa.Column('filename', sa.String(length=255), nullable=True),
    sa.Column('note', sa.String(length=255), nullable=True),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['entry_id'], ['acc_entries.id'], ),
    sa.ForeignKeyConstraint(['invoice_id'], ['acc_invoices.id'], ),
    sa.ForeignKeyConstraint(['media_id'], ['media_assets.id'], ),
    sa.PrimaryKeyConstraint('id')
    )
    with op.batch_alter_table('acc_attachments', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_attachments_entry_id'), ['entry_id'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_attachments_invoice_id'), ['invoice_id'], unique=False)
        batch_op.create_index(batch_op.f('ix_acc_attachments_media_id'), ['media_id'], unique=False)
    op.create_table('acc_bank_lines',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('statement_id', sa.Integer(), nullable=False),
    sa.Column('line_date', sa.Date(), nullable=False),
    sa.Column('label', sa.String(length=255), nullable=False),
    sa.Column('amount', sa.BigInteger(), nullable=False),
    sa.Column('reference', sa.String(length=80), nullable=True),
    sa.Column('matched_line_id', sa.Integer(), nullable=True),
    sa.Column('matched_by', sa.Integer(), nullable=True),
    sa.Column('matched_at', sa.DateTime(), nullable=True),
    sa.ForeignKeyConstraint(['matched_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['matched_line_id'], ['acc_entry_lines.id'], ),
    sa.ForeignKeyConstraint(['statement_id'], ['acc_bank_statements.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id'),
    sa.UniqueConstraint('matched_line_id')
    )
    with op.batch_alter_table('acc_bank_lines', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_bank_lines_statement_id'), ['statement_id'], unique=False)
    op.create_table('acc_invoice_lines',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('invoice_id', sa.Integer(), nullable=False),
    sa.Column('label', sa.String(length=255), nullable=False),
    sa.Column('quantity', sa.Numeric(precision=14, scale=3), nullable=False),
    sa.Column('unit_price', sa.BigInteger(), nullable=False),
    sa.Column('account_id', sa.Integer(), nullable=False),
    sa.Column('vat_rate', sa.Numeric(precision=6, scale=3), nullable=False),
    sa.Column('cost_center_id', sa.Integer(), nullable=True),
    sa.Column('total_ht', sa.BigInteger(), nullable=False),
    sa.ForeignKeyConstraint(['account_id'], ['acc_accounts.id'], ),
    sa.ForeignKeyConstraint(['cost_center_id'], ['acc_cost_centers.id'], ),
    sa.ForeignKeyConstraint(['invoice_id'], ['acc_invoices.id'], ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id')
    )
    with op.batch_alter_table('acc_invoice_lines', schema=None) as batch_op:
        batch_op.create_index(batch_op.f('ix_acc_invoice_lines_invoice_id'), ['invoice_id'], unique=False)
    op.create_table('acc_payments',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('kind', sa.String(length=16), nullable=False),
    sa.Column('status', sa.String(length=10), nullable=False),
    sa.Column('payment_date', sa.Date(), nullable=False),
    sa.Column('amount', sa.BigInteger(), nullable=False),
    sa.Column('tier_id', sa.Integer(), nullable=True),
    sa.Column('invoice_id', sa.Integer(), nullable=True),
    sa.Column('treasury_account_id', sa.Integer(), nullable=False),
    sa.Column('to_treasury_account_id', sa.Integer(), nullable=True),
    sa.Column('method', sa.String(length=20), nullable=True),
    sa.Column('reference', sa.String(length=80), nullable=True),
    sa.Column('label', sa.String(length=255), nullable=True),
    sa.Column('entry_id', sa.Integer(), nullable=True),
    sa.Column('created_by', sa.Integer(), nullable=False),
    sa.Column('validated_by', sa.Integer(), nullable=True),
    sa.Column('created_at', sa.DateTime(), nullable=False),
    sa.ForeignKeyConstraint(['created_by'], ['users.id'], ),
    sa.ForeignKeyConstraint(['entry_id'], ['acc_entries.id'], ),
    sa.ForeignKeyConstraint(['invoice_id'], ['acc_invoices.id'], ),
    sa.ForeignKeyConstraint(['tier_id'], ['acc_tiers.id'], ),
    sa.ForeignKeyConstraint(['to_treasury_account_id'], ['acc_treasury_accounts.id'], ),
    sa.ForeignKeyConstraint(['treasury_account_id'], ['acc_treasury_accounts.id'], ),
    sa.ForeignKeyConstraint(['validated_by'], ['users.id'], ),
    sa.PrimaryKeyConstraint('id')
    )
    from app.services.accounting.chart import seed_reference
    seed_reference(op.get_bind())
    _grant_admin(add=True)


def _grant_admin(add: bool) -> None:
    import json
    bind = op.get_bind()
    if not sa.inspect(bind).has_table("admin_roles"):
        return
    roles = sa.table("admin_roles", sa.column("key", sa.String), sa.column("permissions", sa.JSON))
    row = bind.execute(sa.select(roles.c.permissions).where(roles.c.key == "ADMIN")).first()
    if row is None:
        return
    current = row[0] if isinstance(row[0], list) else json.loads(row[0] or "[]")
    new = sorted(set(current) | set(PERMS)) if add else [p for p in current if p not in PERMS]
    bind.execute(roles.update().where(roles.c.key == "ADMIN").values(permissions=new))


def downgrade() -> None:
    _grant_admin(add=False)
    op.drop_table('acc_payments')
    op.drop_table('acc_invoice_lines')
    op.drop_table('acc_bank_lines')
    op.drop_table('acc_attachments')
    op.drop_table('acc_invoices')
    op.drop_table('acc_entry_lines')
    op.drop_table('acc_depreciations')
    op.drop_table('acc_entries')
    op.drop_table('acc_sequences')
    op.drop_table('acc_periods')
    op.drop_table('acc_recurring')
    op.drop_table('acc_fiscal_years')
    op.drop_table('acc_bank_statements')
    op.drop_table('acc_assets')
    op.drop_table('acc_treasury_accounts')
    op.drop_table('acc_tiers')
    op.drop_table('acc_rates')
    op.drop_table('acc_vat_rates')
    op.drop_table('acc_settings')
    op.drop_table('acc_journals')
    op.drop_table('acc_currencies')
    op.drop_table('acc_cost_centers')
    op.drop_table('acc_accounts')
