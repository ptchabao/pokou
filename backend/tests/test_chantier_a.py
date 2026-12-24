"""Chantier A : code par appel, e-mail facultatif, documents légaux."""
import re
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.services.auth import otp_service

engine = create_engine("sqlite:///./test_pokou_chantier_a.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def _override():
    db = Session()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture()
def client():
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _override
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _login(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as sent:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", sent.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    return {"Authorization": f"Bearer {body['access_token']}"}


def test_call_channel_goes_through_verify(client):
    with patch.object(otp_service.twilio_verify, "configured", return_value=True), \
            patch.object(otp_service.twilio_verify, "start", return_value=True) as start:
        response = client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890123401", "channel": "call"})
    assert response.status_code == 200
    assert start.call_args.args[2] == "call"


def test_call_channel_refused_without_verify_and_sends_no_sms(client):
    with patch.object(otp_service.twilio_verify, "configured", return_value=False), \
            patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        response = client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890123402", "channel": "call"})
    assert response.status_code == 400
    sms.assert_not_called()


def test_optional_email_roundtrip_and_validation(client):
    headers = _login(client, "+22890123403")
    assert client.get("/api/v1/account-privacy/email", headers=headers).json() == {"email": None}
    assert client.put("/api/v1/account-privacy/email", headers=headers, json={"email": "pas un mail"}).status_code == 422
    saved = client.put("/api/v1/account-privacy/email", headers=headers, json={"email": "Afi@Exemple.com"})
    assert saved.json() == {"email": "afi@exemple.com"}
    other = _login(client, "+22890123404")
    assert client.put("/api/v1/account-privacy/email", headers=other, json={"email": "afi@exemple.com"}).status_code == 409
    assert client.put("/api/v1/account-privacy/email", headers=headers, json={"email": ""}).json() == {"email": None}


def test_legal_documents_are_served(client):
    for name, needle in (
        ("conditions", "Ton compte"),
        ("confidentialite", "Tes droits"),
        ("ventes", "Packs de courses"),
    ):
        body = client.get(f"/api/v1/legal/{name}")
        assert body.status_code == 200, name
        assert needle in body.json()["body"]
        assert "wallet" not in body.json()["body"]
    assert client.get("/api/v1/legal/inconnu").status_code == 404
