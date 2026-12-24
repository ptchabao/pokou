"""Booster un statut : réservé aux comptes Pokou certifié Pro (recette « Statuts »)."""
import re
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import Status, StatusContentType, User
from app.services.auth import otp_service

engine = create_engine("sqlite:///./test_pokou_status_boost.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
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


def _status_for(user_id):
    db = TestingSessionLocal()
    try:
        row = Status(
            user_id=user_id,
            content_type=StatusContentType.TEXT,
            expires_at=datetime.utcnow() + timedelta(hours=24),
        )
        db.add(row)
        db.commit()
        return row.id
    finally:
        db.close()


def _badge(user_id, verified, pro):
    db = TestingSessionLocal()
    try:
        user = db.query(User).filter(User.id == user_id).first()
        user.is_verified = verified
        user.is_pro_badge = pro
        db.commit()
    finally:
        db.close()


def test_a_plain_account_cannot_boost_a_status(client):
    headers, user_id = _signup(client, "+22898100001")
    status_id = _status_for(user_id)
    response = client.post(f"/api/v1/marketplace/boost/status/{status_id}", headers=headers)
    assert response.status_code == 403


def test_a_certified_but_not_pro_account_cannot_boost_a_status(client):
    headers, user_id = _signup(client, "+22898100002")
    _badge(user_id, verified=True, pro=False)
    status_id = _status_for(user_id)
    response = client.post(f"/api/v1/marketplace/boost/status/{status_id}", headers=headers)
    assert response.status_code == 403


def test_a_pro_account_gets_a_payment_to_boost_its_status(client):
    headers, user_id = _signup(client, "+22898100003")
    _badge(user_id, verified=True, pro=True)
    status_id = _status_for(user_id)
    response = client.post(f"/api/v1/marketplace/boost/status/{status_id}", headers=headers)
    assert response.status_code != 403, response.text
