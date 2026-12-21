"""Tableau de bord de la console : chaque rôle ne reçoit que les sections de
ses domaines. Une section interdite est ABSENTE de la réponse (pas à zéro),
et /admin/queues ne renvoie que les files que le rôle peut voir."""
import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import AdminRole, User, UserRole
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_admin_dashboard_scope.db", connect_args={"check_same_thread": False})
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


_n = [0]


def _member(role=UserRole.USER, custom_permissions=None):
    _n[0] += 1
    with TestingSessionLocal() as db:
        custom = None
        if custom_permissions is not None:
            custom = AdminRole(key=f"custom_{_n[0]}", label="Perso", permissions=sorted(custom_permissions))
            db.add(custom)
            db.flush()
        u = User(phone=f"+2289071{_n[0]:04d}", full_name=f"Membre {_n[0]}", role=role, is_active=True,
                 admin_role_id=custom.id if custom else None)
        db.add(u)
        db.commit()
        return console_bearer(TestingSessionLocal, u.id)


ALL_SECTIONS = {"users", "messages", "groups", "activity", "kory", "honam", "assime", "certified", "reports"}
ALL_QUEUES = {"reports", "support", "certified_pro", "certified_names", "ads", "sponsored", "sellers",
              "pharmacies", "couriers", "refunds", "kory_contested"}

#: rôle par défaut -> (sections du /overview, files du /queues)
EXPECTED = {
    UserRole.SUPER_ADMIN: (ALL_SECTIONS, ALL_QUEUES),
    UserRole.ADMIN: (ALL_SECTIONS, ALL_QUEUES),
    UserRole.SUPPORT: (ALL_SECTIONS, ALL_QUEUES),
    UserRole.VIEWER: (ALL_SECTIONS, ALL_QUEUES),
    UserRole.AI_OPERATOR: (
        {"assime", "certified", "reports"},
        {"reports", "support", "certified_pro", "certified_names", "ads", "sponsored", "sellers"},
    ),
}


@pytest.mark.parametrize("role", list(EXPECTED))
def test_chaque_role_recoit_ses_sections_et_ses_files(client, role):
    headers = _member(role)
    sections, queues = EXPECTED[role]
    overview = client.get("/api/v1/admin/overview", headers=headers)
    assert overview.status_code == 200, overview.text
    assert set(overview.json()) == sections
    got = client.get("/api/v1/admin/queues", headers=headers)
    assert got.status_code == 200
    assert {q["key"] for q in got.json()["items"]} == queues


def test_un_utilisateur_sans_role_n_a_rien(client):
    headers = _member(UserRole.USER)
    assert client.get("/api/v1/admin/overview", headers=headers).status_code == 403
    assert client.get("/api/v1/admin/queues", headers=headers).status_code == 403


def test_un_role_sans_tableau_de_bord_est_refuse(client):
    headers = _member(UserRole.SUPPORT, custom_permissions={"kory.view", "users.view"})
    assert client.get("/api/v1/admin/overview", headers=headers).status_code == 403
    assert client.get("/api/v1/admin/queues", headers=headers).status_code == 403


def test_un_role_sans_statistique_recoit_une_reponse_vide(client):
    headers = _member(UserRole.SUPPORT, custom_permissions={"dashboard.view"})
    assert client.get("/api/v1/admin/overview", headers=headers).json() == {}
    assert client.get("/api/v1/admin/queues", headers=headers).json() == {"items": []}


def test_un_role_personnalise_ne_voit_que_son_domaine(client):
    headers = _member(UserRole.SUPPORT, custom_permissions={"dashboard.view", "kory.view", "honam.view"})
    assert set(client.get("/api/v1/admin/overview", headers=headers).json()) == {"kory", "honam"}
    keys = {q["key"] for q in client.get("/api/v1/admin/queues", headers=headers).json()["items"]}
    assert keys == {"pharmacies", "couriers", "refunds", "kory_contested"}
