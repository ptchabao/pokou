"""Stripe Connect (préparé, fermé) : fermé par défaut ; une fois ouvert,
inscription Express d'une officine et « destination charge ». Stripe simulé."""
import hashlib
import hmac
import json
import re
import time
from types import SimpleNamespace
from unittest.mock import patch

import pytest
import stripe
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.config import get_settings
from app.core.database import Base, get_db
from app.main import app
from app.models import Pharmacy, PharmacyStaff, StripeConnectAccount
from app.services.auth import otp_service
from app.services.payments import connect

engine = create_engine("sqlite:///./test_pokou_stripe_connect.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
CONNECT_SECRET = "whsec_connect_test"


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture()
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


@pytest.fixture()
def opened(monkeypatch):
    settings = get_settings()
    monkeypatch.setattr(settings, "stripe_secret_key", "sk_test_simule")
    monkeypatch.setattr(settings, "stripe_connect_enabled", True)
    monkeypatch.setattr(settings, "stripe_connect_webhook_secret", CONNECT_SECRET)
    monkeypatch.setattr(settings, "stripe_connect_fee_percent", 2.5)
    return settings


def _titulaire(client):
    phone = "+22890400111"
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    with TestingSessionLocal() as db:
        pharmacy = Pharmacy(country="TG", name="Pharmacie du Bè", address="Bè, Lomé", phone="+22822000000",
                            latitude=6.13, longitude=1.22)
        db.add(pharmacy)
        db.flush()
        db.add(PharmacyStaff(pharmacy_id=pharmacy.id, user_id=body["user"]["id"], role="TITULAIRE"))
        db.commit()
        pharmacy_id = pharmacy.id
    return {"Authorization": f"Bearer {body['access_token']}"}, pharmacy_id


def test_ferme_par_defaut(client):
    headers, _ = _titulaire(client)
    assert client.post("/api/v1/payments/connect/pharmacy/onboarding", headers=headers).status_code == 404
    assert client.get("/api/v1/payments/connect/pharmacy/status", headers=headers).status_code == 404
    assert connect.enabled() is False


def test_inscription_express_et_webhook_account_updated(client, opened):
    headers, pharmacy_id = _titulaire(client)
    with patch.object(stripe.Account, "create", return_value=SimpleNamespace(id="acct_123")) as create, \
            patch.object(stripe.AccountLink, "create",
                         return_value=SimpleNamespace(url="https://connect.stripe.com/setup/e/x")) as link:
        response = client.post("/api/v1/payments/connect/pharmacy/onboarding", headers=headers)
    assert response.json() == {"url": "https://connect.stripe.com/setup/e/x"}
    params = create.call_args.kwargs
    assert params["type"] == "express" and params["country"] == "TG"
    assert params["tos_acceptance"] == {"service_agreement": "recipient"}
    assert link.call_args.kwargs["return_url"].endswith(f"/paiement/connect/retour/{pharmacy_id}")

    event = {"id": "evt_acct", "type": "account.updated", "data": {"object": {
        "id": "acct_123", "charges_enabled": False, "payouts_enabled": True, "details_submitted": True}}}
    payload = json.dumps(event)
    ts = int(time.time())
    sig = hmac.new(CONNECT_SECRET.encode(), f"{ts}.{payload}".encode(), hashlib.sha256).hexdigest()
    response = client.post("/api/v1/webhooks/stripe-connect", content=payload,
                           headers={"Stripe-Signature": f"t={ts},v1={sig}"})
    assert response.status_code == 200, response.text
    with TestingSessionLocal() as db:
        row = db.query(StripeConnectAccount).one()
        assert row.payouts_enabled and row.details_submitted
        assert connect.account_status(row)["status"] == "ready"


def test_destination_charge(client, opened):
    _, pharmacy_id = _titulaire(client)
    with TestingSessionLocal() as db:
        db.add(StripeConnectAccount(pharmacy_id=pharmacy_id, account_id="acct_9", payouts_enabled=True,
                                    details_submitted=True))
        db.commit()
        with patch.object(stripe.checkout.Session, "create",
                          return_value=SimpleNamespace(id="cs_c", url="https://checkout.stripe.com/c")) as create:
            result = connect.destination_checkout(
                db, pharmacy_id=pharmacy_id, amount=10000, currency="XOF", description="Commande HONAM 42",
                reference="42", success_url="https://pokou.app/ok", cancel_url="https://pokou.app/ko")
    data = create.call_args.kwargs["payment_intent_data"]
    assert data["transfer_data"] == {"destination": "acct_9"}
    assert data["application_fee_amount"] == 250
    assert result["url"] == "https://checkout.stripe.com/c"
