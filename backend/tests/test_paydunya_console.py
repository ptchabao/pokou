"""PayDunya, seul fournisseur mobile money : conformité à la documentation,
configuration depuis la console, IPN, et retrait de Semoa.

Aucun appel réseau : PayDunya est simulé (httpx remplacé).
"""
import hashlib
import json
from unittest.mock import MagicMock, patch
from urllib.parse import urlencode

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.config import get_settings
from app.core.database import Base, get_db
from app.core.security import hash_password
from app.main import app
from app.models import AuditLog, MarketplacePayment, PaymentWebhookEvent, SystemSetting, User, UserRole
from app.services.marketplace.marketplace_monetization_service import create_payment
from app.services.payments import checkout, paydunya_client, paydunya_settings, registry
from app.services.payments.base import CheckoutRequest
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_paydunya_console.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

ENV_MASTER = "env-master-key-0001"
CONSOLE_MASTER = "console-master-key-9876"


def _db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture()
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


@pytest.fixture()
def env_keys(monkeypatch):
    """Les clés PayDunya des variables d'environnement (repli)."""
    s = get_settings()
    monkeypatch.setattr(s, "paydunya_master_key", ENV_MASTER)
    monkeypatch.setattr(s, "paydunya_private_key", "test_private_env_key")
    monkeypatch.setattr(s, "paydunya_token", "env_token_abcdef")
    monkeypatch.setattr(s, "paydunya_mode", "test")
    monkeypatch.setattr(s, "paydunya_store_name", "")
    return s


@pytest.fixture()
def no_env_keys(monkeypatch):
    s = get_settings()
    for key in ("paydunya_master_key", "paydunya_private_key", "paydunya_token", "paydunya_store_name"):
        monkeypatch.setattr(s, key, "")
    monkeypatch.setattr(s, "paydunya_mode", "test")
    return s


def _staff(role=UserRole.ADMIN, phone="+22890700001"):
    with TestingSessionLocal() as db:
        user = User(phone=phone, full_name="Équipe", is_active=True, role=role,
                    console_password_hash=hash_password("motdepasse-solide"))
        db.add(user)
        db.commit()
        uid = user.id
    return console_bearer(TestingSessionLocal, uid)


def _buyer(db, phone="+22890001111", name="Kossi Amegan"):
    user = User(phone=phone, full_name=name, email="kossi@exemple.test", is_active=True)
    db.add(user)
    db.commit()
    return user


def _created(token="test_tok_1"):
    response = MagicMock(status_code=200)
    response.json.return_value = {"response_code": "00", "token": token, "description": "Checkout Invoice Created",
                                  "response_text": f"https://app.paydunya.com/sandbox-checkout/invoice/{token}"}
    return response


def _confirmed(status="completed", payment_id=None, amount=5000, mode="test", token="test_tok_1"):
    response = MagicMock(status_code=200)
    response.json.return_value = {
        "response_code": "00", "response_text": "Transaction Found", "status": status, "mode": mode,
        "hash": "ignoré", "invoice": {"token": token, "total_amount": amount, "description": "Vérification"},
        "custom_data": {"payment_id": payment_id, "kind": "VERIFICATION"},
        "customer": {"name": "Kossi Amegan", "phone": "90001111", "email": "kossi@exemple.test"},
    }
    return response


def _ipn(payment_id, master=ENV_MASTER, status="completed", token="test_tok_1", amount="5000"):
    return urlencode({
        "data[response_code]": "00",
        "data[hash]": hashlib.sha512(master.encode()).hexdigest(),
        "data[status]": status,
        "data[mode]": "test",
        "data[invoice][token]": token,
        "data[invoice][total_amount]": amount,
        "data[custom_data][payment_id]": str(payment_id),
        "data[customer][name]": "Kossi Amegan",
    })


def _post_ipn(client, body):
    return client.post("/api/v1/webhooks/paydunya", content=body,
                       headers={"Content-Type": "application/x-www-form-urlencoded"})


def _open_payment(kind="VERIFICATION", amount=5000, token="test_tok_1"):
    db = TestingSessionLocal()
    user = db.query(User).filter_by(phone="+22890001111").first() or _buyer(db)
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=_created(token)) as post:
        payment = create_payment(db, user, kind=kind, amount=amount, description="Vérification vendeur",
                                 metadata={}, method="mobile_money")
    payment_id = payment.id
    db.close()
    return payment_id, post


# ── Conformité à la documentation (checkout-invoice) ────────────────────


def test_facture_en_tetes_et_corps_conformes(client, env_keys):
    payment_id, post = _open_payment()
    url = post.call_args.args[0]
    assert url == "https://app.paydunya.com/sandbox-api/v1/checkout-invoice/create"
    headers = post.call_args.kwargs["headers"]
    assert headers == {"PAYDUNYA-MASTER-KEY": ENV_MASTER, "PAYDUNYA-PRIVATE-KEY": "test_private_env_key",
                       "PAYDUNYA-TOKEN": "env_token_abcdef", "Content-Type": "application/json"}
    body = post.call_args.kwargs["json"]
    # Nœuds obligatoires : invoice.total_amount et store.name.
    assert body["invoice"]["total_amount"] == 5000 and isinstance(body["invoice"]["total_amount"], int)
    assert body["invoice"]["description"] == "Vérification vendeur"
    assert body["store"]["name"] == "Pokou"
    # Le client se pré-remplit sous `invoice`, pas à la racine.
    assert "customer" not in body
    assert body["invoice"]["customer"] == {"name": "Kossi Amegan", "email": "kossi@exemple.test",
                                           "phone": "+22890001111"}
    actions = body["actions"]
    assert actions["callback_url"] == "https://api.pokou.app/api/v1/webhooks/paydunya"
    assert "/paiement/retour/" in actions["return_url"] and actions["return_url"].endswith("?issue=succes")
    assert actions["cancel_url"].endswith("?issue=annule")
    assert body["custom_data"] == {"payment_id": payment_id, "kind": "VERIFICATION"}
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        assert payment.provider == "paydunya" and payment.provider_reference == "test_tok_1"
        assert payment.payment_url == "https://app.paydunya.com/sandbox-checkout/invoice/test_tok_1"
        assert payment.metadata_json["charged_amount"] == 5000


def test_mode_live_et_url_de_production(client, env_keys, monkeypatch):
    monkeypatch.setattr(env_keys, "paydunya_mode", "live")
    monkeypatch.setattr(env_keys, "paydunya_private_key", "live_private_env_key")
    _, post = _open_payment()
    assert post.call_args.args[0] == "https://app.paydunya.com/api/v1/checkout-invoice/create"


def test_pokou_certifie_sans_nom_pre_rempli():
    """Le nom du payeur vérifie le badge : on ne le pré-remplit pas, sinon
    PayDunya nous renverrait notre propre saisie."""
    request = CheckoutRequest(payment_id=7, kind="CERTIFIED_SUBSCRIPTION", amount=590, currency="XOF",
                              description="Pokou certifié", success_url="https://s", cancel_url="https://c",
                              customer_phone="+22890001111", customer_name="Kossi Amegan")
    body = paydunya_client.provider.build_invoice(request, "Pokou")
    assert "name" not in body["invoice"]["customer"] and body["invoice"]["customer"]["phone"] == "+22890001111"


def test_refus_de_paydunya_ne_part_pas(client, env_keys):
    refused = MagicMock(status_code=200)
    refused.json.return_value = {"response_code": "1001", "response_text": "Invalid Masterkey"}
    db = TestingSessionLocal()
    user = _buyer(db)
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=refused):
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="x", metadata={},
                                 method="mobile_money")
    assert payment.status == "FAILED" and "Invalid Masterkey" in payment.metadata_json["error"]
    db.close()


# ── Configuration : console d'abord, environnement en repli ─────────────


def test_cles_lues_dans_la_console_avec_repli_sur_l_environnement(client, env_keys):
    with TestingSessionLocal() as db:
        config = paydunya_settings.load(db)
        assert config.master_key == ENV_MASTER and config.sources["master_key"] == "env"
        db.add(SystemSetting(key="paydunya_master_key", value=CONSOLE_MASTER))
        db.add(SystemSetting(key="paydunya_store_name", value="Pokou Togo"))
        db.commit()
        config = paydunya_settings.load(db)
        assert config.master_key == CONSOLE_MASTER and config.sources["master_key"] == "console"
        # Les autres champs, vides dans la console, viennent de l'environnement.
        assert config.private_key == "test_private_env_key" and config.sources["private_key"] == "env"
        assert config.store_name == "Pokou Togo"
    # Pris en compte au paiement suivant, sans redéploiement ni cache.
    _, post = _open_payment()
    assert post.call_args.kwargs["headers"]["PAYDUNYA-MASTER-KEY"] == CONSOLE_MASTER
    assert post.call_args.kwargs["json"]["store"]["name"] == "Pokou Togo"


def test_console_seule_sans_environnement(client, no_env_keys):
    with TestingSessionLocal() as db:
        assert registry.provider_for("mobile_money", db) is None
        for key, value in (("paydunya_master_key", CONSOLE_MASTER), ("paydunya_private_key", "test_private_c0ns0le"),
                           ("paydunya_token", "console_token_1234")):
            db.add(SystemSetting(key=key, value=value))
        db.commit()
        assert registry.provider_for("mobile_money", db).name == "paydunya"


# ── IPN : hash, relecture, idempotence ──────────────────────────────────


def test_ipn_bon_hash_relu_puis_accorde_et_idempotent(client, env_keys):
    payment_id, _ = _open_payment()
    with patch("app.services.payments.paydunya_client.httpx.get",
               return_value=_confirmed(payment_id=payment_id)) as get:
        response = _post_ipn(client, _ipn(payment_id))
    assert response.status_code == 200, response.text
    assert response.json()["status"] == "confirmed"
    # Relu chez PayDunya, avec les mêmes en-têtes, AVANT d'accorder.
    assert get.call_args.args[0] == "https://app.paydunya.com/sandbox-api/v1/checkout-invoice/confirm/test_tok_1"
    assert get.call_args.kwargs["headers"]["PAYDUNYA-PRIVATE-KEY"] == "test_private_env_key"
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "CONFIRMED"
    # Rappel identique : rien de plus, pas même une relecture.
    with patch("app.services.payments.paydunya_client.httpx.get") as get_again:
        assert _post_ipn(client, _ipn(payment_id)).json()["status"] == "duplicate"
    get_again.assert_not_called()
    with TestingSessionLocal() as db:
        assert db.query(PaymentWebhookEvent).filter_by(provider="paydunya").count() == 1


def test_ipn_mauvais_hash_refuse_sans_relecture(client, env_keys):
    payment_id, _ = _open_payment()
    with patch("app.services.payments.paydunya_client.httpx.get") as get:
        response = _post_ipn(client, _ipn(payment_id, master="pas-la-bonne-cle"))
    assert response.status_code == 401
    get.assert_not_called()
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"


def test_ipn_verifie_avec_la_cle_de_la_console(client, env_keys):
    with TestingSessionLocal() as db:
        db.add(SystemSetting(key="paydunya_master_key", value=CONSOLE_MASTER))
        db.commit()
    payment_id, _ = _open_payment()
    assert _post_ipn(client, _ipn(payment_id, master=ENV_MASTER)).status_code == 401
    with patch("app.services.payments.paydunya_client.httpx.get", return_value=_confirmed(payment_id=payment_id)):
        assert _post_ipn(client, _ipn(payment_id, master=CONSOLE_MASTER)).json()["status"] == "confirmed"


def test_ipn_rien_n_est_accorde_si_la_relecture_echoue(client, env_keys):
    import httpx

    payment_id, _ = _open_payment()
    with patch("app.services.payments.paydunya_client.httpx.get", side_effect=httpx.ConnectError("hors ligne")):
        response = _post_ipn(client, _ipn(payment_id))
    assert response.status_code == 503
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"
        # Pas retenu : le rappel de PayDunya sera traité.
        assert db.query(PaymentWebhookEvent).count() == 0


@pytest.mark.parametrize("confirmed_kwargs, reason", [
    ({"amount": 100}, "amount mismatch"),
    ({"mode": "live"}, "mode mismatch"),
    ({"payment_id": 999}, "payment mismatch"),
])
def test_ipn_facture_qui_ne_correspond_pas_refusee(client, env_keys, confirmed_kwargs, reason):
    payment_id, _ = _open_payment()
    kwargs = {"payment_id": payment_id, **confirmed_kwargs}
    with patch("app.services.payments.paydunya_client.httpx.get", return_value=_confirmed(**kwargs)):
        response = _post_ipn(client, _ipn(payment_id))
    assert response.json() == {"status": "ignored", "reason": reason}
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "PENDING"


def test_ipn_annulee_relue_avant_l_echec(client, env_keys):
    payment_id, _ = _open_payment()
    # L'IPN dit « cancelled », PayDunya dit encore « completed » : la relecture
    # l'emporte — un hash fuité ne permet pas non plus d'annuler un paiement.
    with patch("app.services.payments.paydunya_client.httpx.get", return_value=_confirmed(payment_id=payment_id)):
        assert _post_ipn(client, _ipn(payment_id, status="cancelled")).json()["status"] == "confirmed"


def test_retour_du_payeur_relit_avec_les_memes_controles(client, env_keys):
    payment_id, _ = _open_payment()
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        with patch("app.services.payments.paydunya_client.httpx.get",
                   return_value=_confirmed(payment_id=payment_id, amount=1)):
            assert checkout.refresh_from_provider(db, payment).status == "PENDING"
        with patch("app.services.payments.paydunya_client.httpx.get",
                   return_value=_confirmed(payment_id=payment_id)):
            assert checkout.refresh_from_provider(db, payment).status == "CONFIRMED"


# ── Plus aucun paiement chez Semoa ──────────────────────────────────────


def test_aucune_creation_chez_semoa(client, no_env_keys, caplog):
    assert "semoa" not in registry.PROVIDERS
    with pytest.raises(ImportError):
        from app.services.payments import semoa_client  # noqa: F401
    db = TestingSessionLocal()
    user = _buyer(db)
    with patch("httpx.post") as post, caplog.at_level("ERROR"):
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="x", metadata={},
                                 method="mobile_money")
    post.assert_not_called()
    assert payment.status == "FAILED"
    assert payment.metadata_json["error"] == "Paiement mobile money momentanément indisponible"
    assert payment.provider != "semoa"
    assert any("PayDunya n'est pas configuré" in r.getMessage() for r in caplog.records)
    db.close()


def _semoa_history(db, user_id, reference, status="PENDING"):
    payment = MarketplacePayment(user_id=user_id, kind="VERIFICATION", amount=5000, currency="XOF",
                                 provider="semoa", provider_reference=reference, status=status, metadata_json={})
    db.add(payment)
    db.commit()
    return payment.id


def test_webhook_semoa_en_sursis_seulement_pour_les_paiements_semoa(client, env_keys):
    with TestingSessionLocal() as db:
        db.add(SystemSetting(key="semoa_webhook_secret", value="secret-semoa-historique-1"))
        user_id = _buyer(db).id
        semoa_id = _semoa_history(db, user_id, "marketplace-payment-old-1")
        db.commit()
    paydunya_id, _ = _open_payment()
    url = "/api/v1/webhooks/marketplace-payment/semoa?secret=secret-semoa-historique-1"
    # Un paiement PayDunya ne se confirme jamais par cette route.
    assert client.post(url, json={"reference": "test_tok_1", "status": "paid"}).status_code == 404
    # Mauvais secret : refusé.
    assert client.post(url.replace("historique-1", "historique-2"),
                       json={"reference": "marketplace-payment-old-1", "status": "paid"}).status_code == 401
    done = client.post(url, json={"reference": "marketplace-payment-old-1", "status": "paid"})
    assert done.status_code == 200 and done.json()["status"] == "confirmed"
    again = client.post(url, json={"reference": "marketplace-payment-old-1", "status": "paid"})
    assert again.json()["already_processed"] is True
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, semoa_id).status == "CONFIRMED"
        assert db.get(MarketplacePayment, paydunya_id).status == "PENDING"


# ── Console : page Paiements ────────────────────────────────────────────


def _last_audit():
    with TestingSessionLocal() as db:
        return db.query(AuditLog).order_by(AuditLog.id.desc()).first()


def test_console_droits(client, env_keys):
    support = _staff(UserRole.SUPPORT, "+22890700002")
    assert client.get("/api/v1/admin/payments/paydunya", headers=support).status_code == 403
    assert client.put("/api/v1/admin/payments/paydunya", json={"mode": "test"}, headers=support).status_code == 403
    assert client.post("/api/v1/admin/payments/paydunya/test", headers=support).status_code == 403
    assert client.get("/api/v1/admin/payments/recent", headers=support).status_code == 403


def test_console_secrets_jamais_en_clair(client, env_keys):
    admin = _staff()
    view = client.get("/api/v1/admin/payments/paydunya", headers=admin)
    assert view.status_code == 200
    data = view.json()
    assert data["configured"] is True and data["mode"] == "test"
    assert data["fields"]["master_key"] == {"label": "Clé principale", "configured": True,
                                            "last4": "••••0001", "source": "env"}
    assert data["ipn_url"] == "https://api.pokou.app/api/v1/webhooks/paydunya"
    assert ENV_MASTER not in view.text and "test_private_env_key" not in view.text

    body = {"master_key": CONSOLE_MASTER, "private_key": "test_private_console_ZZ42", "token": "",
            "mode": "test", "store_name": "Pokou Togo"}
    saved = client.put("/api/v1/admin/payments/paydunya", json=body, headers=admin)
    assert saved.status_code == 200, saved.text
    out = saved.json()
    assert out["fields"]["master_key"]["last4"] == "••••9876" and out["fields"]["master_key"]["source"] == "console"
    # Champ vide : la valeur existante est conservée (ici, celle de l'environnement).
    assert out["fields"]["token"]["source"] == "env" and out["fields"]["token"]["last4"] == "••••cdef"
    assert out["store_name"] == "Pokou Togo"
    for text in (saved.text, client.get("/api/v1/admin/payments/paydunya", headers=admin).text):
        assert CONSOLE_MASTER not in text and body["private_key"] not in text
    audit = _last_audit()
    assert audit.action == "paydunya_settings_update"
    assert set(audit.changes["replaced"]) == {"master_key", "private_key"}
    dumped = json.dumps(audit.changes)
    assert CONSOLE_MASTER not in dumped and body["private_key"] not in dumped
    with TestingSessionLocal() as db:
        assert db.query(SystemSetting).filter_by(key="paydunya_master_key").one().value == CONSOLE_MASTER
        assert db.query(SystemSetting).filter_by(key="paydunya_token").first() is None

    # Enregistrer à nouveau avec des champs vides : rien ne change.
    again = client.put("/api/v1/admin/payments/paydunya", json={"mode": "test"}, headers=admin)
    assert again.json()["fields"]["master_key"]["last4"] == "••••9876"
    # Effacer la valeur de la console : retour à l'environnement.
    cleared = client.put("/api/v1/admin/payments/paydunya", json={"mode": "test", "clear": ["master_key"]},
                         headers=admin)
    assert cleared.json()["fields"]["master_key"]["source"] == "env"
    assert _last_audit().changes["cleared"] == ["master_key"]


def test_console_validation(client, env_keys):
    admin = _staff()
    put = lambda body: client.put("/api/v1/admin/payments/paydunya", json=body, headers=admin)  # noqa: E731
    assert put({"mode": "prod"}).status_code == 422
    assert put({"mode": "test", "master_key": "trop court"}).status_code == 422
    assert put({"mode": "test", "inconnu": 1}).status_code == 422
    # La clé privée de l'environnement est une clé de test : pas de live avec elle.
    assert put({"mode": "live"}).status_code == 422
    assert put({"mode": "live", "private_key": "live_private_abcdefgh"}).status_code == 200
    assert put({"mode": "test"}).status_code == 422
    assert _last_audit().changes["mode"] == {"from": "test", "to": "live"}


def test_console_tester_la_connexion(client, env_keys):
    admin = _staff()
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=_created("test_essai")) as post, \
            patch("app.services.payments.paydunya_client.httpx.get",
                  return_value=_confirmed(status="pending", token="test_essai")) as get:
        result = client.post("/api/v1/admin/payments/paydunya/test", headers=admin)
    assert result.status_code == 200
    assert result.json()["ok"] is True and result.json()["mode"] == "test"
    # Une facture d'essai, sans adresse de rappel : jamais payée, aucun effet.
    payload = post.call_args.kwargs["json"]
    assert post.call_args.args[0].startswith("https://app.paydunya.com/sandbox-api/v1/")
    assert payload["invoice"]["total_amount"] == 200 and "actions" not in payload
    assert get.call_args.args[0].endswith("/checkout-invoice/confirm/test_essai")
    assert ENV_MASTER not in result.text
    assert _last_audit().action == "paydunya_connection_test" and _last_audit().changes == {"mode": "test", "ok": True}
    with TestingSessionLocal() as db:
        assert db.query(MarketplacePayment).count() == 0

    refused = MagicMock(status_code=200)
    refused.json.return_value = {"response_code": "1001", "response_text": "Invalid Masterkey"}
    with patch("app.services.payments.paydunya_client.httpx.post", return_value=refused):
        result = client.post("/api/v1/admin/payments/paydunya/test", headers=admin).json()
    assert result["ok"] is False and "Invalid Masterkey" in result["message"]


def test_console_tester_sans_cles(client, no_env_keys):
    admin = _staff()
    with patch("httpx.post") as post:
        result = client.post("/api/v1/admin/payments/paydunya/test", headers=admin).json()
    post.assert_not_called()
    assert result == {"ok": False, "mode": "test", "message": "Clés PayDunya incomplètes"}


def test_console_paiements_historiques_semoa_lisibles(client, env_keys):
    admin = _staff()
    with TestingSessionLocal() as db:
        user_id = _buyer(db).id
        _semoa_history(db, user_id, "marketplace-payment-old-9", status="CONFIRMED")
        _semoa_history(db, user_id, "marketplace-payment-old-10")
    _open_payment()
    listing = client.get("/api/v1/admin/payments/recent", headers=admin)
    assert listing.status_code == 200
    data = listing.json()
    labels = {item["provider"]: item["provider_label"] for item in data["items"]}
    assert labels["semoa"] == "Semoa (historique)" and labels["paydunya"] == "PayDunya"
    assert data["counts"]["semoa"] == 2 and data["semoa_pending"] == 1
    only = client.get("/api/v1/admin/payments/recent?provider=semoa", headers=admin).json()["items"]
    assert {i["provider"] for i in only} == {"semoa"} and len(only) == 2
