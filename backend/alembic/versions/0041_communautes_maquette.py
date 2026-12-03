"""Communautés conformes à la maquette (COM-1 à COM-25) : réglages de la
communauté, désactivation, demandes d'entrée et groupes proposés.

Revision ID: 0041_communautes_maquette
Revises: 0040_evenements_outils_chaines
"""
import sqlalchemy as sa
from alembic import op

revision = "0041_communautes_maquette"
down_revision = "0040_evenements_outils_chaines"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("communities") as batch:
        batch.add_column(sa.Column("join_approval", sa.Boolean(), nullable=False, server_default=sa.true()))
        batch.add_column(
            sa.Column("members_propose_groups", sa.Boolean(), nullable=False, server_default=sa.false())
        )
        batch.add_column(sa.Column("private_replies", sa.Boolean(), nullable=False, server_default=sa.true()))
        batch.add_column(sa.Column("deactivated_at", sa.DateTime(), nullable=True))

    op.create_table(
        "community_join_requests",
        sa.Column("id", sa.String(length=36), primary_key=True),
        sa.Column(
            "community_id", sa.Integer(), sa.ForeignKey("communities.id", ondelete="CASCADE"), nullable=False
        ),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("status", sa.String(length=12), nullable=False),
        sa.Column("decided_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("decided_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("community_id", "user_id", name="uq_community_join_request"),
    )
    op.create_index(
        "ix_community_join_requests_community_id", "community_join_requests", ["community_id"]
    )

    op.create_table(
        "community_group_proposals",
        sa.Column("id", sa.String(length=36), primary_key=True),
        sa.Column(
            "community_id", sa.Integer(), sa.ForeignKey("communities.id", ondelete="CASCADE"), nullable=False
        ),
        sa.Column("group_id", sa.Integer(), sa.ForeignKey("groups.id", ondelete="CASCADE"), nullable=False),
        sa.Column("proposed_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("status", sa.String(length=12), nullable=False),
        sa.Column("decided_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("decided_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("community_id", "group_id", name="uq_community_group_proposal"),
    )
    op.create_index(
        "ix_community_group_proposals_community_id", "community_group_proposals", ["community_id"]
    )


def downgrade() -> None:
    op.drop_index("ix_community_group_proposals_community_id", table_name="community_group_proposals")
    op.drop_table("community_group_proposals")
    op.drop_index("ix_community_join_requests_community_id", table_name="community_join_requests")
    op.drop_table("community_join_requests")
    with op.batch_alter_table("communities") as batch:
        batch.drop_column("deactivated_at")
        batch.drop_column("private_replies")
        batch.drop_column("members_propose_groups")
        batch.drop_column("join_approval")
