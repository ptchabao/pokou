"""Messagerie à l'échelle : ce qui lâchait quand le nombre de connexions monte.

- aucune connexion PostgreSQL retenue par un WebSocket inactif (B2) ;
- une identité par PROCESSUS, pas par pod (B1) ;
- purge par lots des évènements de synchronisation ;
- pagination par curseur de l'historique ;
- limite de débit avec un client Redis asynchrone ;
- index et clé 64 bits déclarés sur les modèles.
"""
import os
import re
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi import FastAPI
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import QueuePool

from app.core import instance
from app.core.database import Base, get_db
from app.main import app
from app.models import DirectMessage, GroupMessage
from app.models.sync import SyncEvent
from app.services.auth import otp_service
from app.services.messaging.sync_purge import purge_old_sync_events

DB_FILE = "./test_messagerie_echelle.db"

# Un pool VOLONTAIREMENT minuscule : si un WebSocket gardait une connexion,
# le troisième ne pourrait plus ouvrir de session (timeout) — c'est le défaut
# de production (5+5 connexions par worker) en miniature.
engine = create_engine(
    f"sqlite:///{DB_FILE}",
    connect_args={"check_same_thread": False},
    poolclass=QueuePool,
    pool_size=2,
    max_overflow=0,
    pool_timeout=2,
)
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client():
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = override_get_db
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)
    engine.dispose()
    if os.path.exists(DB_FILE):
        os.remove(DB_FILE)


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as mock_send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", mock_send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"], body["access_token"]


# ── B2 : aucune connexion retenue par un WebSocket ───────────────────────────


def test_des_websockets_inactifs_ne_retiennent_aucune_connexion(client):
    users = [_signup(client, f"+2289300000{i}") for i in range(5)]
    headers_0 = users[0][0]

    sockets = []
    try:
        # Cinq sockets ouvertes pour un pool de DEUX connexions.
        for _, _, token in users:
            ctx = client.websocket_connect(f"/api/v1/ws?token={token}")
            sockets.append((ctx, ctx.__enter__()))

        assert engine.pool.checkedout() == 0
        # Et l'API HTTP répond toujours, sockets ouvertes.
        for _ in range(4):
            assert client.get("/api/v1/contacts", headers=headers_0).status_code == 200
        assert engine.pool.checkedout() == 0

        # Une trame (ping) ne rouvre rien non plus.
        sockets[0][1].send_json({"type": "ping"})
        assert sockets[0][1].receive_json() == {"type": "pong"}
        assert engine.pool.checkedout() == 0
    finally:
        for ctx, _ in sockets:
            ctx.__exit__(None, None, None)
    assert engine.pool.checkedout() == 0


def test_la_reconnexion_avec_messages_en_attente_rend_aussi_sa_connexion(client):
    headers_a, _, _ = _signup(client, "+22893100001")
    headers_b, user_id_b, token_b = _signup(client, "+22893100002")
    client.post("/api/v1/contacts", json={"phone": "+22893100002", "display_name": "Bob"}, headers=headers_a)
    client.post("/api/v1/contacts", json={"phone": "+22893100001", "display_name": "Alice"}, headers=headers_b)
    sent = client.post("/api/v1/messages", json={"recipient_id": user_id_b, "content": "coucou"}, headers=headers_a)
    assert sent.status_code == 200, sent.text
    assert sent.json()["status"] == "SENT"

    with client.websocket_connect(f"/api/v1/ws?token={token_b}"):
        assert engine.pool.checkedout() == 0

    with TestingSessionLocal() as db:
        message = db.query(DirectMessage).one()
        assert message.status.value == "DELIVERED"  # l'accusé de reconnexion a bien été validé


# ── B1 : une identité par processus ──────────────────────────────────────────


def test_deux_workers_d_un_meme_pod_ont_des_identites_distinctes(monkeypatch):
    from app.services.messaging.ws_registry import WsRegistry

    monkeypatch.setenv("POKOU_INSTANCE_ID", "pokou-api-7d9f")
    monkeypatch.setattr(instance, "_cached", None)
    monkeypatch.setattr(instance.os, "getpid", lambda: 111)
    worker_1 = WsRegistry().instance_id
    assert WsRegistry().instance_id == worker_1  # stable dans un même processus

    monkeypatch.setattr(instance.os, "getpid", lambda: 222)  # l'autre worker du pod
    worker_2 = WsRegistry().instance_id

    assert worker_1 != worker_2
    assert worker_1.startswith("pokou-api-7d9f-111-")
    assert worker_2.startswith("pokou-api-7d9f-222-")


def test_le_scheduler_et_le_registre_partagent_l_identite_du_processus():
    from app.core.scheduler import Scheduler
    from app.services.messaging.ws_registry import WsRegistry

    assert Scheduler()._owner == WsRegistry().instance_id == instance.process_instance_id()


# ── Purge des évènements de synchronisation ──────────────────────────────────


def test_la_cle_des_evenements_de_synchronisation_est_64_bits():
    from sqlalchemy.dialects import postgresql, sqlite

    colonne = SyncEvent.__table__.c.id
    assert colonne.type.compile(dialect=postgresql.dialect()) == "BIGINT"
    # SQLite : INTEGER nu, seul à s'auto-incrémenter.
    assert colonne.type.compile(dialect=sqlite.dialect()) == "INTEGER"


def test_la_purge_supprime_les_vieux_evenements_par_lots(client):
    now = datetime.utcnow()
    with TestingSessionLocal() as db:
        from app.models import User

        user = User(phone="+22893200001", is_active=True)
        db.add(user)
        db.commit()
        for jours in (45, 40, 31, 29, 1, 0):
            db.add(
                SyncEvent(
                    user_id=user.id,
                    event_type="message:new",
                    payload={},
                    created_at=now - timedelta(days=jours, minutes=1),
                )
            )
        db.commit()

        # Lots de 2 : trois passages nécessaires pour les trois vieux.
        assert purge_old_sync_events(db, batch_size=2) == 3
        restants = sorted(
            (now - e.created_at).days for e in db.query(SyncEvent).all()
        )
        assert restants == [0, 1, 29]
        # Idempotent.
        assert purge_old_sync_events(db, batch_size=2) == 0


def test_l_ordonnanceur_lance_la_purge_des_evenements(monkeypatch):
    import asyncio

    from app.core.scheduler import Scheduler

    appels = []
    scheduler = Scheduler()
    monkeypatch.setattr(scheduler, "_purge_sync_events", lambda: appels.append(1) or 7)

    async def scenario():
        async def pas_de_sommeil(_seconds):
            if appels:
                scheduler.stop_event.set()

        monkeypatch.setattr(scheduler, "_sleep_interval", pas_de_sommeil)
        await asyncio.wait_for(scheduler._sync_events_purge_loop(), timeout=5)

    asyncio.run(scenario())
    assert appels == [1]


# ── Pagination par curseur ───────────────────────────────────────────────────


def test_historique_direct_par_curseur_sans_comptage(client):
    headers_a, user_id_a, _ = _signup(client, "+22893300001")
    headers_b, user_id_b, _ = _signup(client, "+22893300002")
    client.post("/api/v1/contacts", json={"phone": "+22893300002", "display_name": "Bob"}, headers=headers_a)
    client.post("/api/v1/contacts", json={"phone": "+22893300001", "display_name": "Alice"}, headers=headers_b)
    with TestingSessionLocal() as db:
        base = datetime.utcnow() - timedelta(hours=1)
        for i in range(7):
            db.add(
                DirectMessage(
                    sender_id=user_id_a if i % 2 == 0 else user_id_b,
                    recipient_id=user_id_b if i % 2 == 0 else user_id_a,
                    content=f"m{i}",
                    created_at=base + timedelta(minutes=i),
                )
            )
        db.commit()

    # Ancien mode : `skip` et `total` inchangés.
    ancien = client.get(f"/api/v1/messages/{user_id_b}?skip=0&limit=3", headers=headers_a).json()
    assert ancien["total"] == 7
    assert [m["content"] for m in ancien["items"]] == ["m4", "m5", "m6"]
    assert ancien["has_more"] is True
    assert "pins" in ancien and "keeps_expired" in ancien

    # Curseur : on part du plus ancien reçu.
    curseur = ancien["items"][0]["created_at"]
    page = client.get(
        f"/api/v1/messages/{user_id_b}", params={"limit": 3, "before": curseur}, headers=headers_a
    ).json()
    assert [m["content"] for m in page["items"]] == ["m1", "m2", "m3"]
    assert page["total"] is None
    assert page["has_more"] is True
    assert page["pins"] is None

    derniere = client.get(
        f"/api/v1/messages/{user_id_b}",
        params={"limit": 3, "before": page["items"][0]["created_at"]},
        headers=headers_a,
    ).json()
    assert [m["content"] for m in derniere["items"]] == ["m0"]
    assert derniere["has_more"] is False


# ── Limite de débit : client Redis asynchrone ────────────────────────────────


def test_la_limite_de_debit_utilise_un_client_redis_asynchrone(monkeypatch):
    import redis.asyncio as aioredis

    from app.middleware import rate_limit
    from app.middleware.rate_limit import RateLimitMiddleware

    class FakeAsyncRedis:
        def __init__(self):
            self.counts: dict[str, int] = {}
            self.expires: dict[str, int] = {}

        async def ping(self):
            return True

        async def incr(self, key):
            self.counts[key] = self.counts.get(key, 0) + 1
            return self.counts[key]

        async def expire(self, key, ttl):
            self.expires[key] = ttl

    fake = FakeAsyncRedis()
    monkeypatch.setattr(aioredis, "from_url", lambda *a, **k: fake)
    monkeypatch.setitem(rate_limit.__dict__, "DEFAULT_LIMIT", 3)

    api = FastAPI()
    api.add_middleware(RateLimitMiddleware)

    @api.get("/api/v1/conversations")
    async def ordinaire():
        return {"ok": True}

    http = TestClient(api)
    headers = {"x-forwarded-for": "10.77.0.1"}
    statuts = [http.get("/api/v1/conversations", headers=headers).status_code for _ in range(5)]

    assert statuts == [200, 200, 200, 429, 429]
    assert len(fake.counts) == 1  # le compteur vit dans (le faux) Redis
    assert list(fake.expires.values()) == [rate_limit.WINDOW_SECONDS * 2]


# ── Index déclarés ───────────────────────────────────────────────────────────


def test_les_index_d_historique_sont_declares():
    direct = {i.name: [c.name for c in i.columns] for i in DirectMessage.__table__.indexes}
    assert direct["ix_direct_messages_pair_created"] == ["sender_id", "recipient_id", "created_at"]
    assert direct["ix_direct_messages_pair_rev_created"] == ["recipient_id", "sender_id", "created_at"]
    groupe = {i.name: [c.name for c in i.columns] for i in GroupMessage.__table__.indexes}
    assert groupe["ix_group_messages_group_created"] == ["group_id", "created_at"]
