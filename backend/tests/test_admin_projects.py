"""Module Projets de la console : CRUD, permissions, criticité, chemin
critique, cohérence de la structure de découpage (WBS)."""
import re
from datetime import date
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.core.permissions import ALL, ROLE_PERMISSIONS
from app.core.security import hash_password
from app.main import app
from app.models import AdminRole, AuditLog, User, UserRole
from app.services.auth import otp_service
from app.services.project_planning import compute_schedule, criticality, criticality_level, would_cycle
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_admin_projects.db", connect_args={"check_same_thread": False})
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


def _member(client, phone, role, custom_permissions=None):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    with TestingSessionLocal() as db:
        values = {User.role: role, User.console_password_hash: hash_password("motdepasse-solide")}
        if custom_permissions is not None:
            r = AdminRole(key=f"custom-{phone}", label="Test", permissions=custom_permissions, is_system=False)
            db.add(r)
            db.flush()
            values[User.admin_role_id] = r.id
        db.query(User).filter(User.id == body["user"]["id"]).update(values)
        db.commit()
    return console_bearer(TestingSessionLocal, body["user"]["id"]), body["user"]["id"]


def _project(client, h, **extra):
    body = {"name": "Forage de Kpalimé", "category": "Eau", "priority": "high", **extra}
    r = client.post("/api/v1/admin/projects", json=body, headers=h)
    assert r.status_code == 201, r.text
    return r.json()


def test_permissions_declared_and_distributed():
    assert {"projects.view", "projects.manage", "projects.finance"} <= ALL
    assert {"projects.view", "projects.manage", "projects.finance"} <= ROLE_PERMISSIONS[UserRole.ADMIN]
    assert "projects.view" in ROLE_PERMISSIONS[UserRole.VIEWER]
    assert "projects.manage" not in ROLE_PERMISSIONS[UserRole.VIEWER]
    assert not any(p.startswith("projects.") for p in ROLE_PERMISSIONS[UserRole.SUPPORT])


def test_project_crud_and_audit(client):
    h, uid = _member(client, "+22890710001", UserRole.SUPER_ADMIN)
    p = _project(client, h, budget_amount=5_000_000, manager_id=uid)
    assert p["code"].startswith("PRJ-") and p["status"] == "idea" and p["currency"] == "XOF"
    assert client.post("/api/v1/admin/projects", json={"name": "X", "code": p["code"]}, headers=h).status_code == 409
    got = client.get(f"/api/v1/admin/projects/{p['id']}", headers=h).json()
    assert got["budget_amount"] == 5_000_000 and got["allowed_transitions"] == ["abandoned", "study"]
    r = client.put(f"/api/v1/admin/projects/{p['id']}", json={"name": "Forage", "priority": "low"}, headers=h)
    assert r.json()["name"] == "Forage"
    assert client.put(f"/api/v1/admin/projects/{p['id']}", json={"priority": "urgent"}, headers=h).status_code == 422
    items = client.get("/api/v1/admin/projects?q=forage&priority=low", headers=h).json()["items"]
    assert [i["id"] for i in items] == [p["id"]]
    assert client.delete(f"/api/v1/admin/projects/{p['id']}", headers=h).status_code == 200
    assert client.get(f"/api/v1/admin/projects/{p['id']}", headers=h).status_code == 404
    with TestingSessionLocal() as db:
        actions = [a.action for a in db.query(AuditLog).filter(AuditLog.entity_type == "project").order_by(AuditLog.id)]
    assert actions == ["project_create", "project_update", "project_delete"]


def test_lifecycle(client):
    h, uid = _member(client, "+22890710002", UserRole.SUPER_ADMIN)
    p = _project(client, h)
    url = f"/api/v1/admin/projects/{p['id']}/transition"
    assert client.post(url, json={"status": "running"}, headers=h).status_code == 409
    for s in ("study", "framing", "planned"):
        assert client.post(url, json={"status": s}, headers=h).status_code == 200
    # Démarrer exige date de début et responsable.
    assert client.post(url, json={"status": "running"}, headers=h).status_code == 409
    client.put(f"/api/v1/admin/projects/{p['id']}", json={"start_date": "2026-01-05", "manager_id": uid}, headers=h)
    assert client.post(url, json={"status": "running"}, headers=h).json()["status"] == "running"
    close = f"/api/v1/admin/projects/{p['id']}/close"
    assert client.post(close, headers=h).status_code == 409
    client.put(f"/api/v1/admin/projects/{p['id']}/closure",
               json={"final_acceptance_date": "2026-06-01", "financial_closed": True, "lessons_learned": "x"}, headers=h)
    assert client.post(close, headers=h).json()["status"] == "closed"
    assert client.put(f"/api/v1/admin/projects/{p['id']}", json={"name": "Z"}, headers=h).status_code == 409


def test_permissions_403_without_rights(client):
    boss, _ = _member(client, "+22890710003", UserRole.SUPER_ADMIN)
    p = _project(client, boss)
    nobody, _ = _member(client, "+22890710004", UserRole.SUPPORT)
    viewer, _ = _member(client, "+22890710005", UserRole.VIEWER)
    base = f"/api/v1/admin/projects/{p['id']}"
    for path in ("", "/wbs", "/gantt", "/summary", "/risks"):
        assert client.get("/api/v1/admin/projects" + (path and f"/{p['id']}{path}" or ""), headers=nobody).status_code == 403
    assert client.get("/api/v1/admin/projects/portfolio/dashboard", headers=nobody).status_code == 403
    assert client.post("/api/v1/admin/projects", json={"name": "X"}, headers=nobody).status_code == 403
    # Lecture seule : voit, ne modifie pas.
    assert client.get(base, headers=viewer).status_code == 200
    assert client.post(f"{base}/risks", json={"title": "R"}, headers=viewer).status_code == 403
    assert client.put(base, json={"name": "Y"}, headers=viewer).status_code == 403
    assert client.delete(base, headers=viewer).status_code == 403
    # Le budget demande projects.finance, même pour la lecture.
    assert client.get(f"{base}/budget", headers=viewer).status_code == 403


def test_finance_permission_masks_amounts(client):
    boss, _ = _member(client, "+22890710006", UserRole.SUPER_ADMIN)
    p = _project(client, boss, budget_amount=1_000_000)
    manager, _ = _member(client, "+22890710007", UserRole.VIEWER, ["projects.view", "projects.manage"])
    base = f"/api/v1/admin/projects/{p['id']}"
    assert client.get(base, headers=manager).json()["budget_amount"] is None
    assert client.get(f"{base}/budget", headers=manager).status_code == 403
    assert client.post(f"{base}/budget", json={"kind": "expense", "label": "x", "amount": 1}, headers=manager).status_code == 403
    assert client.get("/api/v1/admin/projects/portfolio/dashboard", headers=manager).json()["budget_total"] is None
    assert client.get(f"{base}/summary", headers=manager).json()["budget"] is None
    assert client.get("/api/v1/admin/projects/portfolio/dashboard", headers=boss).json()["budget_total"] == 1_000_000
    # Un montant écrit sans le droit est ignoré.
    client.put(base, json={"budget_amount": 1}, headers=manager)
    assert client.get(base, headers=boss).json()["budget_amount"] == 1_000_000


def test_budget_summary(client):
    boss, _ = _member(client, "+22890710008", UserRole.SUPER_ADMIN)
    p = _project(client, boss)
    base = f"/api/v1/admin/projects/{p['id']}"
    for kind, amount in (("initial", 1000), ("financing", 800), ("commitment", 300), ("expense", 400), ("forecast", 1200)):
        assert client.post(f"{base}/budget", json={"kind": kind, "label": kind, "amount": amount}, headers=boss).status_code == 201
    b = client.get(f"{base}/summary", headers=boss).json()["budget"]
    assert (b["reference"], b["consumed"], b["available"], b["variance"], b["funding_gap"]) == (1000, 700, 300, -200, 200)


def test_risk_criticality(client):
    assert criticality(4, 5) == 20
    assert [criticality_level(s) for s in (1, 5, 10, 15, 25)] == ["low", "medium", "high", "critical", "critical"]
    boss, _ = _member(client, "+22890710009", UserRole.SUPER_ADMIN)
    p = _project(client, boss)
    url = f"/api/v1/admin/projects/{p['id']}/risks"
    r = client.post(url, json={"title": "Inondation", "probability": 4, "impact": 5}, headers=boss).json()
    assert r["criticality"] == 20
    r2 = client.put(f"{url}/{r['id']}", json={"impact": 2}, headers=boss).json()
    assert r2["criticality"] == 8
    client.post(url, json={"title": "Retard", "probability": 5, "impact": 5}, headers=boss)
    assert [x["criticality"] for x in client.get(url, headers=boss).json()["items"]] == [25, 8]
    assert client.post(url, json={"title": "?", "probability": 9}, headers=boss).status_code == 422
    s = client.get(f"/api/v1/admin/projects/{p['id']}/summary", headers=boss).json()
    assert s["risks"]["critical"] == 1


D = date.fromisoformat


def test_critical_path_pure():
    items = [
        {"id": 1, "parent_id": None, "start": D("2026-01-01"), "end": D("2026-01-03")},   # 3 j
        {"id": 2, "parent_id": None, "start": D("2026-01-04"), "end": D("2026-01-05")},   # 2 j
        {"id": 3, "parent_id": None, "start": D("2026-01-01"), "end": D("2026-01-01")},   # 1 j, libre
    ]
    s = compute_schedule(items, [(1, 2, 0)])
    assert s["critical_path"] == [1, 2] and s["finish"] == "2026-01-05"
    assert s["items"][3]["slack"] == 4 and not s["items"][3]["critical"]
    # Le décalage allonge le chemin ; une date prévue trop tôt est un conflit.
    items[1]["start"], items[1]["end"] = D("2026-01-02"), D("2026-01-03")
    s = compute_schedule(items, [(1, 2, 2)])
    assert s["items"][2]["conflict"] and s["items"][2]["es"] == "2026-01-06"
    # Un parent résume ses feuilles : seules les feuilles comptent.
    nested = [{"id": 10, "parent_id": None, "start": D("2026-01-01"), "end": D("2026-02-01")},
              {"id": 11, "parent_id": 10, "start": D("2026-01-01"), "end": D("2026-01-02")},
              {"id": 12, "parent_id": 10, "start": D("2026-01-03"), "end": D("2026-01-06")}]
    s = compute_schedule(nested, [(11, 12, 0)])
    assert set(s["items"]) == {11, 12} and s["critical_path"] == [11, 12]
    assert would_cycle([(1, 2), (2, 3)], (3, 1)) and not would_cycle([(1, 2)], (1, 3))


def test_wbs_consistency_and_gantt(client):
    boss, _ = _member(client, "+22890710010", UserRole.SUPER_ADMIN)
    p = _project(client, boss)
    other = _project(client, boss, name="Autre projet")
    base = f"/api/v1/admin/projects/{p['id']}"

    def add(path, **body):
        return client.post(f"{base}/{path}", json=body, headers=boss)

    phase = add("wbs", name="Phase 1", kind="phase").json()
    a = add("wbs", name="Étude", kind="task", parent_id=phase["id"], start_date="2026-03-01", end_date="2026-03-03").json()
    b = add("wbs", name="Forage", kind="task", parent_id=phase["id"], start_date="2026-03-04", end_date="2026-03-05").json()
    c = add("wbs", name="Parallèle", kind="task", parent_id=phase["id"], start_date="2026-03-01", end_date="2026-03-01").json()
    # Fin avant début, parent d'un autre projet, auto-parenté, cycle.
    assert add("wbs", name="Bad", start_date="2026-03-05", end_date="2026-03-01").status_code == 422
    foreign = client.post(f"/api/v1/admin/projects/{other['id']}/wbs", json={"name": "ailleurs"}, headers=boss).json()
    assert add("wbs", name="Bad", parent_id=foreign["id"]).status_code == 422
    assert client.put(f"{base}/wbs/{phase['id']}", json={"parent_id": a["id"]}, headers=boss).status_code == 422
    assert client.put(f"{base}/wbs/{phase['id']}", json={"parent_id": phase["id"]}, headers=boss).status_code == 422
    # Terminé ⇒ 100 %.
    done = client.put(f"{base}/wbs/{c['id']}", json={"status": "done"}, headers=boss).json()
    assert done["progress"] == 100
    # Dépendances : doublon, boucle, élément d'un autre projet.
    assert add("dependencies", predecessor_id=a["id"], successor_id=b["id"]).status_code == 201
    assert add("dependencies", predecessor_id=a["id"], successor_id=b["id"]).status_code == 409
    assert add("dependencies", predecessor_id=b["id"], successor_id=a["id"]).status_code == 409
    assert add("dependencies", predecessor_id=a["id"], successor_id=a["id"]).status_code == 422
    assert add("dependencies", predecessor_id=a["id"], successor_id=foreign["id"]).status_code == 422
    add("milestones", name="Réception", due_date="2026-03-05")
    g = client.get(f"{base}/gantt", headers=boss).json()
    assert g["critical_path"] == [a["id"], b["id"]] and g["finish"] == "2026-03-05"
    by = {i["id"]: i for i in g["items"]}
    assert by[c["id"]]["schedule"]["slack"] == 4 and by[a["id"]]["schedule"]["critical"]
    assert len(g["dependencies"]) == 1 and g["milestones"][0]["name"] == "Réception"
    # Supprimer le parent emporte les enfants et leurs dépendances.
    assert client.delete(f"{base}/wbs/{phase['id']}", headers=boss).status_code == 200
    assert client.get(f"{base}/wbs", headers=boss).json()["items"] == []
    assert client.get(f"{base}/dependencies", headers=boss).json()["items"] == []
    # Pas de mélange entre projets : l'élément de l'autre projet reste là.
    assert client.put(f"{base}/wbs/{foreign['id']}", json={"name": "x"}, headers=boss).status_code == 404


def test_other_objects_crud_and_changes_workflow(client):
    boss, uid = _member(client, "+22890710011", UserRole.SUPER_ADMIN)
    p = _project(client, boss)
    base = f"/api/v1/admin/projects/{p['id']}"
    samples = {
        "resources": {"name": "Camion", "kind": "vehicle"},
        "stakeholders": {"name": "Mairie", "kind": "authority"},
        "members": {"name": "Ama", "role": "Cheffe de chantier", "user_id": uid},
        "purchases": {"title": "Tubes PVC", "status": "ordered", "amount": 250000},
        "documents": {"title": "Contrat", "doc_type": "contract", "url": "https://exemple.org/c.pdf"},
        "meetings": {"title": "Lancement", "held_at": "2026-02-01T09:00:00Z"},
        "indicators": {"name": "Villages desservis", "kind": "impact", "target": 10},
        "quality": {"kind": "nonconformity", "title": "Tube fissuré", "severity": "major"},
        "deliverables": {"name": "Rapport d'étude"},
    }
    for key, body in samples.items():
        r = client.post(f"{base}/{key}", json=body, headers=boss)
        assert r.status_code == 201, (key, r.text)
        iid = r.json()["id"]
        assert client.put(f"{base}/{key}/{iid}", json={}, headers=boss).status_code == 200
        assert len(client.get(f"{base}/{key}", headers=boss).json()["items"]) == 1
    assert client.post(f"{base}/documents", json={"title": "Vide"}, headers=boss).status_code == 422
    ind = client.get(f"{base}/indicators", headers=boss).json()["items"][0]
    client.post(f"{base}/measurements", json={"indicator_id": ind["id"], "value": 4, "measured_at": "2026-04-01"}, headers=boss)
    s = client.get(f"{base}/summary", headers=boss).json()
    assert s["indicators"][0]["last_value"] == 4 and s["indicators"][0]["achievement_pct"] == 40
    # Livrable validé : qui et quand sont tracés.
    dv = client.get(f"{base}/deliverables", headers=boss).json()["items"][0]
    v = client.put(f"{base}/deliverables/{dv['id']}", json={"status": "validated"}, headers=boss).json()
    assert v["validated_by"] == uid and v["obtained_date"]
    # Demande de changement : l'approbation passe par « decide ».
    ch = client.post(f"{base}/changes", json={"title": "Puits supplémentaire", "impact_cost": 100}, headers=boss).json()
    assert client.put(f"{base}/changes/{ch['id']}", json={"status": "approved"}, headers=boss).status_code == 409
    assert client.post(f"{base}/changes/{ch['id']}/decide", json={"decision": "approved"}, headers=boss).status_code == 409
    client.put(f"{base}/changes/{ch['id']}", json={"status": "submitted"}, headers=boss)
    d = client.post(f"{base}/changes/{ch['id']}/decide", json={"decision": "approved", "note": "ok"}, headers=boss).json()
    assert d["status"] == "approved" and d["decided_by"] == uid
    assert client.put(f"{base}/changes/{ch['id']}", json={"status": "implemented"}, headers=boss).status_code == 200
    # Commentaires de tâche, évaluation.
    t = client.post(f"{base}/wbs", json={"name": "T"}, headers=boss).json()
    assert client.post(f"{base}/comments", json={"target_type": "wbs", "target_id": t["id"], "body": "Vu"}, headers=boss).json()["author_id"] == uid
    assert client.post(f"{base}/comments", json={"target_type": "wbs", "target_id": 9999, "body": "?"}, headers=boss).status_code == 422
    ev = client.put(f"{base}/evaluation", json={"objectives_achievement": 80, "effects": "Eau potable"}, headers=boss).json()
    assert ev["objectives_achievement"] == 80
    assert client.get(f"{base}/evaluation", headers=boss).json()["effects"] == "Eau potable"
    assert client.get(f"{base}/inconnu", headers=boss).status_code == 404
    dash = client.get("/api/v1/admin/projects/portfolio/dashboard", headers=boss).json()
    assert dash["total"] == 1 and dash["by_status"]["idea"] == 1
