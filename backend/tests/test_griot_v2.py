"""Griot, évolutions 2 à 6 (maquette du 28 déc.).

Catégories, langue et mots-clés renseignés depuis la console ; reprise de la
lecture, « Vu », « Ma liste » et vues par personne ; interrupteur `griot_v2`
allumé par défaut, qui ramène l'application à Griot 1 (et les routes de
progression à 404) quand la console l'éteint ; contrôle parental respecté.
"""
from app.models import GriotEpisode, GriotProgress, UserRole
from tests.test_griot_age import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _link_parent,
    _signup,
    client,
)


def _catalogue(client, admin):
    series = client.post("/api/v1/admin/griot/series", json={
        "title": "Comptines africaines", "category": "Comptines", "position": 1, "is_published": True,
    }, headers=admin)
    assert series.status_code == 200, series.text
    assert series.json()["category"] == "Comptines"
    sid = series.json()["id"]
    ids = []
    for n, (title, language, duration) in enumerate(
        [("Chéché kulé", "Éwé", 120), ("Olélé", "Français", 180), ("Pilon pam pam", "Mina", 180)], start=1,
    ):
        response = client.post(f"/api/v1/admin/griot/series/{sid}/episodes", json={
            "title": title, "youtube_url": f"https://youtu.be/abcdefghij{n}", "duration_seconds": duration,
            "language": language, "keywords": "enfants, chanson", "position": n, "is_published": True,
        }, headers=admin)
        assert response.status_code == 200, response.text
        assert response.json()["language"] == language and response.json()["views_count"] == 0
        ids.append(response.json()["id"])
    return sid, ids


def test_catalogue_v2_par_defaut_avec_categories_langue_et_mots_cles(client):
    admin, _ = _signup(client, "+22890992001", UserRole.ADMIN)
    user, _ = _signup(client, "+22890992002", years=30)
    _catalogue(client, admin)
    body = client.get("/api/v1/griot", headers=user).json()
    assert body["v2"] is True
    assert body["series"][0]["category"] == "Comptines" and body["series"][0]["episodes_count"] == 3
    episode = next(e for e in body["episodes"] if e["title"] == "Olélé")
    assert episode["language"] == "Français" and episode["keywords"] == ["enfants", "chanson"]
    assert episode["category"] == "Comptines"
    assert episode["progress"] is None and episode["in_my_list"] is False
    assert body["continue"] is None and body["my_list"] == []


def test_reprise_vu_et_vues_par_personne(client):
    admin, _ = _signup(client, "+22890992101", UserRole.ADMIN)
    user, _ = _signup(client, "+22890992102", years=30)
    other, _ = _signup(client, "+22890992103", years=25)
    _, (e1, e2, e3) = _catalogue(client, admin)

    # Épisode 2 commencé : il revient en tête (« Reprendre »), à sa position.
    saved = client.post(f"/api/v1/griot/episodes/{e2}/progress", json={"position_seconds": 80}, headers=user)
    assert saved.status_code == 200 and saved.json() == {
        "episode_id": e2, "position_seconds": 80, "completed": False, "views_count": 1}
    body = client.get("/api/v1/griot", headers=user).json()
    assert body["continue"] == {"episode_id": e2, "position_seconds": 80}
    assert next(e for e in body["episodes"] if e["id"] == e2)["progress"]["position_seconds"] == 80

    # Une deuxième sauvegarde ne compte pas une deuxième vue ; une autre
    # personne, si.
    client.post(f"/api/v1/griot/episodes/{e2}/progress", json={"position_seconds": 100}, headers=user)
    client.post(f"/api/v1/griot/episodes/{e2}/progress", json={"position_seconds": 5}, headers=other)
    with TestingSessionLocal() as db:
        assert db.get(GriotEpisode, e2).views_count == 2

    # Au-delà de 90 % : « Vu », et la reprise passe à l'épisode suivant.
    done = client.post(f"/api/v1/griot/episodes/{e2}/progress", json={"position_seconds": 170}, headers=user).json()
    assert done["completed"] is True and done["position_seconds"] == 0
    assert client.get("/api/v1/griot", headers=user).json()["continue"] == {"episode_id": e3, "position_seconds": 0}

    # Relire le début ne retire pas « Vu ».
    again = client.post(f"/api/v1/griot/episodes/{e2}/progress", json={"position_seconds": 3}, headers=user).json()
    assert again["completed"] is True

    # YouTube ouvert hors de l'appli : « Vu » d'emblée.
    client.post(f"/api/v1/griot/episodes/{e3}/progress", json={"completed": True}, headers=user)
    assert client.get("/api/v1/griot", headers=user).json()["continue"] is None
    with TestingSessionLocal() as db:
        assert db.query(GriotProgress).filter(GriotProgress.episode_id == e1).count() == 0


def test_ma_liste(client):
    admin, _ = _signup(client, "+22890992201", UserRole.ADMIN)
    user, _ = _signup(client, "+22890992202", years=30)
    _, (e1, e2, _) = _catalogue(client, admin)
    assert client.put(f"/api/v1/griot/episodes/{e1}/my-list", headers=user).json()["in_my_list"] is True
    assert client.put(f"/api/v1/griot/episodes/{e1}/my-list", headers=user).status_code == 200  # idempotent
    client.put(f"/api/v1/griot/episodes/{e2}/my-list", headers=user)
    body = client.get("/api/v1/griot", headers=user).json()
    assert set(body["my_list"]) == {e1, e2}
    assert next(e for e in body["episodes"] if e["id"] == e1)["in_my_list"] is True
    client.delete(f"/api/v1/griot/episodes/{e1}/my-list", headers=user)
    assert client.get("/api/v1/griot", headers=user).json()["my_list"] == [e2]
    # Un épisode inexistant ou non publié : 404.
    assert client.put("/api/v1/griot/episodes/999999/my-list", headers=user).status_code == 404


def test_interrupteur_griot_v2_depuis_la_console(client):
    admin, _ = _signup(client, "+22890992301", UserRole.ADMIN)
    viewer, _ = _signup(client, "+22890992302", UserRole.VIEWER)
    user, _ = _signup(client, "+22890992303", years=30)
    _, (e1, _, _) = _catalogue(client, admin)

    assert client.get("/api/v1/admin/griot/settings", headers=viewer).json() == {"v2": True}
    assert client.put("/api/v1/admin/griot/settings", json={"v2": False}, headers=viewer).status_code == 403
    assert client.put("/api/v1/admin/griot/settings", json={"v2": False}, headers=user).status_code == 403
    assert client.put("/api/v1/admin/griot/settings", json={"v2": False}, headers=admin).json() == {"v2": False}

    # Éteint : l'application revient à Griot 1 ; les routes v2 répondent 404.
    body = client.get("/api/v1/griot", headers=user).json()
    assert body["v2"] is False and body["continue"] is None and body["my_list"] == []
    assert "progress" not in body["episodes"][0]
    assert client.post(f"/api/v1/griot/episodes/{e1}/progress", json={}, headers=user).status_code == 404
    assert client.put(f"/api/v1/griot/episodes/{e1}/my-list", headers=user).status_code == 404

    assert client.put("/api/v1/admin/griot/settings", json={"v2": True}, headers=admin).json() == {"v2": True}
    assert client.post(f"/api/v1/griot/episodes/{e1}/progress", json={}, headers=user).status_code == 200


def test_le_controle_parental_ferme_aussi_griot_v2(client):
    admin, _ = _signup(client, "+22890992401", UserRole.ADMIN)
    teen, _ = _signup(client, "+22890992402", years=14)
    parent, _ = _signup(client, "+22890992403", years=40)
    _, (e1, _, _) = _catalogue(client, admin)
    _link_parent(client, teen, parent, allow_griot=False)
    assert client.get("/api/v1/griot", headers=teen).status_code == 403
    assert client.post(f"/api/v1/griot/episodes/{e1}/progress", json={}, headers=teen).status_code == 403
    assert client.put(f"/api/v1/griot/episodes/{e1}/my-list", headers=teen).status_code == 403
