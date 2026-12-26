"""Fournisseurs de paiement : routage, Stripe (sessions, Billing, webhooks
signés), PayDunya (facture, IPN à hash), idempotence.

Aucun appel réseau : Stripe et PayDunya sont simulés.
"""
import hashlib
import hmac
import json
import time
from datetime import datetime
from types import SimpleNamespace
from unittest.mock import MagicMock, patch
from urllib.parse import urlencode

import pytest
import stripe
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.config import get_settings
from app.core.database import Base, get_db
from app.main import app
from app.models import (
    CertifiedSubscription, MarketplacePayment, PaymentCheckoutToken, PaymentSubscription, PaymentWebhookEvent, User,
)
from app.services.marketplace.marketplace_monetization_service import create_payment
from app.services.payments import checkout, registry

engine = create_engine("sqlite:///./test_pokou_payments_providers.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

WEBHOOK_SECRET = "whsec_test_pokou"
MASTER_KEY = "paydunya-master-test"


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
def configured(monkeypatch):
    settings = get_settings()
    monkeypatch.setattr(settings, "stripe_secret_key", "sk_test_simule")
    monkeypatch.setattr(settings, "stripe_webhook_secret", WEBHOOK_SECRET)
    monkeypatch.setattr(settings, "paydunya_master_key", MASTER_KEY)
    monkeypatch.setattr(settings, "paydunya_private_key", "test_private")
    monkeypatch.setattr(settings, "paydunya_token", "test_token")
    monkeypatch.setattr(settings, "paydunya_mode", "test")
    monkeypatch.setattr(settings, "payment_checkout_mode", "web")
    return settings


def _user(db, phone="+22890001111", name="Kossi Amegan"):
    user = User(phone=phone, full_name=name, is_active=True)
    db.add(user)
    db.commit()
    return user


def _sign(payload: str, secret: str = WEBHOOK_SECRET) -> str:
    timestamp = int(time.time())
    signature = hmac.new(secret.encode(), f"{timestamp}.{payload}".encode(), hashlib.sha256).hexdigest()
    return f"t={timestamp},v1={signature}"


def _post_stripe(client, event: dict, secret: str = WEBHOOK_SECRET):
    payload = json.dumps(event)
    return client.post("/api/v1/webhooks/stripe", content=payload,
                       headers={"Stripe-Signature": _sign(payload, secret), "Content-Type": "application/json"})


def _session_completed(payment_id: int, event_id="evt_1", mode="payment", subscription=None):
    return {"id": event_id, "type": "checkout.session.completed", "data": {"object": {
        "id": f"cs_test_{payment_id}", "object": "checkout.session", "mode": mode, "payment_status": "paid",
        "client_reference_id": str(payment_id), "metadata": {"payment_id": str(payment_id)},
        "subscription": subscription, "customer": "cus_1", "customer_details": {"name": "Carte Quelconque"},
    }}}


def _certified_payment(db, user, method=None, plan="PARTICULIER_MONTHLY"):
    return create_payment(db, user, kind="CERTIFIED_SUBSCRIPTION", amount=590,
                          description="Pokou certifié — Particulier, mensuel",
                          metadata={"plan": plan, "price_ht": 500}, method=method)


# ── Routage ─────────────────────────────────────────────────────────────


def test_routage_carte_stripe_mobile_money_paydunya(configured, monkeypatch):
    assert registry.provider_for("card").name == "stripe"
    assert registry.provider_for("mobile_money").name == "paydunya"
    monkeypatch.setattr(configured, "paydunya_token", "")
    # PayDunya non configuré : le mobile money est indisponible (plus de
    # repli Semoa).
    assert registry.provider_for("mobile_money") is None
    monkeypatch.setattr(configured, "stripe_secret_key", "")
    # Pas de clé Stripe : la carte n'est pas proposée.
    assert registry.provider_for("card") is None
    assert registry.available_methods() == {"mobile_money": None, "card": None}


def test_devises_zone_franc_et_euro():
    assert registry.charge_currency("stripe", "XOF") == "XOF"
    assert registry.charge_currency("stripe", "XAF") == "XAF"
    assert registry.charge_currency("stripe", "EUR") == "EUR"
    assert registry.charge_currency("stripe", "USD") == "EUR"
    assert registry.charge_currency("paydunya", "EUR") == "XOF"
    assert registry.charge_amount(5000, "XOF") == 5000
    assert registry.charge_amount(655957, "EUR") == 100000
    # Arrondi au centime supérieur : 3 000 F = 4,5735… € → 4,58 €.
    assert registry.charge_amount(3000, "EUR") == 458


# ── create_payment ──────────────────────────────────────────────────────


def test_mode_web_rend_la_page_du_site(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    payment = _certified_payment(db, user)
    assert payment.status == "PENDING"
    assert payment.provider == "web"
    assert payment.payment_url.startswith("https://pokou.app/paiement/")
    token = payment.payment_url.rsplit("/", 1)[1]
    row = db.query(PaymentCheckoutToken).one()
    assert row.payment_id == payment.id and row.user_id == user.id
    # Le jeton est stocké en empreinte, jamais en clair.
    assert row.token_hash != token and row.token_hash == hashlib.sha256(token.encode()).hexdigest()
    assert checkout.find_token(db, token) is not None
    assert checkout.consume_token(db, token) is not None
    # Usage unique.
    assert checkout.consume_token(db, token) is None
    assert checkout.find_token(db, token) is None
    db.close()


def test_mode_test_inchange(client, configured, monkeypatch):
    """Un pays de test simule toujours le paiement, quel que soit le mode."""
    db = TestingSessionLocal()
    user = _user(db, phone="+33612345678")
    payment = _certified_payment(db, user)
    assert payment.status == "CONFIRMED"
    assert payment.provider_reference.startswith("test-payment-")
    db.close()


def test_carte_paiement_unique_ouvre_une_checkout_session(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    with patch.object(stripe.checkout.Session, "create",
                      return_value=SimpleNamespace(id="cs_test_unique", url="https://checkout.stripe.com/c/pay/x")) as create:
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="Vérification vendeur",
                                 metadata={}, method="card")
    params = create.call_args.kwargs
    assert params["mode"] == "payment"
    assert params["line_items"][0]["price_data"] == {
        "currency": "xof", "unit_amount": 5000, "product_data": {"name": "Vérification vendeur"}}
    assert params["metadata"]["payment_id"] == str(payment.id)
    assert payment.provider == "stripe" and payment.provider_reference == "cs_test_unique"
    assert payment.payment_url == "https://checkout.stripe.com/c/pay/x"
    db.close()


def test_carte_diaspora_payee_en_euros(client, configured):
    db = TestingSessionLocal()
    user = _user(db, phone="+14155550123")
    with patch.object(stripe.checkout.Session, "create",
                      return_value=SimpleNamespace(id="cs_eur", url="https://checkout.stripe.com/c/pay/e")) as create:
        create_payment(db, user, kind="VERIFICATION", amount=5000, description="Vérification", metadata={}, method="card")
    price = create.call_args.kwargs["line_items"][0]["price_data"]
    assert price["currency"] == "eur" and price["unit_amount"] == 763
    db.close()


def test_abonnement_certifie_par_stripe_billing(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    with patch.object(stripe.Price, "list", return_value=SimpleNamespace(data=[])), \
            patch.object(stripe.Product, "retrieve", side_effect=stripe.InvalidRequestError("absent", None)), \
            patch.object(stripe.Product, "create") as product_create, \
            patch.object(stripe.Price, "create", return_value=SimpleNamespace(id="price_123")) as price_create, \
            patch.object(stripe.checkout.Session, "create",
                         return_value=SimpleNamespace(id="cs_sub", url="https://checkout.stripe.com/c/pay/s")) as create:
        payment = _certified_payment(db, user, method="card")
    assert product_create.call_args.kwargs["id"] == "pokou-CERTIFIED_SUBSCRIPTION-PARTICULIER_MONTHLY"
    assert price_create.call_args.kwargs["recurring"] == {"interval": "month", "interval_count": 1}
    assert price_create.call_args.kwargs["unit_amount"] == 590
    params = create.call_args.kwargs
    assert params["mode"] == "subscription"
    assert params["line_items"] == [{"price": "price_123", "quantity": 1}]
    assert params["subscription_data"]["metadata"]["payment_id"] == str(payment.id)
    db.close()


def test_mobile_money_direct_par_paydunya(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    response = MagicMock(status_code=200)
    response.json.return_value = {"response_code": "00", "token": "test_tok_1",
                                  "response_text": "https://app.paydunya.com/sandbox-checkout/invoice/test_tok_1"}
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=response) as post:
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="Vérification",
                                 metadata={}, method="mobile_money")
    assert post.call_args.args[0] == "https://app.paydunya.com/sandbox-api/v1/checkout-invoice/create"
    body = post.call_args.kwargs["json"]
    assert body["invoice"]["total_amount"] == 5000
    assert body["custom_data"]["payment_id"] == payment.id
    assert body["actions"]["callback_url"].endswith("/api/v1/webhooks/paydunya")
    assert post.call_args.kwargs["headers"]["PAYDUNYA-MASTER-KEY"] == MASTER_KEY
    assert payment.provider == "paydunya" and payment.provider_reference == "test_tok_1"
    db.close()


# ── Webhooks Stripe ─────────────────────────────────────────────────────


def test_webhook_stripe_signe_confirme_et_pose_l_effet(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    user_id = user.id
    payment = _certified_payment(db, user)
    payment_id = payment.id
    db.close()

    response = _post_stripe(client, _session_completed(payment_id))
    assert response.status_code == 200, response.text
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "CONFIRMED"
        sub = db.query(CertifiedSubscription).filter_by(user_id=user_id).one()
        assert sub.current_period_end is not None
        # Le nom saisi sur une carte ne vérifie pas l'identité.
        assert sub.wallet_holder_name is None


def test_webhook_stripe_signature_fausse_refusee(client, configured):
    db = TestingSessionLocal()
    payment_id = _certified_payment(db, _user(db)).id
    db.close()
    response = _post_stripe(client, _session_completed(payment_id), secret="whsec_autre")
    assert response.status_code == 400
    assert client.post("/api/v1/webhooks/stripe", content=b"{}").status_code == 400
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"


def test_webhook_stripe_sans_secret_ferme(client, configured, monkeypatch):
    monkeypatch.setattr(configured, "stripe_webhook_secret", "")
    assert _post_stripe(client, _session_completed(1)).status_code == 400


def test_webhook_stripe_idempotent(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    payment_id = _certified_payment(db, user).id
    db.close()
    event = _session_completed(payment_id, event_id="evt_double")
    assert _post_stripe(client, event).json()["status"] == "confirmed"
    assert _post_stripe(client, event).json()["status"] == "duplicate"
    with TestingSessionLocal() as db:
        assert db.query(PaymentWebhookEvent).filter_by(event_id="evt_double").count() == 1


def test_abonnement_renouvele_par_invoice_paid(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    user_id = user.id
    payment_id = _certified_payment(db, user).id
    db.close()
    _post_stripe(client, _session_completed(payment_id, mode="subscription", subscription="sub_1"))
    with TestingSessionLocal() as db:
        first_end = db.query(CertifiedSubscription).filter_by(user_id=user_id).one().current_period_end
        assert db.query(PaymentSubscription).filter_by(external_id="sub_1").one().initial_payment_id == payment_id

    # La première facture double checkout.session.completed : sans effet.
    first_invoice = {"id": "evt_inv_0", "type": "invoice.paid", "data": {"object": {
        "id": "in_0", "billing_reason": "subscription_create", "subscription": "sub_1", "amount_paid": 590,
        "currency": "xof", "subscription_details": {"metadata": {"payment_id": str(payment_id)}}}}}
    assert _post_stripe(client, first_invoice).json()["already_processed"] is True

    renewal = {"id": "evt_inv_1", "type": "invoice.paid", "data": {"object": {
        "id": "in_1", "billing_reason": "subscription_cycle", "amount_paid": 590, "currency": "xof",
        "parent": {"subscription_details": {"subscription": "sub_1",
                                            "metadata": {"payment_id": str(payment_id)}}}}}}
    assert _post_stripe(client, renewal).json()["status"] == "confirmed"
    # Rejoué (même facture, nouvel identifiant d'évènement) : pas deux mois.
    assert _post_stripe(client, {**renewal, "id": "evt_inv_1_bis"}).json()["status"] == "duplicate"
    with TestingSessionLocal() as db:
        renewals = db.query(MarketplacePayment).filter_by(provider_reference="in_1").all()
        assert len(renewals) == 1 and renewals[0].status == "CONFIRMED"
        assert renewals[0].metadata_json["renewal_of"] == payment_id
        assert renewals[0].metadata_json["plan"] == "PARTICULIER_MONTHLY"
        second_end = db.query(CertifiedSubscription).filter_by(user_id=user_id).one().current_period_end
        assert (second_end - first_end).days == 30


def test_echec_et_resiliation_d_abonnement(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    payment_id = _certified_payment(db, user).id
    db.close()
    _post_stripe(client, _session_completed(payment_id, mode="subscription", subscription="sub_2"))
    failed = {"id": "evt_f", "type": "invoice.payment_failed", "data": {"object": {
        "id": "in_f", "subscription": "sub_2", "billing_reason": "subscription_cycle"}}}
    assert _post_stripe(client, failed).json()["status"] == "past_due"
    period_end = int(datetime(2027, 1, 1).timestamp())
    updated = {"id": "evt_u", "type": "customer.subscription.updated", "data": {"object": {
        "id": "sub_2", "status": "active", "cancel_at_period_end": True, "current_period_end": period_end}}}
    assert _post_stripe(client, updated).json()["status"] == "active"
    deleted = {"id": "evt_d", "type": "customer.subscription.deleted", "data": {"object": {
        "id": "sub_2", "status": "canceled"}}}
    assert _post_stripe(client, deleted).json()["status"] == "canceled"
    with TestingSessionLocal() as db:
        row = db.query(PaymentSubscription).filter_by(external_id="sub_2").one()
        assert row.status == "canceled" and row.cancel_at_period_end is False


def test_session_expiree_marque_l_echec(client, configured):
    db = TestingSessionLocal()
    payment_id = _certified_payment(db, _user(db)).id
    db.close()
    event = {"id": "evt_exp", "type": "checkout.session.expired", "data": {"object": {
        "id": "cs_x", "metadata": {"payment_id": str(payment_id)}}}}
    assert _post_stripe(client, event).json()["status"] == "failed"
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "FAILED"


# ── IPN PayDunya ────────────────────────────────────────────────────────


def _paydunya_payment(db, user):
    response = MagicMock(status_code=200)
    response.json.return_value = {"response_code": "00", "token": "test_tok_ipn", "response_text": "https://x"}
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=response):
        return _certified_payment(db, user, method="mobile_money")


def _ipn(payment_id, status="completed", hash_value=None, token="test_tok_ipn"):
    return urlencode({
        "data[hash]": hash_value or hashlib.sha512(MASTER_KEY.encode()).hexdigest(),
        "data[status]": status,
        "data[invoice][token]": token,
        "data[invoice][total_amount]": "590",
        "data[custom_data][payment_id]": str(payment_id),
        "data[customer][name]": "Kossi Amegan",
    })


def _confirm_response(status="completed", payment_id=None):
    response = MagicMock(status_code=200)
    response.json.return_value = {"response_code": "00", "status": status, "mode": "test",
                                  "invoice": {"token": "test_tok_ipn", "total_amount": 590},
                                  "custom_data": {"payment_id": payment_id},
                                  "customer": {"name": "Kossi Amegan"}}
    return response


def _post_ipn(client, body):
    return client.post("/api/v1/webhooks/paydunya", content=body,
                       headers={"Content-Type": "application/x-www-form-urlencoded"})


def test_ipn_paydunya_hash_et_relecture(client, configured):
    db = TestingSessionLocal()
    user = _user(db)
    user_id = user.id
    payment_id = _paydunya_payment(db, user).id
    db.close()
    with patch("app.services.payments.paydunya_client.httpx.get",
               return_value=_confirm_response(payment_id=payment_id)) as get:
        response = _post_ipn(client, _ipn(payment_id))
    assert response.status_code == 200, response.text
    assert get.call_args.args[0].endswith("/checkout-invoice/confirm/test_tok_ipn")
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "CONFIRMED"
        sub = db.query(CertifiedSubscription).filter_by(user_id=user_id).one()
        # Mobile money : le nom du payeur vérifie le badge.
        assert sub.status == "ACTIVE" and sub.wallet_holder_name == "Kossi Amegan"
    # Rappel identique : idempotent.
    assert _post_ipn(client, _ipn(payment_id)).json()["status"] == "duplicate"


def test_ipn_paydunya_hash_faux_refuse(client, configured):
    db = TestingSessionLocal()
    payment_id = _paydunya_payment(db, _user(db)).id
    db.close()
    assert _post_ipn(client, _ipn(payment_id, hash_value="0" * 128)).status_code == 401
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"


def test_ipn_paydunya_non_confirme_a_la_relecture(client, configured):
    """Un IPN « completed » que PayDunya ne confirme pas n'accorde rien, et
    n'est pas retenu : le rappel suivant sera traité."""
    db = TestingSessionLocal()
    payment_id = _paydunya_payment(db, _user(db)).id
    db.close()
    with patch("app.services.payments.paydunya_client.httpx.get",
               return_value=_confirm_response(status="pending", payment_id=payment_id)):
        assert _post_ipn(client, _ipn(payment_id)).status_code == 503
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"
    with patch("app.services.payments.paydunya_client.httpx.get",
               return_value=_confirm_response(payment_id=payment_id)):
        assert _post_ipn(client, _ipn(payment_id)).json()["status"] == "confirmed"


def test_ipn_paydunya_annule(client, configured):
    db = TestingSessionLocal()
    payment_id = _paydunya_payment(db, _user(db)).id
    db.close()
    with patch("app.services.payments.paydunya_client.httpx.get",
               return_value=_confirm_response(status="cancelled", payment_id=payment_id)):
        assert _post_ipn(client, _ipn(payment_id, status="cancelled")).json()["status"] == "failed"
