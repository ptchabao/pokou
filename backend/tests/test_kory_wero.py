"""Kory : Wero comme moyen de réception, pour la diaspora en France.

Kory ne fait rien transiter : le collecteur indique son identifiant Wero
(numéro ou e-mail), les participants le voient pour envoyer de leur côté.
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

engine = create_engine("sqlite:///./test_pokou_kory_wero.db", connect_args={"check_same_thread": False})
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


def _signup(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    return {"Authorization": f"Bearer {body['access_token']}"}


def test_le_collecteur_en_france_indique_son_wero_et_les_participants_le_voient(client):
    paris = _signup(client, "+33612345678")
    lome = _signup(client, "+22890700001")
    assert client.get("/api/v1/kory/me/receive", headers=paris).json() == {"wero_available": True, "wero_id": None}

    assert client.put("/api/v1/kory/me/receive", json={"wero_id": "pas un identifiant"}, headers=paris).status_code == 422
    saved = client.put("/api/v1/kory/me/receive", json={"wero_id": " Kofi.Mensah@Exemple.fr "}, headers=paris)
    assert saved.status_code == 200 and saved.json()["wero_id"] == "kofi.mensah@exemple.fr"
    by_phone = client.put("/api/v1/kory/me/receive", json={"wero_id": "+33 6 12 34 56 78"}, headers=paris).json()
    assert by_phone["wero_id"] == "+33612345678"

    pot = client.post("/api/v1/kory/pots", json={"kind": "CAGNOTTE", "title": "Mariage de Kossi"}, headers=paris).json()
    client.post("/api/v1/kory/join", json={"code": pot["join_code"]}, headers=lome)
    seen = client.get(f"/api/v1/kory/pots/{pot['id']}", headers=lome).json()
    assert seen["collector_wero_id"] == "+33612345678"

    # Retirer Wero : on ne reçoit plus qu'en mobile money.
    client.put("/api/v1/kory/me/receive", json={"wero_id": ""}, headers=paris)
    assert client.get(f"/api/v1/kory/pots/{pot['id']}", headers=lome).json()["collector_wero_id"] is None


def test_wero_n_est_pas_propose_hors_de_france(client):
    lome = _signup(client, "+22890700002")
    assert client.get("/api/v1/kory/me/receive", headers=lome).json()["wero_available"] is False
    refused = client.put("/api/v1/kory/me/receive", json={"wero_id": "a@b.fr"}, headers=lome)
    assert refused.status_code == 403
