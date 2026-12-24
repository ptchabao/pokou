"""Pokou — communautés : contenant de groupes, avec un groupe d'annonces.

Ce qui est vérifié ici tient surtout à ce qui DISTINGUE une communauté d'un
dossier de groupes : le groupe d'annonces créé avec elle, réservé aux
administrateurs à l'écriture et ouvert à tous ses membres à la lecture.
"""
import re
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.services.auth import otp_service

TEST_DATABASE_URL = "sqlite:///./test_pokou_communities.db"

engine = create_engine(TEST_DATABASE_URL, connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base.metadata.create_all(bind=engine)



def _post(client, group_id, text, headers):
    """Les messages de groupe sont chiffrés de bout en bout : le serveur ne
    reçoit (et ne relit) que du chiffré, à l'époque courante du groupe."""
    group = client.get(f"/api/v1/groups/{group_id}", headers=headers).json()
    epoch = group.get("crypto_epoch", 0)
    me = client.get("/api/v1/auth/me", headers=headers).json()["id"]
    others = [m["user_id"] for m in group.get("members", []) if m["user_id"] != me]
    if others:
        # Comme l'app : remettre d'abord sa clé d'expéditeur aux autres.
        client.post(
            f"/api/v1/groups/{group_id}/sender-key-distributions",
            json={"epoch": epoch, "distributions": [
                {"recipient_id": uid, "encryption": "v1", "ciphertext": "cle", "envelope": {"sid": "s"}}
                for uid in others
            ]},
            headers=headers,
        )
    return client.post(
        f"/api/v1/groups/{group_id}/messages",
        json={"encryption": "sender-key-v1", "ciphertext": text, "crypto_epoch": epoch},
        headers=headers,
    )

def override_get_db():
    try:
        db = TestingSessionLocal()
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
    Base.metadata.drop_all(bind=engine)


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as mock_send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", mock_send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"]


def _create_community(client, headers, name="Marché de Lomé", **extra):
    extra.setdefault("join_approval", False)
    response = client.post("/api/v1/communities", json={"name": name, **extra}, headers=headers)
    assert response.status_code == 200, response.text
    return response.json()


def _announcement_group(community):
    return next(group for group in community["groups"] if group["is_announcement"])


def _accepter_invitations(client, user_ids):
    """Depuis que Pokou INVITE au lieu d'ajouter (migration 20260928), créer un
    groupe avec des membres ne les y met plus : ils reçoivent une invitation.
    Ces tests portent sur le comportement du groupe une fois constitué, pas sur
    le flux d'invitation (test_group_invitations.py) : on rend donc aux membres
    leur place, en acceptant pour eux."""
    from app.core.security import create_access_token

    for user_id in user_ids:
        headers = {"Authorization": f"Bearer {create_access_token({'user_id': user_id})}"}
        for invitation in client.get("/api/v1/groups/invitations", headers=headers).json()["items"]:
            client.post(f"/api/v1/groups/invitations/{invitation['id']}/accept", headers=headers)


def _create_group(client, headers, name, member_phones_and_ids=()):
    for phone, _ in member_phones_and_ids:
        client.post("/api/v1/contacts", json={"phone": phone, "display_name": phone}, headers=headers)
    response = client.post(
        "/api/v1/groups",
        json={"name": name, "member_user_ids": [uid for _, uid in member_phones_and_ids]},
        headers=headers,
    )
    assert response.status_code == 200, response.text
    _accepter_invitations(client, [uid for _, uid in member_phones_and_ids])
    return response.json()


# ─── Création ─────────────────────────────────────────────────────────────────

def test_creating_a_community_creates_its_announcement_group(client):
    """Les deux vont ensemble : sans annonces, une communauté n'aurait aucun
    moyen de s'adresser à tous ses membres — son seul intérêt propre."""
    headers, user_id = _signup(client, "+22898000001")

    community = _create_community(client, headers, "Marché de Lomé")

    assert community["name"] == "Marché de Lomé"
    assert community["my_role"] == "OWNER"
    assert community["can_manage"] is True
    assert community["member_count"] == 1
    announcements = _announcement_group(community)
    assert announcements["name"] == "Annonces"
    assert community["group_count"] == 1


def test_the_announcement_group_comes_first(client):
    headers, _ = _signup(client, "+22898000002")
    group = _create_group(client, headers, "Vendeurs")
    community = _create_community(client, headers, "Marché", group_ids=[group["id"]])

    # C'est le cœur de la communauté : il ne doit pas se perdre dans la liste.
    assert community["groups"][0]["is_announcement"] is True
    assert community["group_count"] == 2


def test_existing_group_can_be_attached_at_creation(client):
    headers, _ = _signup(client, "+22898000003")
    group = _create_group(client, headers, "Vendeurs")

    community = _create_community(client, headers, "Marché", group_ids=[group["id"]])

    names = {g["name"] for g in community["groups"]}
    assert names == {"Annonces", "Vendeurs"}


# ─── Annonces ─────────────────────────────────────────────────────────────────

def test_only_admins_can_post_in_the_announcement_group(client):
    headers_a, _ = _signup(client, "+22898000004")
    headers_b, _ = _signup(client, "+22898000005")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)

    announcements = _announcement_group(community)

    # Le créateur publie.
    posted = _post(client, announcements["id"], "Ouverture à 6h demain", headers_a)
    assert posted.status_code == 200, posted.text

    # Un membre simple ne publie pas — c'est ce qui fait des « annonces ».
    refused = _post(client, announcements["id"], "moi aussi je parle", headers_b)
    assert refused.status_code == 403

    # Mais il lit.
    read = client.get(f"/api/v1/groups/{announcements['id']}/messages", headers=headers_b)
    assert read.status_code == 200
    assert [m["ciphertext"] for m in read.json()["items"]] == ["Ouverture à 6h demain"]


def test_a_promoted_admin_can_post_announcements(client):
    """Un rôle qui ne donnerait pas la parole là où elle compte serait
    purement décoratif."""
    headers_a, _ = _signup(client, "+22898000006")
    headers_b, user_id_b = _signup(client, "+22898000007")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    announcements = _announcement_group(community)

    assert _post(client, announcements["id"], "avant", headers_b).status_code == 403

    promoted = client.put(
        f"/api/v1/communities/{community['id']}/members/{user_id_b}/role",
        json={"role": "ADMIN"},
        headers=headers_a,
    )
    assert promoted.status_code == 200

    assert _post(client, announcements["id"], "après", headers_b).status_code == 200


def test_ordinary_groups_stay_open_to_every_member(client):
    """La règle des annonces ne doit pas fuiter sur les groupes normaux."""
    headers_a, _ = _signup(client, "+22898000008")
    headers_b, user_id_b = _signup(client, "+22898000009")
    group = _create_group(client, headers_a, "Vendeurs", [("+22898000009", user_id_b)])
    _create_community(client, headers_a, "Marché", group_ids=[group["id"]])

    sent = _post(client, group["id"], "bonjour", headers_b)
    assert sent.status_code == 200


# ─── Adhésion ─────────────────────────────────────────────────────────────────

def test_joining_a_community_adds_to_announcements_only(client):
    """Rejoindre la communauté ne fait pas entrer dans TOUS ses groupes : les
    rejoindre reste un choix, un par un."""
    headers_a, _ = _signup(client, "+22898000010")
    headers_b, _ = _signup(client, "+22898000011")
    group = _create_group(client, headers_a, "Vendeurs")
    community = _create_community(client, headers_a, "Marché", group_ids=[group["id"]])
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]

    joined = client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    assert joined.status_code == 200
    assert joined.json()["member_count"] == 2
    assert joined.json()["my_role"] == "MEMBER"

    my_groups = {g["name"] for g in client.get("/api/v1/groups", headers=headers_b).json()["items"]}
    assert my_groups == {"Annonces"}


def test_joining_twice_is_idempotent(client):
    headers_a, _ = _signup(client, "+22898000012")
    headers_b, _ = _signup(client, "+22898000013")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]

    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    second = client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)

    assert second.status_code == 200
    assert second.json()["member_count"] == 2


def test_invite_preview_shows_groups_but_not_members(client):
    """COM-18 : « nom, description, créateur, groupes » — jamais les membres
    ni leurs numéros."""
    headers_a, _ = _signup(client, "+22898000014")
    headers_b, _ = _signup(client, "+22898000015")
    group = _create_group(client, headers_a, "Vendeurs")
    community = _create_community(client, headers_a, "Marché", group_ids=[group["id"]])
    code = community["invite_code"]

    preview = client.get(f"/api/v1/communities/invite/{code}", headers=headers_b).json()

    assert preview["name"] == "Marché"
    assert preview["group_count"] == 2
    assert preview["already_member"] is False
    assert [g["name"] for g in preview["groups"]] == ["Annonces", "Vendeurs"]
    assert "members" not in preview
    assert "22898000014" not in str(preview)


def test_regenerating_the_link_invalidates_the_previous_one(client):
    headers_a, _ = _signup(client, "+22898000016")
    headers_b, _ = _signup(client, "+22898000017")
    community = _create_community(client, headers_a, "Marché")

    old_code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    new_code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]

    assert new_code != old_code
    assert client.post(f"/api/v1/communities/invite/{old_code}/join", headers=headers_b).status_code == 404
    assert client.post(f"/api/v1/communities/invite/{new_code}/join", headers=headers_b).status_code == 200


def test_a_plain_member_cannot_see_or_create_the_invite_link(client):
    headers_a, _ = _signup(client, "+22898000018")
    headers_b, _ = _signup(client, "+22898000019")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)

    assert client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_b
    ).status_code == 403
    seen = client.get(f"/api/v1/communities/{community['id']}", headers=headers_b).json()
    assert seen["invite_code"] is None
    assert seen["can_manage"] is False


# ─── Groupes rattachés ────────────────────────────────────────────────────────

def test_cannot_attach_a_group_you_do_not_administer(client):
    """Sinon n'importe qui absorberait le groupe d'autrui dans sa communauté,
    et en exposerait le nom à tous ses membres."""
    headers_a, _ = _signup(client, "+22898000020")
    headers_b, _ = _signup(client, "+22898000021")
    someone_elses = _create_group(client, headers_b, "Groupe privé de B")
    community = _create_community(client, headers_a, "Marché")

    response = client.post(
        f"/api/v1/communities/{community['id']}/groups",
        json={"group_id": someone_elses["id"]},
        headers=headers_a,
    )
    assert response.status_code == 403


def test_a_group_cannot_belong_to_two_communities(client):
    headers, _ = _signup(client, "+22898000022")
    group = _create_group(client, headers, "Vendeurs")
    _create_community(client, headers, "Marché", group_ids=[group["id"]])
    other = _create_community(client, headers, "Autre communauté")

    response = client.post(
        f"/api/v1/communities/{other['id']}/groups", json={"group_id": group["id"]}, headers=headers
    )
    assert response.status_code == 409


def test_a_group_can_be_created_directly_inside_the_community(client):
    headers, _ = _signup(client, "+22898000023")
    community = _create_community(client, headers, "Marché")

    created = client.post(
        f"/api/v1/communities/{community['id']}/groups", json={"name": "Livreurs"}, headers=headers
    )
    assert created.status_code == 200
    assert created.json()["name"] == "Livreurs"
    assert created.json()["is_announcement"] is False

    detail = client.get(f"/api/v1/communities/{community['id']}", headers=headers).json()
    assert {g["name"] for g in detail["groups"]} == {"Annonces", "Livreurs"}


def test_detaching_a_group_keeps_its_conversation(client):
    headers, _ = _signup(client, "+22898000024")
    group = _create_group(client, headers, "Vendeurs")
    community = _create_community(client, headers, "Marché", group_ids=[group["id"]])
    _post(client, group["id"], "avant", headers)

    detached = client.delete(
        f"/api/v1/communities/{community['id']}/groups/{group['id']}", headers=headers
    )
    assert detached.status_code == 200

    # Le groupe existe toujours, avec son historique.
    still = client.get(f"/api/v1/groups/{group['id']}/messages", headers=headers)
    assert [m["ciphertext"] for m in still.json()["items"]] == ["avant"]
    assert client.get(f"/api/v1/groups/{group['id']}", headers=headers).json()["community_id"] is None


def test_the_announcement_group_cannot_be_detached(client):
    headers, _ = _signup(client, "+22898000025")
    community = _create_community(client, headers, "Marché")
    announcements = _announcement_group(community)

    response = client.delete(
        f"/api/v1/communities/{community['id']}/groups/{announcements['id']}", headers=headers
    )
    assert response.status_code == 400


# ─── Membres et rôles ─────────────────────────────────────────────────────────

def test_an_admin_can_appoint_other_admins_but_not_touch_the_owner(client):
    headers_a, _ = _signup(client, "+22898000026")
    headers_b, user_id_b = _signup(client, "+22898000027")
    headers_c, user_id_c = _signup(client, "+22898000028")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_c)
    client.put(
        f"/api/v1/communities/{community['id']}/members/{user_id_b}/role",
        json={"role": "ADMIN"},
        headers=headers_a,
    )

    response = client.put(
        f"/api/v1/communities/{community['id']}/members/{user_id_c}/role",
        json={"role": "ADMIN"},
        headers=headers_b,
    )
    assert response.status_code == 200
    owner_id = community["created_by"]
    response = client.put(
        f"/api/v1/communities/{community['id']}/members/{owner_id}/role",
        json={"role": "MEMBER"},
        headers=headers_b,
    )
    assert response.status_code == 403


def test_leaving_a_community_also_leaves_its_groups(client):
    """COM-24 : « Tu quittes la communauté et les groupes où tu es »."""
    headers_a, _ = _signup(client, "+22898000029")
    headers_b, user_id_b = _signup(client, "+22898000030")
    group = _create_group(client, headers_a, "Vendeurs", [("+22898000030", user_id_b)])
    community = _create_community(client, headers_a, "Marché", group_ids=[group["id"]])
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)

    left = client.delete(
        f"/api/v1/communities/{community['id']}/members/{user_id_b}", headers=headers_b
    )
    assert left.status_code == 200

    my_groups = {g["name"] for g in client.get("/api/v1/groups", headers=headers_b).json()["items"]}
    assert my_groups == set()
    assert client.get("/api/v1/communities", headers=headers_b).json()["items"] == []


def test_the_owner_cannot_be_removed_by_an_admin(client):
    headers_a, user_id_a = _signup(client, "+22898000031")
    headers_b, user_id_b = _signup(client, "+22898000032")
    community = _create_community(client, headers_a, "Marché")
    code = client.post(
        f"/api/v1/communities/{community['id']}/invite-link", headers=headers_a
    ).json()["invite_code"]
    client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    client.put(
        f"/api/v1/communities/{community['id']}/members/{user_id_b}/role",
        json={"role": "ADMIN"},
        headers=headers_a,
    )

    response = client.delete(
        f"/api/v1/communities/{community['id']}/members/{user_id_a}", headers=headers_b
    )
    assert response.status_code == 403


# ─── Modification et cloisonnement ────────────────────────────────────────────

def test_admins_can_rename_and_describe_the_community(client):
    headers, _ = _signup(client, "+22898000033")
    community = _create_community(client, headers, "Marché")

    updated = client.patch(
        f"/api/v1/communities/{community['id']}",
        json={"name": "Grand marché", "description": "Vendeurs et livreurs du centre"},
        headers=headers,
    )
    assert updated.status_code == 200
    assert updated.json()["name"] == "Grand marché"
    assert updated.json()["description"] == "Vendeurs et livreurs du centre"


def test_a_non_member_sees_nothing_of_a_community(client):
    headers_a, _ = _signup(client, "+22898000034")
    headers_b, _ = _signup(client, "+22898000035")
    community = _create_community(client, headers_a, "Marché")

    assert client.get(f"/api/v1/communities/{community['id']}", headers=headers_b).status_code == 403
    assert client.patch(
        f"/api/v1/communities/{community['id']}", json={"name": "Détourné"}, headers=headers_b
    ).status_code == 403
    assert client.get("/api/v1/communities", headers=headers_b).json()["items"] == []


def test_an_empty_name_is_rejected(client):
    headers, _ = _signup(client, "+22898000036")
    community = _create_community(client, headers, "Marché")
    assert client.patch(
        f"/api/v1/communities/{community['id']}", json={"name": "   "}, headers=headers
    ).status_code == 400


def test_community_endpoints_require_authentication(client):
    assert client.get("/api/v1/communities").status_code in (401, 403)
    assert client.post("/api/v1/communities", json={"name": "x"}).status_code in (401, 403)


def test_the_community_photo_loads_for_its_members_and_for_nobody_else(client):
    """Même règle que la photo d'un groupe (voir test_pokou_groups) : réservée
    aux membres. Sans branche dédiée dans media.py::_can_access, elle ne se
    chargeait que pour son auteur."""
    headers_owner, _ = _signup(client, "+22893000090")
    headers_stranger, _ = _signup(client, "+22893000091")
    community = _create_community(client, headers_owner, name="Marché de Tokoin")

    media_id = client.post(
        "/api/v1/media/upload",
        data={"message_type": "IMAGE"},
        files={"file": ("logo.jpg", b"des-octets", "image/jpeg")},
        headers=headers_owner,
    ).json()["id"]
    updated = client.patch(
        f"/api/v1/communities/{community['id']}",
        json={"avatar_media_id": media_id},
        headers=headers_owner,
    )
    assert updated.status_code == 200, updated.text
    assert updated.json()["avatar"]["id"] == media_id

    assert client.get(f"/api/v1/media/{media_id}", headers=headers_owner).status_code == 200
    assert client.get(f"/api/v1/media/{media_id}", headers=headers_stranger).status_code == 404


# ─── Maquette COM-1 à COM-25 ──────────────────────────────────────────────────

def _member(client, phone):
    return _signup(client, phone)


def test_attaching_a_group_enrolls_its_members(client):
    """COM-6 : « tous les membres des groupes ajoutés reçoivent les
    annonces »."""
    headers_a, _ = _signup(client, "+22898100001")
    headers_b, user_b = _signup(client, "+22898100002")
    group = _create_group(client, headers_a, "CM1", [("+22898100002", user_b)])
    community = _create_community(client, headers_a, "Parents", group_ids=[group["id"]])
    assert community["member_count"] == 2
    seen = client.get(f"/api/v1/communities/{community['id']}", headers=headers_b).json()
    announcements = next(g for g in seen["groups"] if g["is_announcement"])
    assert announcements["is_member"] is True


def test_name_is_limited_to_fifty_characters(client):
    headers, _ = _signup(client, "+22898100003")
    response = client.post("/api/v1/communities", json={"name": "x" * 51}, headers=headers)
    assert response.status_code == 422


def test_the_invite_link_exists_from_creation(client):
    headers, _ = _signup(client, "+22898100004")
    community = _create_community(client, headers)
    assert community["invite_code"]


def test_join_approval_creates_a_request_that_an_admin_accepts(client):
    headers_a, _ = _signup(client, "+22898100005")
    headers_b, user_b = _signup(client, "+22898100006")
    community = _create_community(client, headers_a, "Parents", join_approval=True)
    code = community["invite_code"]

    pending = client.post(f"/api/v1/communities/invite/{code}/join", headers=headers_b)
    assert pending.status_code == 202
    assert client.get(f"/api/v1/communities/{community['id']}", headers=headers_b).status_code == 403

    # Un membre simple ne voit pas les demandes.
    requests = client.get(f"/api/v1/communities/{community['id']}/requests", headers=headers_a).json()
    assert [r["user_id"] for r in requests["members"]] == [user_b]
    assert "22898100006" not in str(requests)
    detail = client.get(f"/api/v1/communities/{community['id']}", headers=headers_a).json()
    assert detail["pending_count"] == 1

    decided = client.post(
        f"/api/v1/communities/{community['id']}/requests/{requests['members'][0]['id']}",
        json={"approve": True},
        headers=headers_a,
    )
    assert decided.status_code == 200
    assert client.get(f"/api/v1/communities/{community['id']}", headers=headers_b).status_code == 200


def test_a_member_cannot_decide_requests(client):
    headers_a, _ = _signup(client, "+22898100007")
    headers_b, _ = _signup(client, "+22898100008")
    community = _create_community(client, headers_a)
    client.post(f"/api/v1/communities/invite/{community['invite_code']}/join", headers=headers_b)
    assert client.get(f"/api/v1/communities/{community['id']}/requests", headers=headers_b).status_code == 403
    assert client.get(f"/api/v1/communities/{community['id']}/members", headers=headers_b).status_code == 403
    assert client.patch(
        f"/api/v1/communities/{community['id']}", json={"join_approval": False}, headers=headers_b
    ).status_code == 403


def test_members_list_shows_masked_numbers_and_groups_to_admins(client):
    headers_a, _ = _signup(client, "+22898100009")
    headers_b, user_b = _signup(client, "+22898100010")
    group = _create_group(client, headers_a, "CM1", [("+22898100010", user_b)])
    community = _create_community(client, headers_a, group_ids=[group["id"]])

    items = client.get(f"/api/v1/communities/{community['id']}/members", headers=headers_a).json()["items"]
    assert items[0]["role"] == "OWNER"
    member = next(i for i in items if i["user_id"] == user_b)
    assert member["groups"] == ["CM1"]
    assert member["phone_masked"] and "22898100010" not in member["phone_masked"]


def test_removing_a_member_removes_them_from_the_groups(client):
    headers_a, _ = _signup(client, "+22898100011")
    headers_b, user_b = _signup(client, "+22898100012")
    group = _create_group(client, headers_a, "CM1", [("+22898100012", user_b)])
    community = _create_community(client, headers_a, group_ids=[group["id"]])

    removed = client.delete(f"/api/v1/communities/{community['id']}/members/{user_b}", headers=headers_a)
    assert removed.status_code == 200
    assert client.get("/api/v1/groups", headers=headers_b).json()["items"] == []


def test_the_owner_cannot_leave_an_active_community(client):
    headers_a, user_a = _signup(client, "+22898100013")
    community = _create_community(client, headers_a)
    response = client.delete(f"/api/v1/communities/{community['id']}/members/{user_a}", headers=headers_a)
    assert response.status_code == 400


def test_joining_open_and_on_request_groups(client):
    headers_a, _ = _signup(client, "+22898100014")
    headers_b, _ = _signup(client, "+22898100015")
    community = _create_community(client, headers_a)
    open_group = client.post(
        f"/api/v1/communities/{community['id']}/groups", json={"name": "Entraide"}, headers=headers_a
    ).json()
    closed = client.post(
        f"/api/v1/communities/{community['id']}/groups", json={"name": "Bureau"}, headers=headers_a
    ).json()
    client.patch(f"/api/v1/groups/{closed['id']}/settings", json={"join_approval": True}, headers=headers_a)
    client.post(f"/api/v1/communities/invite/{community['invite_code']}/join", headers=headers_b)

    preview = client.get(
        f"/api/v1/communities/{community['id']}/groups/{open_group['id']}", headers=headers_b
    ).json()
    assert preview["creator_name"] and preview["is_member"] is False

    joined = client.post(
        f"/api/v1/communities/{community['id']}/groups/{open_group['id']}/join", headers=headers_b
    )
    assert joined.status_code == 200 and joined.json()["is_member"] is True

    asked = client.post(f"/api/v1/communities/{community['id']}/groups/{closed['id']}/join", headers=headers_b)
    assert asked.status_code in (200, 202)


def test_a_non_member_cannot_join_a_community_group(client):
    headers_a, _ = _signup(client, "+22898100016")
    headers_b, _ = _signup(client, "+22898100017")
    community = _create_community(client, headers_a)
    group = client.post(
        f"/api/v1/communities/{community['id']}/groups", json={"name": "Entraide"}, headers=headers_a
    ).json()
    response = client.post(f"/api/v1/communities/{community['id']}/groups/{group['id']}/join", headers=headers_b)
    assert response.status_code == 403


def test_members_propose_groups_and_an_admin_validates(client):
    headers_a, _ = _signup(client, "+22898100018")
    headers_b, _ = _signup(client, "+22898100019")
    community = _create_community(client, headers_a)
    client.post(f"/api/v1/communities/invite/{community['invite_code']}/join", headers=headers_b)
    own = _create_group(client, headers_b, "Club de lecture")

    refused = client.post(
        f"/api/v1/communities/{community['id']}/proposals", json={"group_id": own["id"]}, headers=headers_b
    )
    assert refused.status_code == 403

    client.patch(f"/api/v1/communities/{community['id']}", json={"members_propose_groups": True}, headers=headers_a)
    proposed = client.post(
        f"/api/v1/communities/{community['id']}/proposals", json={"group_id": own["id"]}, headers=headers_b
    )
    assert proposed.status_code == 202
    proposals = client.get(f"/api/v1/communities/{community['id']}/requests", headers=headers_a).json()["groups"]
    assert proposals[0]["name"] == "Club de lecture"
    accepted = client.post(
        f"/api/v1/communities/{community['id']}/proposals/{proposals[0]['id']}",
        json={"approve": True},
        headers=headers_a,
    )
    assert accepted.status_code == 200
    detail = client.get(f"/api/v1/communities/{community['id']}", headers=headers_a).json()
    assert "Club de lecture" in [g["name"] for g in detail["groups"]]


def test_only_the_owner_deactivates_and_groups_stay(client):
    headers_a, _ = _signup(client, "+22898100020")
    headers_b, user_b = _signup(client, "+22898100021")
    community = _create_community(client, headers_a)
    group = client.post(
        f"/api/v1/communities/{community['id']}/groups", json={"name": "Entraide"}, headers=headers_a
    ).json()
    client.post(f"/api/v1/communities/invite/{community['invite_code']}/join", headers=headers_b)
    client.put(
        f"/api/v1/communities/{community['id']}/members/{user_b}/role", json={"role": "ADMIN"}, headers=headers_a
    )
    assert client.post(f"/api/v1/communities/{community['id']}/deactivate", headers=headers_b).status_code == 403

    done = client.post(f"/api/v1/communities/{community['id']}/deactivate", headers=headers_a)
    assert done.status_code == 200
    # Le groupe reste, indépendant.
    assert client.get(f"/api/v1/groups/{group['id']}", headers=headers_a).json()["community_id"] is None
    # Le lien ne marche plus, et la communauté sort de la liste.
    assert client.get(
        f"/api/v1/communities/invite/{community['invite_code']}", headers=headers_b
    ).status_code == 404
    assert client.get("/api/v1/communities", headers=headers_a).json()["items"] == []
    # Annonces en lecture seule, administrateurs compris.
    announcements = _announcement_group(community)
    assert _post(client, announcements["id"], "encore ?", headers_a).status_code == 403


def test_arrival_event_never_carries_a_phone_number(client):
    headers_a, _ = _signup(client, "+22898100022")
    headers_b, _ = _signup(client, "+22898100023")
    community = _create_community(client, headers_a)
    sent = []

    async def fake_send(user_id, event):
        sent.append(event)
        return True

    with patch("app.api.v1.communities.communities.manager.send_to_user", side_effect=fake_send):
        client.post(f"/api/v1/communities/invite/{community['invite_code']}/join", headers=headers_b)
    arrivals = [e for e in sent if e["type"] == "community:member:added"]
    assert arrivals
    assert "22898100023" not in str(arrivals)


def test_group_detail_carries_its_community_name_and_private_replies(client):
    """COM-22 écrit le nom de la communauté sous celui du groupe, et COM-20
    n'offre « Répondre en privé » que si le réglage de COM-11 est actif."""
    headers, _ = _signup(client, "+22898000091")
    community = _create_community(client, headers, name="Parents des Flamboyants")
    announcements = _announcement_group(community)
    detail = client.get(f"/api/v1/groups/{announcements['id']}", headers=headers).json()
    assert detail["community_name"] == "Parents des Flamboyants"
    assert detail["community_private_replies"] is True

    client.patch(f"/api/v1/communities/{community['id']}", json={"private_replies": False}, headers=headers)
    detail = client.get(f"/api/v1/groups/{announcements['id']}", headers=headers).json()
    assert detail["community_private_replies"] is False

    plain = _create_group(client, headers, "Voisins")
    detail = client.get(f"/api/v1/groups/{plain['id']}", headers=headers).json()
    assert detail["community_name"] is None
    assert detail["community_private_replies"] is None
