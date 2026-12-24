"""Honam : dossier à reprendre (HON-59, HON-60). Le support revoit chaque
pièce d'un dossier coursier ou pharmacie à part (validée, refusée avec un
motif, ou document demandé) ; le dossier reste ouvert 30 jours.

- table `honam_dossier_items` : une ligne par pièce ;
- `honam_couriers` : résumé du dossier à reprendre et échéance de la
  nouvelle vérification (48 h) ;
- `honam_pharmacy_applications` : résumé du dossier à reprendre.

Revision ID: 0049_dossier_a_reprendre
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0049_dossier_a_reprendre"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "honam_dossier_items",
        sa.Column("id", sa.Integer(), nullable=False),
        sa.Column("subject_type", sa.String(length=10), nullable=False),
        sa.Column("subject_id", sa.Integer(), nullable=False),
        sa.Column("code", sa.String(length=24), nullable=False),
        sa.Column("state", sa.String(length=10), nullable=False),
        sa.Column("requested", sa.Boolean(), nullable=False),
        sa.Column("reason_code", sa.String(length=16), nullable=True),
        sa.Column("message", sa.String(length=500), nullable=True),
        sa.Column("request_reason", sa.String(length=255), nullable=True),
        sa.Column("media_id", sa.Integer(), nullable=True),
        sa.Column("media_back_id", sa.Integer(), nullable=True),
        sa.Column("doc_type", sa.String(length=10), nullable=True),
        sa.Column("valid_until", sa.Date(), nullable=True),
        sa.Column("holder_name", sa.String(length=120), nullable=True),
        sa.Column("decided_at", sa.DateTime(), nullable=True),
        sa.Column("purge_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.ForeignKeyConstraint(["media_id"], ["media_assets.id"], ondelete="SET NULL"),
        sa.ForeignKeyConstraint(["media_back_id"], ["media_assets.id"], ondelete="SET NULL"),
        sa.PrimaryKeyConstraint("id"),
        sa.UniqueConstraint("subject_type", "subject_id", "code", name="uq_honam_dossier_item"),
    )
    with op.batch_alter_table("honam_dossier_items", schema=None) as batch_op:
        batch_op.create_index(batch_op.f("ix_honam_dossier_items_id"), ["id"], unique=False)
        batch_op.create_index(batch_op.f("ix_honam_dossier_items_subject_id"), ["subject_id"], unique=False)

    with op.batch_alter_table("honam_couriers", schema=None) as batch_op:
        batch_op.add_column(sa.Column("resume_requested_at", sa.DateTime(), nullable=True))
        batch_op.add_column(sa.Column("resume_due_at", sa.DateTime(), nullable=True))
        batch_op.add_column(sa.Column("resume_message", sa.String(length=500), nullable=True))
        batch_op.add_column(sa.Column("review_due_at", sa.DateTime(), nullable=True))

    with op.batch_alter_table("honam_pharmacy_applications", schema=None) as batch_op:
        batch_op.add_column(sa.Column("resume_requested_at", sa.DateTime(), nullable=True))
        batch_op.add_column(sa.Column("resume_due_at", sa.DateTime(), nullable=True))
        batch_op.add_column(sa.Column("resume_message", sa.String(length=500), nullable=True))


def downgrade() -> None:
    with op.batch_alter_table("honam_pharmacy_applications", schema=None) as batch_op:
        batch_op.drop_column("resume_message")
        batch_op.drop_column("resume_due_at")
        batch_op.drop_column("resume_requested_at")

    with op.batch_alter_table("honam_couriers", schema=None) as batch_op:
        batch_op.drop_column("review_due_at")
        batch_op.drop_column("resume_message")
        batch_op.drop_column("resume_due_at")
        batch_op.drop_column("resume_requested_at")

    with op.batch_alter_table("honam_dossier_items", schema=None) as batch_op:
        batch_op.drop_index(batch_op.f("ix_honam_dossier_items_subject_id"))
        batch_op.drop_index(batch_op.f("ix_honam_dossier_items_id"))
    op.drop_table("honam_dossier_items")
