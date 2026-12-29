"""Âge des utilisateurs, modules réservés aux 18 ans, contrôle parental, Griot.

Maquette du 21 décembre 2026, section 22. Les règles testées ici :

- la date de naissance est demandée à l'inscription, calculée côté serveur,
  corrigeable une seule fois, et JAMAIS renvoyée ;
- Kory, Assimé, Honam et Pokou certifié répondent 403 (explicite) aux mineurs ;
- 13-17 ans : le parent lie le compte par un code, crée son PIN, règle les
  restrictions, reçoit des alertes ; il ne lit jamais les messages ;
- moins de 13 ans : contacts approuvés un par un, messages et appels seulement ;
- Griot : CRUD console, lecture pour tous, rien tant que rien n'est publié.
"""
import re
from datetime import date, datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import GriotEpisode, MediaAsset, User, UserRole
from app.models.parental import ParentalLink
from app.services.auth import otp_service
from app.services.parental import service as parental
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_griot_age.db", connect_args={"check_same_thread": False})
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
    yield TestClient(app)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _signup(client, phone, role=None, years=None, name=None):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    uid = body["user"]["id"]
    with TestingSessionLocal() as db:
        values = {}
        if role:
            values[User.role] = role
        if years is not None:
            today = date.today()
            values[User.birth_date] = date(today.year - years, 1, 1) if (today.month, today.day) > (1, 1) else date(today.year - years - 1, 1, 1)
        if name:
            values[User.full_name] = name
        if values:
            db.query(User).filter(User.id == uid).update(values)
            db.commit()
    if role:
        return console_bearer(TestingSessionLocal, uid), uid
    return {"Authorization": f"Bearer {body['access_token']}"}, uid


# ── Âge ──────────────────────────────────────────────────────────────────


def test_calcul_de_l_age_et_des_tranches():
    today = date(2026, 12, 24)
    assert parental.age_on(date(2008, 12, 24), today) == 18
    assert parental.age_on(date(2008, 12, 25), today) == 17
    assert parental.age_on(date(2013, 12, 25), today) == 12

    class U:
        birth_date = None

    assert parental.age_group_of(U()) == "unknown"
    U.birth_date = date.today().replace(year=date.today().year - 14) - timedelta(days=1)
    assert parental.age_group_of(U()) == "teen"
    U.birth_date = date.today().replace(year=date.today().year - 10) - timedelta(days=1)
    assert parental.age_group_of(U()) == "child"
    U.birth_date = date.today().replace(year=date.today().year - 30)
    assert parental.age_group_of(U()) == "adult"


def test_date_de_naissance_stockee_jamais_renvoyee_et_corrigee_une_fois(client):
    headers, uid = _signup(client, "+22890900001")
    me = client.get("/api/v1/auth/me", headers=headers).json()
    assert me["needs_birth_date"] is True and me["age_group"] == "unknown"

    response = client.patch("/api/v1/auth/me", json={"birth_date": "2012-03-12"}, headers=headers)
    assert response.status_code == 200, response.text
    body = response.json()
    assert body["age_group"] in {"teen", "child"} and body["needs_birth_date"] is False
    assert "birth_date" not in body and "2012" not in response.text
    assert body["can_correct_birth_date"] is True
    with TestingSessionLocal() as db:
        assert db.get(User, uid).birth_date == date(2012, 3, 12)

    # Une seule correction…
    assert client.patch("/api/v1/auth/me", json={"birth_date": "1990-05-01"}, headers=headers).status_code == 200
    refus = client.patch("/api/v1/auth/me", json={"birth_date": "1991-05-01"}, headers=headers)
    assert refus.status_code == 403
    assert refus.json()["detail"]["code"] == "birth_date_locked"
    assert client.get("/api/v1/auth/me", headers=headers).json()["age_group"] == "adult"

    # Date invalide ou future.
    other, _ = _signup(client, "+22890900002")
    assert client.patch("/api/v1/auth/me", json={"birth_date": "pas-une-date"}, headers=other).status_code == 422
    assert client.patch("/api/v1/auth/me", json={"birth_date": "2999-01-01"}, headers=other).status_code == 422


# ── 403 sur les modules réservés aux 18 ans ─────────────────────────────

ADULT_ONLY = ["/api/v1/kory/pots", "/api/v1/marketplace", "/api/v1/certified/me", "/api/v1/honam/orders"]


@pytest.mark.parametrize("years", [10, 15, 17])
def test_les_mineurs_ont_un_403_explicite_sur_les_modules_18_plus(client, years):
    headers, _ = _signup(client, f"+2289091{years:04d}", years=years)
    for path in ADULT_ONLY:
        response = client.get(path, headers=headers)
        assert response.status_code == 403, (path, response.status_code)
        detail = response.json()["detail"]
        assert detail["code"] == "age_restricted" and detail["min_age"] == 18


def test_un_majeur_ou_un_compte_sans_date_passe(client):
    adult, _ = _signup(client, "+22890920001", years=25)
    unknown, _ = _signup(client, "+22890920002")
    for headers in (adult, unknown):
        response = client.get("/api/v1/kory/pots", headers=headers)
        assert response.status_code != 403, response.text


# ── Contrôle parental ───────────────────────────────────────────────────


def _msg(client, headers, recipient_id, phone, content="x"):
    # Le numéro présenté est ce qui rend la personne joignable (voir
    # `_require_reachable`) ; le contrôle parental vient en plus.
    return client.post(
        "/api/v1/messages",
        json={"recipient_id": recipient_id, "recipient_phone": phone, "content": content},
        headers=headers,
    )


def _link_parent(client, child_headers, parent_headers, pin="123456", **settings):
    code = client.post("/api/v1/parental/pairing", headers=child_headers).json()["code"]
    info = client.get(f"/api/v1/parental/lookup/{code}", headers=parent_headers)
    assert info.status_code == 200, info.text
    response = client.post(
        "/api/v1/parental/confirm",
        json={"code": code, "is_parent": True, "is_adult": True, "pin": pin, "settings": settings},
        headers=parent_headers,
    )
    assert response.status_code == 200, response.text
    return response.json()["link_id"]


def test_un_adolescent_sans_parent_est_verrouille(client):
    teen, _ = _signup(client, "+22890930001", years=15)
    friend, friend_id = _signup(client, "+22890930002", years=30)
    response = _msg(client, teen, friend_id, "+22890930002", "salut")
    assert response.status_code == 403
    assert response.json()["detail"]["code"] == "parental_required"
    assert client.get("/api/v1/status/feed", headers=teen).status_code == 403


def test_liaison_par_code_pin_et_reglages(client):
    teen, teen_id = _signup(client, "+22890940001", years=14, name="Elom K.")
    parent, parent_id = _signup(client, "+22890940002", years=40, name="Afi K.")

    assert client.get("/api/v1/parental/me", headers=teen).json()["status"] == "none"
    code = client.post("/api/v1/parental/pairing", headers=teen).json()["code"]
    assert client.get("/api/v1/parental/me", headers=teen).json()["status"] == "pending"

    # Le parent doit confirmer les deux cases, et le code doit être valable.
    assert client.post("/api/v1/parental/confirm", json={
        "code": code, "is_parent": True, "is_adult": False, "pin": "123456"}, headers=parent).status_code == 422
    assert client.post("/api/v1/parental/confirm", json={
        "code": "ZZZZZZZZ", "is_parent": True, "is_adult": True, "pin": "123456"}, headers=parent).status_code == 404
    # Un PIN de 6 chiffres.
    assert client.post("/api/v1/parental/confirm", json={
        "code": code, "is_parent": True, "is_adult": True, "pin": "12ab56"}, headers=parent).status_code == 400
    # Un mineur ne peut pas être le parent.
    other_teen, _ = _signup(client, "+22890940003", years=16)
    assert client.get(f"/api/v1/parental/lookup/{code}", headers=other_teen).status_code == 403

    link_id = _link_parent(client, teen, parent, pin="654321", who_can_contact="APPROVED", allow_statuses=False)
    state = client.get("/api/v1/parental/me", headers=teen).json()
    assert state["status"] == "active" and state["parent_name"] == "Afi K."
    assert state["settings"]["who_can_contact"] == "APPROVED" and state["settings"]["allow_statuses"] is False

    # Le code est à usage unique.
    assert client.get(f"/api/v1/parental/lookup/{code}", headers=parent).status_code == 404

    # Réglages : protégés par le PIN.
    body = {"pin": "000000", "settings": {"who_can_contact": "CONTACTS"}}
    wrong = client.put(f"/api/v1/parental/children/{link_id}/settings", json=body, headers=parent)
    assert wrong.status_code == 403 and wrong.json()["detail"]["code"] == "pin_wrong"
    body["pin"] = "654321"
    assert client.put(f"/api/v1/parental/children/{link_id}/settings", json=body, headers=parent).status_code == 200

    # L'enfant durcit seul, mais n'assouplit pas.
    tighten = client.put("/api/v1/parental/me/settings", json={"who_can_contact": "APPROVED", "allow_griot": False}, headers=teen)
    assert tighten.status_code == 200
    loosen = client.put("/api/v1/parental/me/settings", json={"who_can_contact": "APPROVED", "allow_griot": True}, headers=teen)
    assert loosen.status_code == 403 and loosen.json()["detail"]["code"] == "pin_required"

    # Le parent voit l'enfant, sans aucun message.
    children = client.get("/api/v1/parental/children", headers=parent).json()["items"]
    assert len(children) == 1 and children[0]["child"]["name"] == "Elom K."
    assert "messages" not in children[0]
    assert children[0]["child"]["age"] == 14

    # Les autres ne voient pas ce lien.
    stranger, _ = _signup(client, "+22890940009", years=33)
    assert client.get("/api/v1/parental/children", headers=stranger).json()["items"] == []
    assert client.put(f"/api/v1/parental/children/{link_id}/settings",
                      json={"pin": "654321", "settings": {}}, headers=stranger).status_code == 404

    # Cinq PIN faux verrouillent.
    for _ in range(5):
        client.post(f"/api/v1/parental/children/{link_id}/verify-pin", json={"pin": "111111"}, headers=parent)
    locked = client.post(f"/api/v1/parental/children/{link_id}/verify-pin", json={"pin": "654321"}, headers=parent)
    assert locked.status_code == 403 and locked.json()["detail"]["code"] == "pin_locked"


def test_restrictions_appliquees_cote_serveur_et_demandes(client):
    teen, teen_id = _signup(client, "+22890950001", years=15, name="Elom K.")
    parent, parent_id = _signup(client, "+22890950002", years=40, name="Afi K.")
    stranger, stranger_id = _signup(client, "+22890950003", years=30, name="Yawa A.")
    link_id = _link_parent(client, teen, parent, who_can_contact="APPROVED", allow_statuses=False, allow_groups=False)

    # Services fermés par le parent.
    assert client.get("/api/v1/status/feed", headers=teen).status_code == 403
    assert client.get("/api/v1/groups", headers=teen).status_code == 403

    # Le parent peut écrire à l'enfant ; un inconnu non.
    assert _msg(client, parent, teen_id, "+22890950001", "coucou").status_code == 200
    blocked = _msg(client, stranger, teen_id, "+22890950001", "salut")
    assert blocked.status_code == 403 and blocked.json()["detail"]["code"] == "parental_blocked"

    # La demande est mémorisée ; l'enfant la soumet à son parent.
    request_id = client.get("/api/v1/parental/me", headers=teen).json()["requests"][0]["id"]
    assert client.get("/api/v1/parental/children", headers=parent).json()["items"][0]["requests"] == []
    assert client.post(f"/api/v1/parental/me/requests/{request_id}/ask", headers=teen).status_code == 200
    asked = client.get("/api/v1/parental/children", headers=parent).json()["items"][0]["requests"]
    assert len(asked) == 1 and asked[0]["other"]["id"] == stranger_id

    # Sans PIN, pas de décision.
    wrong = client.post(f"/api/v1/parental/children/{link_id}/requests/{request_id}/decide",
                        json={"pin": "999999", "approve": True}, headers=parent)
    assert wrong.status_code == 403
    ok = client.post(f"/api/v1/parental/children/{link_id}/requests/{request_id}/decide",
                     json={"pin": "123456", "approve": True}, headers=parent)
    assert ok.status_code == 200
    assert _msg(client, stranger, teen_id, "+22890950001", "salut").status_code == 200

    # L'adolescent écrit à son tour à une personne non approuvée : refus, demande « posée ».
    third, third_id = _signup(client, "+22890950004", years=30)
    pending = _msg(client, teen, third_id, "+22890950004", "salut")
    assert pending.status_code == 403 and pending.json()["detail"]["code"] == "parental_pending"
    assert len(client.get("/api/v1/parental/children", headers=parent).json()["items"][0]["requests"]) == 1


def test_les_contacts_de_l_adolescent_passent_s_il_n_est_pas_en_mode_approuve_et_alertent_le_parent(client):
    teen, teen_id = _signup(client, "+22890960001", years=16, name="Elom K.")
    parent, _ = _signup(client, "+22890960002", years=41)
    friend, friend_id = _signup(client, "+22890960003", years=27)
    _link_parent(client, teen, parent)  # défaut : ses contacts

    assert _msg(client, teen, friend_id, "+22890960003", "x").status_code == 403
    added = client.post("/api/v1/contacts", json={"phone": "+22890960003", "display_name": "Yao K."}, headers=teen)
    assert added.status_code == 200, added.text
    assert _msg(client, teen, friend_id, "+22890960003", "x").status_code == 200

    # Alertes : nouveau contact, changement de nom — jamais de contenu de message.
    client.put("/api/v1/users/me/profile", json={"full_name": "Elom Kodjo"}, headers=teen)
    alerts = client.get("/api/v1/parental/children", headers=parent).json()["items"][0]["alerts"]
    kinds = {a["kind"]: a["detail"] for a in alerts}
    assert kinds["new_contact"] == "Yao K." and kinds["name_changed"] == "Elom Kodjo"
    assert "x" not in {a["detail"] for a in alerts}

    # Le profil d'un mineur n'est jamais visible de « tout le monde ».
    with TestingSessionLocal() as db:
        assert str(db.get(User, teen_id).privacy_profile_photo) == "CONTACTS"


def test_moins_de_13_ans_compte_gere_par_le_parent(client):
    child, child_id = _signup(client, "+22890970001", years=10, name="Mawuli")
    parent, parent_id = _signup(client, "+22890970002", years=36, name="Maman")
    stranger, stranger_id = _signup(client, "+22890970003", years=30)

    # Avant le lien : rien du tout.
    resp = _msg(client, child, parent_id, "+22890970002", "x")
    assert resp.status_code == 403 and resp.json()["detail"]["code"] == "managed_required"

    # Même si le parent règle « ses contacts », un enfant de moins de 13 ans
    # n'a QUE des contacts approuvés ; statuts, groupes et Baba sont fermés.
    _link_parent(client, child, parent, who_can_contact="CONTACTS", allow_statuses=True, allow_groups=True, allow_baba=True)
    state = client.get("/api/v1/parental/me", headers=child).json()
    assert state["age_group"] == "child"
    assert state["settings"]["who_can_contact"] == "APPROVED"
    assert state["settings"]["allow_statuses"] is False and state["settings"]["allow_groups"] is False
    assert client.get("/api/v1/status/feed", headers=child).status_code == 403
    assert client.get("/api/v1/baba/status", headers=child).status_code == 403
    assert _msg(client, child, parent_id, "+22890970002", "x").status_code == 200
    assert _msg(client, child, stranger_id, "+22890970003", "x").status_code == 403
    # Les modules 18+ restent fermés.
    assert client.get("/api/v1/kory/pots", headers=child).status_code == 403


def test_le_controle_s_arrete_a_18_ans(client):
    teen, teen_id = _signup(client, "+22890980001", years=15)
    parent, _ = _signup(client, "+22890980002", years=40)
    _link_parent(client, teen, parent)
    with TestingSessionLocal() as db:
        db.query(User).filter(User.id == teen_id).update({User.birth_date: date.today().replace(year=date.today().year - 19)})
        db.commit()
    assert client.get("/api/v1/kory/pots", headers=teen).status_code != 403
    assert client.get("/api/v1/parental/me", headers=teen).json()["status"] == "none"
    assert client.get("/api/v1/parental/children", headers=parent).json()["items"] == []
    with TestingSessionLocal() as db:
        assert db.query(ParentalLink).filter(ParentalLink.child_id == teen_id).one().status == "ENDED"


# ── Griot ───────────────────────────────────────────────────────────────


def _media(db, uploader_id, mime):
    asset = MediaAsset(uploader_id=uploader_id, storage_path=f"x/{mime}", mime_type=mime, size_bytes=10, original_filename="f")
    db.add(asset)
    db.commit()
    return asset.id


def test_griot_sans_rien_de_publie_n_affiche_rien(client):
    user, _ = _signup(client, "+22890990001", years=30)
    assert client.get("/api/v1/griot/latest", headers=user).json() == {"episode": None}
    body = client.get("/api/v1/griot", headers=user).json()
    assert body["series"] == [] and body["episodes"] == [] and body["continue"] is None

    # Un brouillon n'apparaît pas non plus.
    admin, _ = _signup(client, "+22890990002", UserRole.ADMIN)
    series = client.post("/api/v1/admin/griot/series", json={"title": "Contes", "is_published": True}, headers=admin).json()
    client.post(f"/api/v1/admin/griot/series/{series['id']}/episodes",
                json={"title": "Brouillon", "youtube_url": "https://youtu.be/abcdefghijk"}, headers=admin)
    assert client.get("/api/v1/griot/latest", headers=user).json()["episode"] is None


def test_griot_console_et_lecture(client):
    admin, admin_id = _signup(client, "+22890991001", UserRole.ADMIN)
    viewer, _ = _signup(client, "+22890991002", UserRole.VIEWER)
    user, _ = _signup(client, "+22890991003", years=30)
    teen, _ = _signup(client, "+22890991004", years=15)

    with TestingSessionLocal() as db:
        thumb = _media(db, admin_id, "image/png")
        video = _media(db, admin_id, "video/mp4")
        pdf = _media(db, admin_id, "application/pdf")

    # Permissions : le lecteur voit, ne gère pas ; l'utilisateur n'a rien.
    assert client.get("/api/v1/admin/griot/series", headers=user).status_code == 403
    assert client.get("/api/v1/admin/griot/series", headers=viewer).status_code == 200
    assert client.post("/api/v1/admin/griot/series", json={"title": "x"}, headers=viewer).status_code == 403

    series = client.post("/api/v1/admin/griot/series", json={
        "title": "Grandes figures", "description": "Histoires", "thumbnail_media_id": thumb,
        "position": 1, "is_published": True}, headers=admin)
    assert series.status_code == 200, series.text
    sid = series.json()["id"]
    assert client.post("/api/v1/admin/griot/series", json={"title": "x", "thumbnail_media_id": pdf}, headers=admin).status_code == 400

    # Épisode : lien YouTube valide, vidéo téléversée, ou rien (brouillon seulement).
    bad = client.post(f"/api/v1/admin/griot/series/{sid}/episodes",
                      json={"title": "E", "youtube_url": "https://exemple.com/x"}, headers=admin)
    assert bad.status_code == 422
    no_source = client.post(f"/api/v1/admin/griot/series/{sid}/episodes",
                            json={"title": "E", "is_published": True}, headers=admin)
    assert no_source.status_code == 400
    first = client.post(f"/api/v1/admin/griot/series/{sid}/episodes", json={
        "title": "La reine Abla Pokou", "youtube_url": "https://www.youtube.com/watch?v=abcdefghijk",
        "duration_seconds": 480, "thumbnail_media_id": thumb, "is_published": True}, headers=admin)
    assert first.status_code == 200, first.text
    assert first.json()["number"] == 1 and first.json()["published_at"]
    second = client.post(f"/api/v1/admin/griot/series/{sid}/episodes", json={
        "title": "Pourquoi nos noms ont un sens", "video_media_id": video, "is_published": True}, headers=admin)
    assert second.status_code == 200 and second.json()["number"] == 2

    latest = client.get("/api/v1/griot/latest", headers=user).json()["episode"]
    assert latest["title"] == "Pourquoi nos noms ont un sens" and latest["series_title"] == "Grandes figures"

    listing = client.get("/api/v1/griot", headers=user).json()
    assert [s["title"] for s in listing["series"]] == ["Grandes figures"]
    assert listing["series"][0]["episodes_count"] == 2
    assert {e["title"] for e in listing["episodes"]} == {"La reine Abla Pokou", "Pourquoi nos noms ont un sens"}
    episode = client.get(f"/api/v1/griot/episodes/{first.json()['id']}", headers=user)
    assert episode.status_code == 200 and episode.json()["youtube_url"].startswith("https://www.youtube.com/")

    # Griot est pour tous les âges : un adolescent sous contrôle le voit aussi (c'est ouvert par défaut).
    assert client.get("/api/v1/griot/latest", headers=teen).json()["episode"] is not None

    # Les médias d'un épisode publié se lisent par tous ; un brouillon, non.
    from app.api.v1.griot.griot import is_griot_media
    from app.api.v1.media.media import _can_access

    with TestingSessionLocal() as db:
        assert is_griot_media(db, thumb) and is_griot_media(db, video)
        assert _can_access(db, db.get(MediaAsset, video), user_id=999999)
    client.put(f"/api/v1/admin/griot/episodes/{second.json()['id']}", json={
        "title": "Pourquoi nos noms ont un sens", "video_media_id": video, "is_published": False}, headers=admin)
    with TestingSessionLocal() as db:
        assert not is_griot_media(db, video)
        assert not _can_access(db, db.get(MediaAsset, video), user_id=999999)
    assert client.get("/api/v1/griot/latest", headers=user).json()["episode"]["title"] == "La reine Abla Pokou"
    assert client.get(f"/api/v1/griot/episodes/{second.json()['id']}", headers=user).status_code == 404

    # Une série dépubliée cache tous ses épisodes.
    client.put(f"/api/v1/admin/griot/series/{sid}", json={"title": "Grandes figures", "is_published": False}, headers=admin)
    assert client.get("/api/v1/griot/latest", headers=user).json()["episode"] is None
    assert client.get("/api/v1/griot", headers=user).json()["episodes"] == []

    # Suppression.
    assert client.delete(f"/api/v1/admin/griot/episodes/{first.json()['id']}", headers=admin).status_code == 200
    assert client.delete(f"/api/v1/admin/griot/series/{sid}", headers=admin).status_code == 200
    with TestingSessionLocal() as db:
        assert db.query(GriotEpisode).count() == 0  # supprimés avec leur série
