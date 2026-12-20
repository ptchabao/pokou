"""Accusés de groupe (remis / lu par lot, statut agrégé, « Infos du message »),
lecture par lot à deux, et présence poussée (`presence:watch`).

Les messages de groupe sont posés directement en base : ce qui est éprouvé ici
est la logique des accusés, pas l'envoi chiffré (voir test_groups.py).
"""
import re
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import DirectMessage, Group, GroupMember, GroupMessage, MessageStatus, MessageType, User
from app.services.auth import otp_service
from app.services.messaging import presence_watch

TEST_DATABASE_URL = "sqlite:///./test_pokou_group_receipts.db"

engine = create_engine(TEST_DATABASE_URL, connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base.metadata.create_all(bind=engine)


def override_get_db():
    try:
        db = TestingSessionLocal()
        yield db
    finally:
        db.close()


@pytest.fixture(scope="function")
def client(monkeypatch):
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = override_get_db
    # La transition de présence ouvre sa propre session : même base de test.
    monkeypatch.setattr(presence_watch, "_open_session", TestingSessionLocal)
    presence_watch._mem_watching.clear()
    presence_watch._mem_watchers.clear()
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as mock_send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", mock_send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"], body["access_token"]


def _ws(client, token):
    return client.websocket_connect(f"/api/v1/ws?token={token}")


def _make_group(owner_id, member_ids):
    db = TestingSessionLocal()
    try:
        group = Group(name="Équipe", created_by=owner_id)
        db.add(group)
        db.flush()
        long_ago = datetime.utcnow() - timedelta(days=1)
        db.add(GroupMember(group_id=group.id, user_id=owner_id, role="OWNER", joined_at=long_ago))
        for uid in member_ids:
            db.add(GroupMember(group_id=group.id, user_id=uid, role="MEMBER", joined_at=long_ago))
        db.commit()
        return group.id
    finally:
        db.close()


def _post_message(group_id, sender_id, minutes_ago=0):
    db = TestingSessionLocal()
    try:
        message = GroupMessage(
            group_id=group_id,
            sender_id=sender_id,
            message_type=MessageType.TEXT,
            ciphertext="x",
            encryption="test",
            created_at=datetime.utcnow() - timedelta(minutes=minutes_ago),
        )
        db.add(message)
        db.commit()
        return message.id
    finally:
        db.close()


def _status(client, headers, group_id, message_id):
    items = client.get(f"/api/v1/groups/{group_id}/receipts/summary", headers=headers).json()["items"]
    return {i["message_id"]: i["status"] for i in items}[message_id]


def _set_receipts(client, headers, enabled):
    response = client.put("/api/v1/account-privacy/read-receipts", json={"enabled": enabled}, headers=headers)
    assert response.status_code == 200, response.text


def _trio(client):
    ha, a, ta = _signup(client, "+22893100001")
    hb, b, tb = _signup(client, "+22893100002")
    hc, c, tc = _signup(client, "+22893100003")
    group_id = _make_group(a, [b, c])
    return (ha, a, ta), (hb, b, tb), (hc, c, tc), group_id


# ─── Accusés de groupe ────────────────────────────────────────────────────────

def test_aggregate_goes_sent_delivered_read_only_when_everyone_did(client):
    (ha, a, ta), (hb, b, _), (hc, c, _), gid = _trio(client)
    mid = _post_message(gid, a, minutes_ago=5)
    assert _status(client, ha, gid, mid) == "sent"

    client.post(f"/api/v1/groups/{gid}/receipts/delivered", json={"up_to_message_id": mid}, headers=hb)
    assert _status(client, ha, gid, mid) == "sent"  # Carole n'a rien reçu
    client.post(f"/api/v1/groups/{gid}/receipts/delivered", json={"message_ids": [mid]}, headers=hc)
    assert _status(client, ha, gid, mid) == "delivered"

    client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": mid}, headers=hb)
    assert _status(client, ha, gid, mid) == "delivered"
    client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": mid}, headers=hc)
    assert _status(client, ha, gid, mid) == "read"


def test_read_up_to_covers_earlier_messages_and_never_goes_back(client):
    (ha, a, _), (hb, _, _), (hc, _, _), gid = _trio(client)
    old = _post_message(gid, a, minutes_ago=10)
    new = _post_message(gid, a, minutes_ago=1)
    for headers in (hb, hc):
        client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": new}, headers=headers)
    assert _status(client, ha, gid, old) == "read"
    assert _status(client, ha, gid, new) == "read"

    # Un lot en retard sur l'ancien message ne défait rien.
    response = client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": old}, headers=hb)
    assert response.json()["advanced"] == 0
    assert _status(client, ha, gid, new) == "read"


def test_sender_gets_one_event_per_aggregate_change(client):
    (ha, a, ta), (hb, _, _), (hc, _, _), gid = _trio(client)
    m1 = _post_message(gid, a, minutes_ago=3)
    m2 = _post_message(gid, a, minutes_ago=2)
    with _ws(client, ta) as ws:
        # Bob seul : l'agrégat ne bouge pas, aucun événement.
        client.post(f"/api/v1/groups/{gid}/receipts/delivered", json={"up_to_message_id": m2}, headers=hb)
        ws.send_json({"type": "ping"})
        assert ws.receive_json()["type"] == "pong"

        # Carole complète : UN événement qui porte les deux messages.
        client.post(f"/api/v1/groups/{gid}/receipts/delivered", json={"up_to_message_id": m2}, headers=hc)
        event = ws.receive_json()
        assert event["type"] == "group:receipts"
        assert event["group_id"] == gid
        assert {u["message_id"]: u["status"] for u in event["updates"]} == {
            m1: "delivered",
            m2: "delivered",
        }


def test_member_without_read_receipts_is_excluded_from_read_and_never_revealed(client):
    (ha, a, _), (hb, b, _), (hc, c, _), gid = _trio(client)
    mid = _post_message(gid, a, minutes_ago=2)
    _set_receipts(client, hc, False)

    for headers in (hb, hc):
        client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": mid}, headers=headers)

    # Seule Bob compte : « lu par tous » = tous ceux dont l'accusé est échangeable.
    assert _status(client, ha, gid, mid) == "read"
    info = client.get(f"/api/v1/groups/{gid}/messages/{mid}/info", headers=ha).json()
    by_user = {m["user_id"]: m for m in info["members"]}
    assert by_user[b]["read_at"] is not None
    assert by_user[c]["read_at"] is None  # la lecture de Carole n'est pas servie
    assert by_user[c]["delivered_at"] is not None  # la remise, elle, l'est toujours


def test_nobody_eligible_means_never_read(client):
    (ha, a, _), (hb, _, _), (hc, _, _), gid = _trio(client)
    mid = _post_message(gid, a, minutes_ago=2)
    _set_receipts(client, ha, False)  # l'expéditeur lui-même a coupé

    for headers in (hb, hc):
        client.post(f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": mid}, headers=headers)
    assert _status(client, ha, gid, mid) == "delivered"


def test_message_info_is_reserved_to_the_sender_members(client):
    (ha, a, _), (hb, _, _), _, gid = _trio(client)
    mid = _post_message(gid, a, minutes_ago=1)
    assert client.get(f"/api/v1/groups/{gid}/messages/{mid}/info", headers=hb).status_code == 403
    assert client.get(f"/api/v1/groups/{gid}/messages/{mid}/info", headers=ha).status_code == 200
    hx, _, _ = _signup(client, "+22893100099")
    assert client.get(f"/api/v1/groups/{gid}/messages/{mid}/info", headers=hx).status_code == 403
    assert (
        client.post(
            f"/api/v1/groups/{gid}/receipts/read", json={"up_to_message_id": mid}, headers=hx
        ).status_code
        == 403
    )


def test_late_joiner_is_not_awaited(client):
    (ha, a, _), (hb, _, _), (hc, c, _), gid = _trio(client)
    mid = _post_message(gid, a, minutes_ago=2)
    # Carole « arrive » après le message.
    db = TestingSessionLocal()
    db.query(GroupMember).filter(GroupMember.group_id == gid, GroupMember.user_id == c).update(
        {"joined_at": datetime.utcnow()}
    )
    db.commit()
    db.close()
    client.post(f"/api/v1/groups/{gid}/receipts/delivered", json={"up_to_message_id": mid}, headers=hb)
    assert _status(client, ha, gid, mid) == "delivered"


# ─── Lecture par lot à deux ───────────────────────────────────────────────────

def test_direct_read_batch_marks_all_up_to_and_notifies_sender(client):
    ha, a, ta = _signup(client, "+22893200001")
    hb, b, _ = _signup(client, "+22893200002")
    db = TestingSessionLocal()
    ids = []
    for minutes in (5, 4, 3):
        message = DirectMessage(
            sender_id=a,
            recipient_id=b,
            message_type=MessageType.TEXT,
            content="salut",
            status=MessageStatus.DELIVERED,
            created_at=datetime.utcnow() - timedelta(minutes=minutes),
        )
        db.add(message)
        db.flush()
        ids.append(message.id)
    db.commit()
    db.close()

    with _ws(client, ta) as ws:
        response = client.post(
            "/api/v1/messages/read-batch", json={"up_to_message_id": ids[1]}, headers=hb
        )
        assert response.status_code == 200, response.text
        assert set(response.json()["message_ids"]) == {ids[0], ids[1]}
        seen = {ws.receive_json()["message"]["id"], ws.receive_json()["message"]["id"]}
        assert seen == {ids[0], ids[1]}

    db = TestingSessionLocal()
    statuses = {m.id: m.status for m in db.query(DirectMessage).all()}
    db.close()
    assert statuses[ids[0]] == statuses[ids[1]] == MessageStatus.READ
    assert statuses[ids[2]] == MessageStatus.DELIVERED
    # Rien à lire d'autre, ni à n'importe qui d'autre.
    assert client.post("/api/v1/messages/read-batch", json={"message_ids": [ids[2]]}, headers=ha).json()["updated"] == 0
    assert client.post("/api/v1/messages/read-batch", json={}, headers=hb).status_code == 400


# ─── Présence poussée ─────────────────────────────────────────────────────────

def _befriend(client, headers_watcher, phone_target):
    response = client.post(
        "/api/v1/contacts", json={"phone": phone_target, "display_name": "X"}, headers=headers_watcher
    )
    assert response.status_code == 200, response.text


def test_watcher_receives_online_and_offline_updates(client):
    ha, a, ta = _signup(client, "+22893300001")
    hb, b, tb = _signup(client, "+22893300002")
    _befriend(client, ha, "+22893300002")

    with _ws(client, ta) as ws_a:
        ws_a.send_json({"type": "presence:watch", "user_ids": [b, 987654]})
        ws_a.send_json({"type": "ping"})
        assert ws_a.receive_json()["type"] == "pong"
        assert presence_watch._mem_watchers.get(b) == {a}
        assert 987654 not in presence_watch._mem_watchers

        with _ws(client, tb):
            up = ws_a.receive_json()
            assert up["type"] == "presence:update"
            assert up["user_id"] == b
            assert up["is_online"] is True
        down = ws_a.receive_json()
        assert down["type"] == "presence:update"
        assert down["is_online"] is False
        assert down["last_seen_at"] is not None

        # Se désabonner : plus rien.
        ws_a.send_json({"type": "presence:watch", "user_ids": []})
        with _ws(client, tb):
            pass
        ws_a.send_json({"type": "ping"})
        assert ws_a.receive_json()["type"] == "pong"
    # A parti : ses abonnements sont nettoyés.
    assert a not in presence_watch._mem_watching


def test_presence_updates_respect_privacy_settings(client):
    ha, a, ta = _signup(client, "+22893300011")
    hb, b, tb = _signup(client, "+22893300012")
    _befriend(client, ha, "+22893300012")
    _befriend(client, hb, "+22893300011")
    # B cache sa présence : réciprocité, A ne doit rien recevoir de B.
    client.put("/api/v1/presence/settings", json={"presence_visible": False}, headers=hb)

    with _ws(client, ta) as ws_a:
        ws_a.send_json({"type": "presence:watch", "user_ids": [b]})
        ws_a.send_json({"type": "ping"})
        assert ws_a.receive_json()["type"] == "pong"
        with _ws(client, tb):
            pass
        ws_a.send_json({"type": "ping"})
        assert ws_a.receive_json()["type"] == "pong"  # aucun presence:update avant


def test_watch_list_is_bounded_and_ignores_garbage(client):
    assert presence_watch._parse_ids([1, True, "2", 3, 3, None]) == [1, 3]
    assert len(presence_watch._parse_ids(list(range(1, 500)))) == presence_watch.MAX_WATCHED
    assert presence_watch._parse_ids("nope") == []


@pytest.mark.asyncio
async def test_subscriptions_live_in_redis_when_available(monkeypatch):
    """Deux instances ne se parlent que par Redis : l'observateur enregistré
    par l'une doit être lu par l'autre."""

    class FakeRedis:
        def __init__(self):
            self.sets = {}

        async def smembers(self, key):
            return set(self.sets.get(key, set()))

        async def sadd(self, key, *values):
            self.sets.setdefault(key, set()).update(values)

        async def srem(self, key, *values):
            self.sets.get(key, set()).difference_update(values)

        async def delete(self, key):
            self.sets.pop(key, None)

        async def expire(self, key, ttl):
            return True

    fake = FakeRedis()
    monkeypatch.setattr(presence_watch, "_redis", lambda: fake)

    await presence_watch.set_watching(1, {2, 3})
    assert await presence_watch._get_watchers(2) == {1}
    assert await presence_watch._get_watching(1) == {2, 3}
    await presence_watch.set_watching(1, {3})
    assert await presence_watch._get_watchers(2) == set()
    await presence_watch.set_watching(1, set())
    assert await presence_watch._get_watching(1) == set()
    assert await presence_watch._get_watchers(3) == set()
