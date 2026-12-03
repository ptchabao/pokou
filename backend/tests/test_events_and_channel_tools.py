"""Évènements chiffrés (discussion à deux et groupe) et outils des chaînes :
statistiques, abonnés, admins, transfert de propriété, traduction."""
import re
from datetime import datetime, timedelta
from unittest.mock import AsyncMock, patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import ChannelMember, ChannelPostTranslation, DirectMessage, EventRsvp, GroupInvitation, GroupInvitationStatus
from app.services.ai import translation_service
from app.services.auth import otp_service
from app.services.messaging import group_invitation_service
from tests.helpers import GroupCryptoClient

engine = create_engine("sqlite:///./test_events_channel_tools.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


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


def _add(client, headers, phone, name):
    response = client.post("/api/v1/contacts", json={"phone": phone, "display_name": name}, headers=headers)
    assert response.status_code in (200, 201), response.text


_SEALED = {"encryption": "v1", "ciphertext": "Y2hpZmZyZQ==", "envelope": {"v": 1}}
_RSVP = {"encryption": "event-key-v1", "ciphertext": "reponse-chiffree"}


# ─── Évènements à deux ───────────────────────────────────────────────────────

def _direct_event(client):
    headers_a, user_a = _signup(client, "+22895500001")
    headers_b, user_b = _signup(client, "+22895500002")
    headers_c, _ = _signup(client, "+22895500003")
    _add(client, headers_a, "+22895500002", "Bob")
    response = client.post(
        "/api/v1/messages",
        json={"recipient_id": user_b, "message_type": "EVENT", **_SEALED},
        headers=headers_a,
    )
    assert response.status_code == 200, response.text
    return response.json()["id"], (headers_a, user_a), (headers_b, user_b), headers_c


def test_un_evenement_a_deux_ne_part_que_chiffre(client):
    message_id, (headers_a, user_a), (_, user_b), _ = _direct_event(client)
    with TestingSessionLocal() as db:
        row = db.query(DirectMessage).filter_by(id=message_id).one()
        assert row.content is None and row.payload is None
    clear = client.post(
        "/api/v1/messages",
        json={"recipient_id": user_b, "message_type": "EVENT", "content": "Anniversaire samedi"},
        headers=headers_a,
    )
    assert clear.status_code == 400


def test_les_reponses_a_deux_se_remplacent_et_previennent_l_autre(client):
    message_id, (headers_a, user_a), (headers_b, user_b), headers_c = _direct_event(client)
    events = []

    async def fake_send(user_id, event):
        events.append((user_id, event))
        return True

    with patch("app.api.v1.messaging.events.manager.send_to_user", new=AsyncMock(side_effect=fake_send)):
        first = client.put(f"/api/v1/messages/{message_id}/event-rsvp", json=_RSVP, headers=headers_b)
        again = client.put(
            f"/api/v1/messages/{message_id}/event-rsvp",
            json={**_RSVP, "ciphertext": "autre-reponse"},
            headers=headers_b,
        )
    assert first.status_code == 200, first.text
    assert again.status_code == 200
    assert (user_a, "event:rsvp") in {(uid, event["type"]) for uid, event in events}

    listed = client.get(f"/api/v1/messages/{message_id}/event-rsvps", headers=headers_a).json()["items"]
    assert [(item["user_id"], item["ciphertext"]) for item in listed] == [(user_b, "autre-reponse")]

    # Un tiers ne voit ni ne répond.
    assert client.get(f"/api/v1/messages/{message_id}/event-rsvps", headers=headers_c).status_code == 404
    assert client.put(f"/api/v1/messages/{message_id}/event-rsvp", json=_RSVP, headers=headers_c).status_code == 404

    removed = client.delete(f"/api/v1/messages/{message_id}/event-rsvp", headers=headers_b)
    assert removed.status_code == 200
    with TestingSessionLocal() as db:
        assert db.query(EventRsvp).count() == 0


def test_une_reponse_en_clair_est_refusee(client):
    message_id, _, (headers_b, _), _ = _direct_event(client)
    response = client.put(
        f"/api/v1/messages/{message_id}/event-rsvp",
        json={"encryption": "none", "ciphertext": "Je viens"},
        headers=headers_b,
    )
    assert response.status_code == 422


def test_on_ne_repond_pas_a_un_message_qui_n_est_pas_un_evenement(client):
    headers_a, _ = _signup(client, "+22895500011")
    headers_b, user_b = _signup(client, "+22895500012")
    _add(client, headers_a, "+22895500012", "Bob")
    text = client.post("/api/v1/messages", json={"recipient_id": user_b, "content": "salut"}, headers=headers_a)
    response = client.put(f"/api/v1/messages/{text.json()['id']}/event-rsvp", json=_RSVP, headers=headers_b)
    assert response.status_code == 400


# ─── Évènements de groupe ────────────────────────────────────────────────────

def _group_of_three(client, prefix):
    headers_a, user_a = _signup(client, f"{prefix}1")
    headers_b, user_b = _signup(client, f"{prefix}2")
    headers_c, user_c = _signup(client, f"{prefix}3")
    headers_d, _ = _signup(client, f"{prefix}4")
    _add(client, headers_a, f"{prefix}2", "Bob")
    _add(client, headers_a, f"{prefix}3", "Carla")
    group = client.post(
        "/api/v1/groups", json={"name": "Marché", "member_user_ids": [user_b, user_c]}, headers=headers_a
    ).json()
    with TestingSessionLocal() as db:
        for user_id in (user_b, user_c):
            invitation = db.query(GroupInvitation).filter(
                GroupInvitation.group_id == group["id"],
                GroupInvitation.user_id == user_id,
                GroupInvitation.status == GroupInvitationStatus.PENDING,
            ).first()
            if invitation is not None:
                group_invitation_service.accepter(db, invitation)
        db.commit()
    return group["id"], (headers_a, user_a), (headers_b, user_b), (headers_c, user_c), headers_d


def test_un_evenement_de_groupe_et_ses_reponses_chiffrees(client):
    group_id, (headers_a, _), (headers_b, user_b), (headers_c, user_c), headers_d = _group_of_three(
        client, "+2289550002"
    )
    sent = client.post(
        f"/api/v1/groups/{group_id}/messages",
        json={"message_type": "EVENT", "content": "chiffré"},
        headers=headers_a,
    )
    assert sent.status_code == 200, sent.text
    message_id = sent.json()["id"]
    base = f"/api/v1/groups/{group_id}/messages/{message_id}"

    events = []

    async def fake_send(user_id, event):
        events.append((user_id, event["type"]))
        return True

    with patch("app.api.v1.messaging.groups.manager.send_to_user", new=AsyncMock(side_effect=fake_send)):
        assert client.put(f"{base}/event-rsvp", json=_RSVP, headers=headers_b).status_code == 200
        assert client.put(f"{base}/event-rsvp", json=_RSVP, headers=headers_c).status_code == 200
    assert (user_c, "event:rsvp") in events

    items = client.get(f"{base}/event-rsvps", headers=headers_a).json()["items"]
    assert {item["user_id"] for item in items} == {user_b, user_c}
    # Hors du groupe : rien.
    assert client.get(f"{base}/event-rsvps", headers=headers_d).status_code == 403
    assert client.put(f"{base}/event-rsvp", json=_RSVP, headers=headers_d).status_code == 403


# ─── Chaînes : statistiques ──────────────────────────────────────────────────

def _channel(client, headers):
    response = client.post("/api/v1/channels", json={"name": "Prix du ciment"}, headers=headers)
    assert response.status_code == 200, response.text
    return response.json()["id"]


def test_seuls_createur_et_admins_voient_les_statistiques(client):
    owner, _ = _signup(client, "+22895500101")
    follower, follower_id = _signup(client, "+22895500102")
    leaver, _ = _signup(client, "+22895500103")
    channel_id = _channel(client, owner)
    client.post(f"/api/v1/channels/{channel_id}/follow", headers=follower)
    client.post(f"/api/v1/channels/{channel_id}/follow", headers=leaver)
    client.delete(f"/api/v1/channels/{channel_id}/follow", headers=leaver)
    post = client.post(f"/api/v1/channels/{channel_id}/posts", json={"text_content": "Sac à 4500"}, headers=owner).json()
    client.post(f"/api/v1/channels/{channel_id}/posts/{post['id']}/view", headers=follower)
    client.put(f"/api/v1/channels/{channel_id}/posts/{post['id']}/reaction", json={"emoji": "👍"}, headers=follower)

    assert client.get(f"/api/v1/channels/{channel_id}/stats", headers=follower).status_code == 403

    stats = client.get(f"/api/v1/channels/{channel_id}/stats", headers=owner).json()
    assert stats["follower_count"] == 1
    assert stats["followers_7d"] == {"gained": 1, "lost": 1, "net": 0}
    assert stats["total_views"] == 1
    assert stats["total_reactions"] == 1
    assert stats["top_posts"][0]["id"] == post["id"]
    assert stats["top_posts"][0]["view_count"] == 1

    # Un abonné promu admin les voit aussi.
    client.put(f"/api/v1/channels/{channel_id}/members/{follower_id}/role", json={"role": "ADMIN"}, headers=owner)
    assert client.get(f"/api/v1/channels/{channel_id}/stats", headers=follower).status_code == 200


def test_l_evolution_a_30_jours_ignore_les_anciens_abonnements(client):
    owner, _ = _signup(client, "+22895500111")
    old, old_id = _signup(client, "+22895500112")
    channel_id = _channel(client, owner)
    client.post(f"/api/v1/channels/{channel_id}/follow", headers=old)
    with TestingSessionLocal() as db:
        db.query(ChannelMember).filter_by(channel_id=channel_id, user_id=old_id).update(
            {"joined_at": datetime.utcnow() - timedelta(days=60)}
        )
        db.commit()
    stats = client.get(f"/api/v1/channels/{channel_id}/stats", headers=owner).json()
    assert stats["follower_count"] == 1
    assert stats["followers_30d"]["gained"] == 0


# ─── Chaînes : abonnés et admins ─────────────────────────────────────────────

def test_la_liste_des_abonnes_est_reservee_aux_admins_et_sans_numero(client):
    owner, _ = _signup(client, "+22895500201")
    follower, follower_id = _signup(client, "+22895500202")
    channel_id = _channel(client, owner)
    client.post(f"/api/v1/channels/{channel_id}/follow", headers=follower)

    assert client.get(f"/api/v1/channels/{channel_id}/followers", headers=follower).status_code == 403
    listed = client.get(f"/api/v1/channels/{channel_id}/followers", headers=owner)
    assert listed.status_code == 200
    assert [item["user_id"] for item in listed.json()["items"]] == [follower_id]
    assert "95500202" not in listed.text


def test_inviter_un_contact_comme_admin(client):
    owner, _ = _signup(client, "+22895500301")
    friend, friend_id = _signup(client, "+22895500302")
    stranger, stranger_id = _signup(client, "+22895500303")
    channel_id = _channel(client, owner)
    _add(client, owner, "+22895500302", "Ami")

    # Pas dans le carnet : refusé.
    assert client.post(
        f"/api/v1/channels/{channel_id}/admin-invitations", json={"user_id": stranger_id}, headers=owner
    ).status_code == 404
    # Un non-créateur n'invite pas.
    assert client.post(
        f"/api/v1/channels/{channel_id}/admin-invitations", json={"user_id": friend_id}, headers=stranger
    ).status_code == 403

    invited = client.post(
        f"/api/v1/channels/{channel_id}/admin-invitations", json={"user_id": friend_id}, headers=owner
    )
    assert invited.status_code == 200, invited.text
    mine = client.get("/api/v1/channels/admin-invitations", headers=friend).json()["items"]
    assert [item["channel"]["id"] for item in mine] == [channel_id]
    # Personne d'autre ne peut l'accepter.
    assert client.post(
        f"/api/v1/channels/admin-invitations/{mine[0]['id']}/accept", headers=stranger
    ).status_code == 404
    accepted = client.post(f"/api/v1/channels/admin-invitations/{mine[0]['id']}/accept", headers=friend)
    assert accepted.status_code == 200
    assert accepted.json()["is_admin"] is True
    assert accepted.json()["is_following"] is True
    assert client.get("/api/v1/channels/admin-invitations", headers=friend).json()["items"] == []


# ─── Chaînes : transfert de propriété ────────────────────────────────────────

def test_seul_le_createur_transfere_et_seulement_a_un_admin(client):
    owner, owner_id = _signup(client, "+22895500401")
    admin, admin_id = _signup(client, "+22895500402")
    follower, follower_id = _signup(client, "+22895500403")
    channel_id = _channel(client, owner)
    for headers in (admin, follower):
        client.post(f"/api/v1/channels/{channel_id}/follow", headers=headers)
    client.put(f"/api/v1/channels/{channel_id}/members/{admin_id}/role", json={"role": "ADMIN"}, headers=owner)

    url = f"/api/v1/channels/{channel_id}/transfer"
    # Un admin ne s'attribue pas la chaîne.
    assert client.post(url, json={"user_id": admin_id, "confirm": True}, headers=admin).status_code == 403
    # Pas vers un simple abonné.
    assert client.post(url, json={"user_id": follower_id, "confirm": True}, headers=owner).status_code == 400
    # Pas sans confirmation.
    assert client.post(url, json={"user_id": admin_id}, headers=owner).status_code == 400

    done = client.post(url, json={"user_id": admin_id, "confirm": True}, headers=owner)
    assert done.status_code == 200, done.text
    assert done.json()["is_owner"] is False
    assert done.json()["is_admin"] is True  # l'ancien créateur reste admin

    seen_by_new = client.post(f"/api/v1/channels/{channel_id}/follow", headers=admin).json()
    assert seen_by_new["is_owner"] is True
    # L'ancien créateur ne gère plus les admins.
    assert client.put(
        f"/api/v1/channels/{channel_id}/members/{follower_id}/role", json={"role": "ADMIN"}, headers=owner
    ).status_code == 403
    # Et ne peut plus céder.
    assert client.post(url, json={"user_id": owner_id, "confirm": True}, headers=owner).status_code == 403


# ─── Chaînes : traduction ────────────────────────────────────────────────────

def test_sans_fournisseur_la_traduction_est_annoncee_indisponible(client, monkeypatch):
    monkeypatch.setattr(translation_service, "available", lambda: False)
    owner, _ = _signup(client, "+22895500501")
    channel_id = _channel(client, owner)
    post = client.post(f"/api/v1/channels/{channel_id}/posts", json={"text_content": "Bonjour"}, headers=owner).json()
    assert client.get("/api/v1/channels/translation/capability", headers=owner).json()["available"] is False
    response = client.post(
        f"/api/v1/channels/{channel_id}/posts/{post['id']}/translate", json={"language": "en"}, headers=owner
    )
    assert response.status_code == 503


def test_la_traduction_est_mise_en_cache_par_publication_et_langue(client, monkeypatch):
    calls = []

    async def fake_translate(text, language):
        calls.append((text, language))
        return f"[{language}] {text}", "fake"

    monkeypatch.setattr(translation_service, "available", lambda: True)
    monkeypatch.setattr(translation_service, "translate", fake_translate)
    owner, _ = _signup(client, "+22895500601")
    reader, _ = _signup(client, "+22895500602")
    channel_id = _channel(client, owner)
    post = client.post(f"/api/v1/channels/{channel_id}/posts", json={"text_content": "Bonjour"}, headers=owner).json()
    url = f"/api/v1/channels/{channel_id}/posts/{post['id']}/translate"

    first = client.post(url, json={"language": "en-US"}, headers=reader)
    assert first.status_code == 200, first.text
    assert first.json() == {"post_id": post["id"], "language": "en", "text": "[en] Bonjour", "cached": False}
    second = client.post(url, json={"language": "en"}, headers=owner)
    assert second.json()["cached"] is True
    assert len(calls) == 1
    assert client.post(url, json={"language": "xx"}, headers=reader).status_code == 400

    # Modifier la publication efface ses traductions.
    client.patch(f"/api/v1/channels/{channel_id}/posts/{post['id']}", json={"text_content": "Salut"}, headers=owner)
    with TestingSessionLocal() as db:
        assert db.query(ChannelPostTranslation).count() == 0


def test_une_chaine_privee_ne_se_traduit_pas_de_l_exterieur(client, monkeypatch):
    monkeypatch.setattr(translation_service, "available", lambda: True)
    owner, _ = _signup(client, "+22895500701")
    outsider, _ = _signup(client, "+22895500702")
    channel = client.post(
        "/api/v1/channels", json={"name": "Grossistes", "is_private": True}, headers=owner
    ).json()
    post = client.post(f"/api/v1/channels/{channel['id']}/posts", json={"text_content": "Prix"}, headers=owner).json()
    response = client.post(
        f"/api/v1/channels/{channel['id']}/posts/{post['id']}/translate", json={"language": "en"}, headers=outsider
    )
    assert response.status_code == 404
