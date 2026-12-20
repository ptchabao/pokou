"""Le fan-out des messages de groupe, hors de la requête : lot, idempotence,
sourdine, chemin sans Kafka, et push non bloquant."""
import asyncio
import json
import re
import threading
from datetime import datetime, timedelta
from types import SimpleNamespace
from unittest.mock import AsyncMock, patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, event
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import GroupInvitation, GroupInvitationStatus, GroupMember, GroupMessage, OutboxEvent
from app.models.events import ProcessedEvent
from app.models.sync import SyncEvent
from app.services.auth import otp_service
from app.services.messaging import group_fanout, group_invitation_service
from tests.helpers import GroupCryptoClient

engine = create_engine("sqlite:///./test_group_fanout.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base.metadata.create_all(bind=engine)


def _db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client():
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _db
    yield GroupCryptoClient(TestClient(app))
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send_sms:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send_sms.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"]


def _groupe(client, base):
    """A crée un groupe dont B, C et D sont membres (invitations acceptées)."""
    headers_a, user_a = _signup(client, f"+2289{base}1")
    others = [_signup(client, f"+2289{base}{n}") for n in (2, 3, 4)]
    for n in (2, 3, 4):
        client.post(
            "/api/v1/contacts",
            json={"phone": f"+2289{base}{n}", "display_name": f"M{n}"},
            headers=headers_a,
        )
    ids = [user_id for _, user_id in others]
    group = client.post(
        "/api/v1/groups", json={"name": "Famille", "member_user_ids": ids}, headers=headers_a
    ).json()
    with TestingSessionLocal() as db:
        for user_id in ids:
            invitation = (
                db.query(GroupInvitation)
                .filter(
                    GroupInvitation.group_id == group["id"],
                    GroupInvitation.user_id == user_id,
                    GroupInvitation.status == GroupInvitationStatus.PENDING,
                )
                .first()
            )
            group_invitation_service.accepter(db, invitation)
        db.commit()
    return headers_a, user_a, ids, group["id"]


def _sync_events(event_type=None):
    with TestingSessionLocal() as db:
        query = db.query(SyncEvent)
        if event_type:
            query = query.filter(SyncEvent.event_type == event_type)
        return query.all()


def _envoyer(client, headers, group_id, texte="bonjour"):
    sent = client.post(f"/api/v1/groups/{group_id}/messages", json={"content": texte}, headers=headers)
    assert sent.status_code == 200, sent.text
    return sent.json()


def test_sans_kafka_la_diffusion_part_en_tache_de_fond_apres_la_reponse(client):
    headers_a, user_a, ids, group_id = _groupe(client, "70001")
    with patch("app.services.messaging.group_fanout.send_push") as push:
        message = _envoyer(client, headers_a, group_id)

    nouveaux = _sync_events("group:message:new")
    assert sorted(row.user_id for row in nouveaux) == sorted(ids)
    assert all(row.payload["message"]["id"] == message["id"] for row in nouveaux)
    # L'expéditeur apprend que sa liste a bougé, sans recevoir son propre message.
    assert [row.user_id for row in _sync_events("conversation:updated")] == [user_a]
    assert {call.args[1] for call in push.call_args_list} == set(ids)
    # Pas de Kafka : aucune ligne d'outbox que personne ne relaierait.
    with TestingSessionLocal() as db:
        assert db.query(OutboxEvent).count() == 0


def test_avec_kafka_la_requete_n_ecrit_que_le_message_et_un_evenement_d_outbox(client):
    headers_a, _, ids, group_id = _groupe(client, "70011")
    with patch.object(group_fanout, "kafka_enabled", return_value=True), patch(
        "app.services.messaging.group_fanout.send_push"
    ) as push:
        message = _envoyer(client, headers_a, group_id)

    # Rien n'a été diffusé dans la requête.
    assert _sync_events("group:message:new") == []
    push.assert_not_called()
    with TestingSessionLocal() as db:
        outbox = db.query(OutboxEvent).all()
        assert len(outbox) == 1
        assert outbox[0].topic == "messaging.fanout"
        assert outbox[0].key == f"group-{group_id}"
        raw = outbox[0].payload.encode()
        assert json.loads(raw)["data"]["message_id"] == message["id"]

    # Le consommateur fait le fan-out à partir de l'enveloppe.
    with patch("app.services.messaging.group_fanout.send_push") as push:
        outcome = asyncio.run(group_fanout.handle_envelope(engine, raw))
    assert outcome == "done"
    assert len(_sync_events("group:message:new")) == len(ids)
    assert {call.args[1] for call in push.call_args_list} == set(ids)


def _evenement(client, headers, group_id):
    message = _envoyer(client, headers, group_id)
    return message


def test_les_sync_events_de_tous_les_membres_s_ecrivent_en_un_seul_commit(client):
    headers_a, user_a, ids, group_id = _groupe(client, "70021")
    with patch.object(group_fanout, "kafka_enabled", return_value=True):
        message = _envoyer(client, headers_a, group_id)
    data = {"group_id": group_id, "message_id": message["id"], "sender_id": user_a, "mention_user_ids": []}

    commits = []
    listener = lambda conn: commits.append(1)  # noqa: E731
    event.listen(engine, "commit", listener)
    try:
        with patch("app.services.messaging.group_fanout.send_push"), patch(
            "app.services.messaging.group_fanout.manager.send_to_user", new=AsyncMock(return_value=True)
        ) as realtime:
            asyncio.run(group_fanout.process_group_message_fanout(engine, "evt-lot", data))
    finally:
        event.remove(engine, "commit", listener)

    assert len(commits) == 1
    assert len(_sync_events()) == len(ids) + 1
    # Chaque évènement publié en temps réel porte son numéro de synchronisation.
    assert realtime.await_count == len(ids) + 1
    assert all(call.args[1].get("sync_event_id") for call in realtime.await_args_list)


def test_un_rejeu_ne_recree_ni_sync_events_ni_push(client):
    headers_a, user_a, ids, group_id = _groupe(client, "70031")
    with patch.object(group_fanout, "kafka_enabled", return_value=True):
        message = _envoyer(client, headers_a, group_id)
    data = {"group_id": group_id, "message_id": message["id"], "sender_id": user_a, "mention_user_ids": []}

    with patch("app.services.messaging.group_fanout.send_push") as push, patch(
        "app.services.messaging.group_fanout.manager.send_to_user", new=AsyncMock(return_value=True)
    ) as realtime:
        first = asyncio.run(group_fanout.process_group_message_fanout(engine, "evt-rejeu", data))
        second = asyncio.run(group_fanout.process_group_message_fanout(engine, "evt-rejeu", data))

    assert (first, second) == ("done", "duplicate")
    assert len(_sync_events("group:message:new")) == len(ids)
    assert push.call_count == len(ids)
    assert realtime.await_count == len(ids) + 1
    with TestingSessionLocal() as db:
        assert db.query(ProcessedEvent).filter_by(event_id="evt-rejeu").count() == 1


def test_un_groupe_en_sourdine_ne_sonne_pas_mais_les_regles_restent_les_memes(client):
    headers_a, _, ids, group_id = _groupe(client, "70041")
    muet = ids[0]
    with TestingSessionLocal() as db:
        db.query(GroupMember).filter_by(group_id=group_id, user_id=muet).update(
            {"muted_until": datetime.utcnow() + timedelta(days=1)}
        )
        db.commit()

    with patch("app.services.messaging.group_fanout.send_push") as push:
        _envoyer(client, headers_a, group_id)

    par_membre = {call.args[1]: call.kwargs for call in push.call_args_list}
    assert set(par_membre) == set(ids)
    assert par_membre[muet]["data"]["muted"] == "1"
    assert all(par_membre[u]["data"]["muted"] == "0" for u in ids if u != muet)
    assert par_membre[muet]["rich_data"]["mentioned"] == "0"


def test_un_message_disparu_est_marque_traite_sans_rien_diffuser(client):
    headers_a, user_a, _, group_id = _groupe(client, "70051")
    data = {"group_id": group_id, "message_id": "inexistant", "sender_id": user_a, "mention_user_ids": []}
    outcome = asyncio.run(group_fanout.process_group_message_fanout(engine, "evt-vide", data))
    assert outcome == "missing"
    assert _sync_events() == []


def test_le_consommateur_retente_puis_valide_l_offset():
    from app.workers import fanout_consumer

    appels = []

    async def handle(bind, raw):
        appels.append(raw)
        if len(appels) < 3:
            raise RuntimeError("base indisponible")
        return "done"

    async def pas_d_attente(_):
        return None

    record = SimpleNamespace(topic="pokou.messaging.fanout", offset=7, value=b"{}")
    with patch.object(group_fanout, "handle_envelope", handle):
        assert asyncio.run(fanout_consumer.process_record(record, engine, sleep=pas_d_attente)) is True
    assert len(appels) == 3


def test_le_consommateur_abandonne_une_pilule_empoisonnee_apres_les_tentatives():
    from app.workers import fanout_consumer

    appels = []

    async def handle(bind, raw):
        appels.append(raw)
        raise RuntimeError("toujours en échec")

    async def pas_d_attente(_):
        return None

    record = SimpleNamespace(topic="pokou.messaging.fanout", offset=8, value=b"{}")
    with patch.object(group_fanout, "handle_envelope", handle):
        assert asyncio.run(fanout_consumer.process_record(record, engine, sleep=pas_d_attente)) is True
    assert len(appels) == fanout_consumer.MAX_ATTEMPTS


def test_send_push_ne_bloque_pas_l_appelant_pendant_l_appel_fcm(client, monkeypatch):
    """L'appel FCM part dans un thread : `send_push` rend la main avant sa fin."""
    from app.services.notifications import push_service

    monkeypatch.delenv("PUSH_DISPATCH_INLINE", raising=False)
    _, user_id = _signup(client, "+22897000001")
    with TestingSessionLocal() as db:
        push_service.register_device_token(db, user_id, "jeton-1")

    debut_envoi = threading.Event()
    liberer = threading.Event()
    fini = threading.Event()

    def send_each(messages, app=None):
        debut_envoi.set()
        liberer.wait(5)
        fini.set()
        return SimpleNamespace(
            success_count=len(messages),
            failure_count=0,
            responses=[SimpleNamespace(success=True, exception=None) for _ in messages],
        )

    monkeypatch.setattr(push_service, "_get_firebase_app", lambda: object())
    with patch("firebase_admin.messaging.send_each", side_effect=send_each):
        with TestingSessionLocal() as db:
            push_service.send_push(db, user_id, title="t", body="b")
            assert not fini.is_set()  # rendu avant la fin de l'envoi
        assert debut_envoi.wait(5)
        liberer.set()
        assert fini.wait(5)
