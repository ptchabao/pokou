"""Messagerie à l'échelle : index d'historique, clé 64 bits des évènements de
synchronisation et index servant leur purge.

Revision ID: 0042_messagerie_echelle
Revises: 0041_communautes_maquette
"""
import sqlalchemy as sa
from alembic import op

revision = "0042_messagerie_echelle"
down_revision = "0041_communautes_maquette"
branch_labels = None
depends_on = None


def upgrade() -> None:
    bind = op.get_bind()
    if bind.dialect.name == "postgresql":
        # SQLite (tests) : INTEGER PRIMARY KEY est déjà un entier 64 bits
        # (rowid) ; le reconstruire en BIGINT lui ferait perdre l'auto-
        # incrément, donc rien à faire. PostgreSQL : la colonne ET sa séquence
        # (créée « AS integer » par SERIAL) doivent passer en 64 bits.
        op.execute("ALTER TABLE sync_events ALTER COLUMN id TYPE BIGINT")
        op.execute(
            "DO $$ DECLARE seq text := pg_get_serial_sequence('sync_events', 'id'); "
            "BEGIN IF seq IS NOT NULL THEN EXECUTE 'ALTER SEQUENCE ' || seq || ' AS BIGINT'; END IF; END $$"
        )

    op.create_index("ix_sync_events_created_at", "sync_events", ["created_at"])
    # Les deux sens d'une conversation : voir DirectMessage.__table_args__.
    op.create_index(
        "ix_direct_messages_pair_created", "direct_messages", ["sender_id", "recipient_id", "created_at"]
    )
    op.create_index(
        "ix_direct_messages_pair_rev_created", "direct_messages", ["recipient_id", "sender_id", "created_at"]
    )
    op.create_index("ix_group_messages_group_created", "group_messages", ["group_id", "created_at"])


def downgrade() -> None:
    op.drop_index("ix_group_messages_group_created", table_name="group_messages")
    op.drop_index("ix_direct_messages_pair_rev_created", table_name="direct_messages")
    op.drop_index("ix_direct_messages_pair_created", table_name="direct_messages")
    op.drop_index("ix_sync_events_created_at", table_name="sync_events")
    # La colonne reste en BIGINT : la ramener à 32 bits échouerait dès qu'un
    # identifiant dépasse 2,1 milliard, et ne rend aucun service.
