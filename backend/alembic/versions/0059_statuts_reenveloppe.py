"""Ré-enveloppe des statuts sk1 pour un contact qui a changé de téléphone.

- `status_rewrap_requests` : une demande par (statut, destinataire), liée à
  la clé d'identité PUBLIQUE du destinataire au moment de la demande. Elle
  disparaît avec le statut (suppression ou purge à l'expiration). La nouvelle
  enveloppe déposée par l'auteur remplace l'ancienne dans
  `status_recipients` : aucune colonne de chiffré ici.

Revision ID: 0059_statuts_reenveloppe
Revises: 0058_fusion_maquette_21dec
"""
import sqlalchemy as sa
from alembic import op

revision = "0059_statuts_reenveloppe"
down_revision = "0058_fusion_maquette_21dec"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "status_rewrap_requests",
        sa.Column("id", sa.String(length=36), primary_key=True),
        sa.Column(
            "status_id",
            sa.String(length=36),
            sa.ForeignKey("statuses.id", ondelete="CASCADE"),
            nullable=False,
        ),
        sa.Column("requester_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("author_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("identity_key", sa.String(length=64), nullable=False),
        sa.Column("state", sa.String(length=12), nullable=False, server_default="PENDING"),
        sa.Column("expires_at", sa.DateTime(), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("status_id", "requester_id", name="uq_status_rewrap_status_requester"),
    )
    op.create_index("ix_status_rewrap_requests_status_id", "status_rewrap_requests", ["status_id"])
    op.create_index("ix_status_rewrap_requests_requester_id", "status_rewrap_requests", ["requester_id"])
    op.create_index("ix_status_rewrap_requests_author_id", "status_rewrap_requests", ["author_id"])
    op.create_index("ix_status_rewrap_requests_state", "status_rewrap_requests", ["state"])
    op.create_index("ix_status_rewrap_requests_expires_at", "status_rewrap_requests", ["expires_at"])


def downgrade() -> None:
    op.drop_index("ix_status_rewrap_requests_expires_at", table_name="status_rewrap_requests")
    op.drop_index("ix_status_rewrap_requests_state", table_name="status_rewrap_requests")
    op.drop_index("ix_status_rewrap_requests_author_id", table_name="status_rewrap_requests")
    op.drop_index("ix_status_rewrap_requests_requester_id", table_name="status_rewrap_requests")
    op.drop_index("ix_status_rewrap_requests_status_id", table_name="status_rewrap_requests")
    op.drop_table("status_rewrap_requests")
