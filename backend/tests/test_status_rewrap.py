"""Ré-enveloppe des statuts sk1 : un contact qui change de téléphone retrouve
les statuts publiés avant, sans que le serveur voie jamais une clé en clair."""
import base64
import re
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import DeviceKeyBundle, Status, StatusRecipient, StatusRewrapRequest
from app.services.auth import otp_service

TEST_DATABASE_URL = "sqlite:///./test_status_rewrap.db"
engine = create_engine(TEST_DATABASE_URL, connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture(scope="function")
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


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"]


def _b64(n: int, fill: int = 1) -> str:
    return base64.b64encode(bytes([fill]) * n).decode()


def _publish_identity(user_id: int, fill: int) -> str:
    """Publie (ou remplace, comme un nouveau téléphone) la clé d'identité."""
    key = _b64(32, fill)
    with TestingSessionLocal() as db:
        row = db.query(DeviceKeyBundle).filter(DeviceKeyBundle.user_id == user_id).first()
        if row is None:
            row = DeviceKeyBundle(
                user_id=user_id,
                device_id=f"d{fill}",
                identity_key=key,
                signing_key=_b64(32, 9),
                signed_prekey=_b64(32, 8),
                signed_prekey_signature=_b64(64, 7),
            )
            db.add(row)
        else:
            row.identity_key = key
            row.device_id = f"d{fill}"
        db.commit()
    return key


def _sk1(user_id: int, fill: int = 3) -> dict:
    return {
        "user_id": user_id,
        "encryption": "sk1",
        "ciphertext": _b64(48, fill),
        "envelope": {"v": 1, "epk": _b64(32, fill), "iv": _b64(12, fill)},
    }


def _befriend(client, a, a_phone, b, b_phone):
    client.post("/api/v1/contacts", json={"phone": b_phone, "display_name": "B"}, headers=a)
    client.post("/api/v1/contacts", json={"phone": a_phone, "display_name": "A"}, headers=b)


def _post_sk1(client, headers, author_id):
    audience = client.get("/api/v1/status/audience", headers=headers).json()["recipient_ids"]
    response = client.post(
        "/api/v1/status",
        json={
            "content_type": "TEXT",
            "encrypted_body": {"v": 1, "iv": _b64(12), "ciphertext": _b64(40)},
            "recipients": [_sk1(author_id, 5)] + [_sk1(uid) for uid in audience],
        },
        headers=headers,
    )
    assert response.status_code == 200, response.text
    return response.json()["id"]


@pytest.fixture
def trio(client):
    """Alice publie un statut sk1 pour Bob et Carol ; Eve est une inconnue."""
    alice, alice_id = _signup(client, "+22893000001")
    bob, bob_id = _signup(client, "+22893000002")
    carol, carol_id = _signup(client, "+22893000003")
    eve, eve_id = _signup(client, "+22893000004")
    _befriend(client, alice, "+22893000001", bob, "+22893000002")
    _befriend(client, alice, "+22893000001", carol, "+22893000003")
    _publish_identity(alice_id, 10)
    _publish_identity(bob_id, 20)
    _publish_identity(carol_id, 30)
    _publish_identity(eve_id, 40)
    status_id = _post_sk1(client, alice, alice_id)
    return {
        "client": client,
        "alice": alice, "alice_id": alice_id,
        "bob": bob, "bob_id": bob_id,
        "carol": carol, "carol_id": carol_id,
        "eve": eve, "eve_id": eve_id,
        "status_id": status_id,
    }


def _ask(client, headers, status_ids, identity):
    return client.post(
        "/api/v1/status/rewraps", json={"status_ids": status_ids, "identity_key": identity}, headers=headers
    )


def _fulfill_body(identity, fill=6):
    body = _sk1(0, fill)
    return {
        "encryption": "sk1",
        "ciphertext": body["ciphertext"],
        "envelope": body["envelope"],
        "recipient_identity": identity,
    }


def test_parcours_complet_nouveau_telephone(trio):
    c, sid = trio["client"], trio["status_id"]
    # Bob change de téléphone : nouvelle identité publiée.
    new_key = _publish_identity(trio["bob_id"], 21)

    asked = _ask(c, trio["bob"], [sid], new_key)
    assert asked.status_code == 200, asked.text
    assert asked.json()["items"] == [{"status_id": sid, "state": "PENDING"}]

    feed = c.get("/api/v1/status/feed", headers=trio["bob"]).json()["items"]
    assert feed[0]["statuses"][0]["rewrap"] == "PENDING"

    # L'auteur relève la demande dans la file des reçus de nouvel essai, avec
    # SA propre enveloppe pour retrouver la clé.
    todo = c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"]
    assert len(todo) == 1
    item = todo[0]
    assert item["status_id"] == sid and item["requester_id"] == trio["bob_id"]
    assert item["identity_key"] == new_key
    assert item["author_envelope"]["ciphertext"] == _b64(48, 5)
    assert item["encrypted_body"]["v"] == 1
    # Personne d'autre ne la voit.
    assert c.get("/api/v1/e2ee/retries", headers=trio["bob"]).json()["status_rewraps"] == []

    done = c.post(f"/api/v1/status/rewraps/{item['id']}/fulfill", json=_fulfill_body(new_key), headers=trio["alice"])
    assert done.status_code == 200, done.text
    assert done.json()["state"] == "DELIVERED"

    # La nouvelle enveloppe est servie dans le fil de Bob, à la place de l'ancienne.
    status = c.get("/api/v1/status/feed", headers=trio["bob"]).json()["items"][0]["statuses"][0]
    assert status["encrypted_content"]["ciphertext"] == _b64(48, 6)
    assert status["rewrap"] == "DELIVERED"
    # Carol n'est pas touchée.
    carol_status = c.get("/api/v1/status/feed", headers=trio["carol"]).json()["items"][0]["statuses"][0]
    assert carol_status["encrypted_content"]["ciphertext"] == _b64(48, 3)
    assert carol_status["rewrap"] is None
    assert c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"] == []


def test_une_seule_demande_par_statut_et_par_identite(trio):
    from app.api.v1.media import status_rewrap as module

    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 22)

    async def offline(_user_id):
        return False

    with patch.object(module.manager, "is_online", side_effect=offline), patch.object(module, "send_push") as push:
        _ask(c, trio["bob"], [sid, sid], key)
        assert push.call_count == 1
        assert push.call_args.args[1] == trio["alice_id"]
        # Le push ne dit rien du statut ni du demandeur.
        assert push.call_args.kwargs["data"] == {"type": "e2ee_retry"}
        assert push.call_args.kwargs["silent"] is True
        # Redemander avec la même identité ne relance rien.
        again = _ask(c, trio["bob"], [sid], key)
        assert again.json()["items"][0]["state"] == "PENDING"
        assert push.call_count == 1
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).count() == 1


def test_les_reveils_d_un_meme_auteur_sont_espaces(trio):
    from app.api.v1.media import status_rewrap as module

    c, sid = trio["client"], trio["status_id"]
    second = _post_sk1(c, trio["alice"], trio["alice_id"])
    bob_key = _publish_identity(trio["bob_id"], 23)
    carol_key = _publish_identity(trio["carol_id"], 31)

    async def offline(_user_id):
        return False

    with patch.object(module.manager, "is_online", side_effect=offline), patch.object(module, "send_push") as push:
        _ask(c, trio["bob"], [sid, second], bob_key)
        _ask(c, trio["carol"], [sid], carol_key)
        # Deux demandeurs, trois statuts, une minute : un seul réveil.
        assert push.call_count == 1


def test_une_nouvelle_identite_relance_une_demande_close(trio):
    c, sid = trio["client"], trio["status_id"]
    first = _publish_identity(trio["bob_id"], 24)
    _ask(c, trio["bob"], [sid], first)
    item = c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"][0]
    c.post(f"/api/v1/status/rewraps/{item['id']}/fulfill", json=_fulfill_body(first), headers=trio["alice"])

    second = _publish_identity(trio["bob_id"], 25)
    again = _ask(c, trio["bob"], [sid], second)
    assert again.json()["items"][0]["state"] == "PENDING"
    todo = c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"]
    assert [t["identity_key"] for t in todo] == [second]


def test_la_demande_exige_la_cle_publiee(trio):
    c, sid = trio["client"], trio["status_id"]
    # Nouveau téléphone dont le trousseau n'est pas encore publié.
    assert _ask(c, trio["bob"], [sid], _b64(32, 99)).status_code == 409
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).count() == 0


def test_seul_un_destinataire_de_l_audience_peut_demander(trio):
    c, sid = trio["client"], trio["status_id"]
    # Eve n'a jamais reçu d'enveloppe : rien n'est créé, et la réponse est la
    # même que pour un statut inexistant.
    eve = _ask(c, trio["eve"], [sid, "inexistant"], _b64(32, 40)).json()["items"]
    assert eve == [{"status_id": sid, "state": "UNAVAILABLE"}, {"status_id": "inexistant", "state": "UNAVAILABLE"}]
    # L'auteur ne se demande rien à lui-même.
    own = _ask(c, trio["alice"], [sid], _b64(32, 10)).json()["items"]
    assert own == [{"status_id": sid, "state": "UNAVAILABLE"}]

    # Bob, sorti de l'audience (« sauf Bob ») avant sa demande.
    c.put("/api/v1/status/privacy", json={"mode": "EXCEPT", "user_ids": [trio["bob_id"]]}, headers=trio["alice"])
    key = _publish_identity(trio["bob_id"], 26)
    assert _ask(c, trio["bob"], [sid], key).json()["items"][0]["state"] == "UNAVAILABLE"
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).count() == 0


def test_seulement_les_personnes_choisies(trio):
    c, sid = trio["client"], trio["status_id"]
    bob_key = _publish_identity(trio["bob_id"], 27)
    carol_key = _publish_identity(trio["carol_id"], 32)
    _ask(c, trio["bob"], [sid], bob_key)
    _ask(c, trio["carol"], [sid], carol_key)
    # Alice passe en « seulement Carol » : la demande de Bob n'est plus
    # servie, et l'auteur ne peut plus rien lui déposer.
    c.put("/api/v1/status/privacy", json={"mode": "ONLY", "user_ids": [trio["carol_id"]]}, headers=trio["alice"])
    todo = c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"]
    assert [t["requester_id"] for t in todo] == [trio["carol_id"]]
    with TestingSessionLocal() as db:
        bob_request = db.query(StatusRewrapRequest).filter_by(requester_id=trio["bob_id"]).one().id
    refused = c.post(
        f"/api/v1/status/rewraps/{bob_request}/fulfill", json=_fulfill_body(bob_key), headers=trio["alice"]
    )
    assert refused.status_code == 403
    with TestingSessionLocal() as db:
        row = db.query(StatusRecipient).filter_by(status_id=sid, recipient_id=trio["bob_id"]).one()
        assert row.ciphertext == _b64(48, 3)


def test_seul_l_auteur_depose(trio):
    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 28)
    _ask(c, trio["bob"], [sid], key)
    with TestingSessionLocal() as db:
        request_id = db.query(StatusRewrapRequest).one().id
    for intruder in ("bob", "carol", "eve"):
        response = c.post(f"/api/v1/status/rewraps/{request_id}/fulfill", json=_fulfill_body(key), headers=trio[intruder])
        assert response.status_code == 404
        unavailable = c.post(
            f"/api/v1/status/rewraps/{request_id}/fulfill", json={"unavailable": True}, headers=trio[intruder]
        )
        assert unavailable.status_code == 404
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).one().state == "PENDING"


def test_rien_de_clair_n_est_accepte(trio):
    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 29)
    _ask(c, trio["bob"], [sid], key)
    with TestingSessionLocal() as db:
        request_id = db.query(StatusRewrapRequest).one().id
    url = f"/api/v1/status/rewraps/{request_id}/fulfill"
    alice = trio["alice"]
    # Un champ en clair (la clé, le texte) : refusé d'office.
    assert c.post(url, json={**_fulfill_body(key), "status_key": _b64(32)}, headers=alice).status_code == 422
    assert c.post(url, json={**_fulfill_body(key), "text_content": "salut"}, headers=alice).status_code == 422
    # La clé de 32 octets posée telle quelle, sans étiquette GCM : refusée.
    raw = {**_fulfill_body(key), "ciphertext": _b64(32)}
    assert c.post(url, json=raw, headers=alice).status_code == 400
    # Un autre format que sk1, ou une enveloppe qui porte autre chose.
    assert c.post(url, json={**_fulfill_body(key), "encryption": "v1"}, headers=alice).status_code == 400
    extra = _fulfill_body(key)
    extra["envelope"] = {**extra["envelope"], "key": _b64(32)}
    assert c.post(url, json=extra, headers=alice).status_code == 400
    # Une enveloppe pour une autre identité que celle demandée.
    assert c.post(url, json=_fulfill_body(_b64(32, 77)), headers=alice).status_code == 409
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).one().state == "PENDING"
        row = db.query(StatusRecipient).filter_by(status_id=sid, recipient_id=trio["bob_id"]).one()
        assert row.ciphertext == _b64(48, 3)


def test_identite_changee_entre_la_demande_et_le_depot(trio):
    c, sid = trio["client"], trio["status_id"]
    first = _publish_identity(trio["bob_id"], 50)
    _ask(c, trio["bob"], [sid], first)
    with TestingSessionLocal() as db:
        request_id = db.query(StatusRewrapRequest).one().id
    second = _publish_identity(trio["bob_id"], 51)
    url = f"/api/v1/status/rewraps/{request_id}/fulfill"
    # L'enveloppe vise l'identité de la demande, que Bob n'a plus : refusée.
    assert c.post(url, json=_fulfill_body(first), headers=trio["alice"]).status_code == 409
    # La demande suit désormais la clé publiée.
    assert c.post(url, json=_fulfill_body(second), headers=trio["alice"]).json()["state"] == "DELIVERED"


def test_auteur_sans_la_cle_close_la_demande(trio):
    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 52)
    _ask(c, trio["bob"], [sid], key)
    with TestingSessionLocal() as db:
        request_id = db.query(StatusRewrapRequest).one().id
    closed = c.post(f"/api/v1/status/rewraps/{request_id}/fulfill", json={"unavailable": True}, headers=trio["alice"])
    assert closed.json()["state"] == "UNAVAILABLE"
    status = c.get("/api/v1/status/feed", headers=trio["bob"]).json()["items"][0]["statuses"][0]
    assert status["rewrap"] == "UNAVAILABLE"
    # Redemander avec la même identité ne rouvre pas une attente sans fin.
    assert _ask(c, trio["bob"], [sid], key).json()["items"][0]["state"] == "UNAVAILABLE"
    assert c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"] == []
    # Et une demande close ne se remplit plus.
    again = c.post(f"/api/v1/status/rewraps/{request_id}/fulfill", json=_fulfill_body(key), headers=trio["alice"])
    assert again.status_code == 409


def _expire(status_id: str) -> None:
    with TestingSessionLocal() as db:
        db.query(Status).filter(Status.id == status_id).one().expires_at = datetime.utcnow() - timedelta(minutes=1)
        db.commit()


def test_statut_expire(trio):
    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 53)
    _ask(c, trio["bob"], [sid], key)
    with TestingSessionLocal() as db:
        request = db.query(StatusRewrapRequest).one()
        request_id = request.id
        # La demande expire avec le statut.
        assert request.expires_at == db.query(Status).filter(Status.id == sid).one().expires_at
    _expire(sid)
    # Plus rien à faire chez l'auteur, ni à déposer.
    assert c.get("/api/v1/e2ee/retries", headers=trio["alice"]).json()["status_rewraps"] == []
    assert c.post(
        f"/api/v1/status/rewraps/{request_id}/fulfill", json=_fulfill_body(key), headers=trio["alice"]
    ).status_code == 404
    # Aucune nouvelle demande pour un statut expiré.
    carol_key = _publish_identity(trio["carol_id"], 33)
    assert _ask(c, trio["carol"], [sid], carol_key).json()["items"][0]["state"] == "UNAVAILABLE"
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).count() == 1


def test_statut_supprime_emporte_ses_demandes(trio):
    c, sid = trio["client"], trio["status_id"]
    key = _publish_identity(trio["bob_id"], 54)
    _ask(c, trio["bob"], [sid], key)
    with TestingSessionLocal() as db:
        request_id = db.query(StatusRewrapRequest).one().id
    assert c.delete(f"/api/v1/status/{sid}", headers=trio["alice"]).status_code == 200
    with TestingSessionLocal() as db:
        assert db.query(StatusRewrapRequest).count() == 0
    assert c.post(
        f"/api/v1/status/rewraps/{request_id}/fulfill", json=_fulfill_body(key), headers=trio["alice"]
    ).status_code == 404
    assert _ask(c, trio["bob"], [sid], key).json()["items"][0]["state"] == "UNAVAILABLE"


def test_ancien_format_v1_non_reenveloppable(client):
    alice, alice_id = _signup(client, "+22893000101")
    bob, bob_id = _signup(client, "+22893000102")
    _befriend(client, alice, "+22893000101", bob, "+22893000102")
    key = _publish_identity(bob_id, 60)
    response = client.post(
        "/api/v1/status",
        json={
            "content_type": "TEXT",
            "recipients": [
                {
                    "user_id": bob_id,
                    "encryption": "v1",
                    "ciphertext": _b64(32),
                    "envelope": {"v": 1, "sid": "s", "n": 0, "iv": _b64(12)},
                }
            ],
        },
        headers=alice,
    )
    sid = response.json()["id"]
    assert _ask(client, bob, [sid], key).json()["items"][0]["state"] == "UNAVAILABLE"
