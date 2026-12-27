"""PayGate Global (Togo : Flooz, T-Money) : paiement direct et redirection,
choix du fournisseur mobile money, IPN non signée (relecture obligatoire),
relecture par la page, et console.

Aucun appel réseau : PayGate est TOUJOURS simulé (httpx remplacé).
"""
import json
import logging
import re
from datetime import datetime, timedelta
from unittest.mock import MagicMock, patch
from urllib.parse import parse_qs, urlparse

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
from app.services.payments import checkout, paygate_client, paygate_settings, registry
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_paygate.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

KEY = "pg-secret-key-0123456789abcdef"
CONSOLE_KEY = "pg-console-key-ZZZZ9876"
LINK = "lien-public-4242"
TOGO = "+22890001111"
IVORY = "+2250707000000"
HTTPX_POST = "app.services.payments.paygate_client.httpx.post"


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
    yield TestClient(app, follow_redirects=False)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


@pytest.fixture(autouse=True)
def settings(monkeypatch):
    """PayGate configuré par l'environnement (repli) ; PayDunya absent."""
    s = get_settings()
    monkeypatch.setattr(s, "paygate_auth_token", KEY)
    monkeypatch.setattr(s, "paygate_payment_link_id", "")
    monkeypatch.setattr(s, "paygate_method", "direct")
    monkeypatch.setattr(s, "mobile_money_provider", "auto")
    for key in ("paydunya_master_key", "paydunya_private_key", "paydunya_token", "paydunya_store_name",
                "stripe_secret_key"):
        monkeypatch.setattr(s, key, "")
    monkeypatch.setattr(s, "paydunya_mode", "test")
    monkeypatch.setattr(s, "payment_checkout_mode", "web")
    return s


@pytest.fixture()
def with_paydunya(settings, monkeypatch):
    monkeypatch.setattr(settings, "paydunya_master_key", "env-master-key-0001")
    monkeypatch.setattr(settings, "paydunya_private_key", "test_private_env_key")
    monkeypatch.setattr(settings, "paydunya_token", "env_token_abcdef")
    return settings


def _response(body, status_code=200):
    response = MagicMock(status_code=status_code)
    if isinstance(body, (dict, list)):
        response.json.return_value = body
        response.text = json.dumps(body)
    else:
        response.json.side_effect = ValueError("pas du JSON")
        response.text = str(body)
    return response


class Gateway:
    """PayGate simulé : une réponse par adresse, chaque appel noté."""

    def __init__(self, status=2, amount=None, pay=None, balance=None, status_http=200, tx=778899):
        self.status = status
        self.amount = amount
        self.tx = tx
        self.pay = pay if pay is not None else {"tx_reference": tx, "status": 0}
        self.balance = balance if balance is not None else ({"flooz": 15000, "tmoney": 4200.5}, 200)
        self.status_http = status_http
        self.calls: list[tuple[str, dict]] = []

    def __call__(self, url, json=None, headers=None, timeout=None):  # noqa: A002 — signature d'httpx.post
        self.calls.append((url, json))
        if url == paygate_settings.PAY_URL:
            return _response(self.pay)
        if url == paygate_settings.STATUS_V2_URL:
            body = {"tx_reference": self.tx, "identifier": json["identifier"], "payment_reference": "MP261227.1",
                    "status": self.status, "datetime": "2026-12-27 10:00:00", "payment_method": "FLOOZ"}
            if self.amount is not None:
                body["amount"] = self.amount
            return _response(body, self.status_http)
        if url == paygate_settings.BALANCE_URL:
            return _response(*self.balance)
        raise AssertionError(f"adresse inattendue : {url}")

    def urls(self, url):
        return [c for c in self.calls if c[0] == url]


def _buyer(phone=TOGO, name="Kossi Amegan"):
    with TestingSessionLocal() as db:
        user = db.query(User).filter_by(phone=phone).first()
        if user is None:
            user = User(phone=phone, full_name=name, is_active=True)
            db.add(user)
            db.commit()
        return user.id


def _purchase(phone=TOGO, amount=5000, kind="VERIFICATION"):
    """Un achat en mode « web » : l'adresse de la page pokou.app/paiement."""
    _buyer(phone)
    with TestingSessionLocal() as db:
        user = db.query(User).filter_by(phone=phone).first()
        payment = create_payment(db, user, kind=kind, amount=amount, description="Vérification vendeur",
                                 metadata={})
        return payment.id, payment.payment_url.rsplit("/", 1)[1]


def _pay_direct(client, gateway, network="FLOOZ", numero="+228 96 12 34 56", **kwargs):
    payment_id, token = _purchase(**kwargs)
    with patch(HTTPX_POST, side_effect=gateway):
        response = client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "direct",
                                                           "reseau": network, "numero": numero})
    assert response.status_code == 303, response.text
    with TestingSessionLocal() as db:
        identifier = db.get(MarketplacePayment, payment_id).provider_reference
    return payment_id, token, identifier, response


def _ipn(client, identifier, amount=5000, **extra):
    body = {"tx_reference": 778899, "identifier": identifier, "amount": amount, "payment_method": "FLOOZ",
            "payment_reference": "MP261227.1", "phone_number": "96123456", "datetime": "2026-12-27 10:00:00",
            **extra}
    return client.post("/api/v1/webhooks/paygate", json=body)


def _status(payment_id):
    with TestingSessionLocal() as db:
        return db.get(MarketplacePayment, payment_id).status


# ── Paiement direct : la page et le corps exact du `pay` ────────────────


def test_page_propose_flooz_tmoney_et_numero_pre_rempli(client):
    _, token = _purchase()
    page = client.get(f"/paiement/{token}")
    assert page.status_code == 200
    assert "Flooz ou T-Money, avec PayGate Global" in page.text
    assert 'value="mobile_money" disabled' not in page.text
    with patch(HTTPX_POST) as post:
        step = client.post(f"/paiement/{token}", data={"methode": "mobile_money"})
    post.assert_not_called()
    assert step.status_code == 200
    # Le numéro du compte, au format togolais, modifiable ; T-Money pré-choisi
    # (90… = Togocel).
    assert 'value="+228 90 00 11 11"' in step.text
    assert 'value="TMONEY" checked' in step.text and 'value="FLOOZ" required' in step.text
    # Le jeton n'est pas consommé tant que rien n'est parti chez PayGate.
    assert client.get(f"/paiement/{token}").status_code == 200
    # Sans identifiant de lien, pas de redirection proposée.
    assert "page PayGate" not in step.text


def test_corps_exact_du_pay(client):
    gateway = Gateway()
    payment_id, token, identifier, response = _pay_direct(client, gateway)
    pays = gateway.urls(paygate_settings.PAY_URL)
    assert len(pays) == 1
    assert re.fullmatch(rf"pk-{payment_id}-[0-9a-f]{{12}}", identifier)
    assert pays[0][1] == {"auth_token": KEY, "phone_number": "96123456", "amount": 5000,
                          "description": "Vérification vendeur", "identifier": identifier, "network": "FLOOZ"}
    assert isinstance(pays[0][1]["amount"], int)
    assert re.fullmatch(rf"https://pokou\.app/paiement/retour/{payment_id}/[0-9a-f]{{32}}\?issue=succes",
                        response.headers["location"])
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        assert payment.provider == "paygate" and payment.status == "PENDING"
        meta = payment.metadata_json
        assert meta["paygate_flow"] == "direct" and meta["paygate_tx_reference"] == "778899"
        assert meta["paygate_network"] == "FLOOZ" and meta["paygate_phone"] == "96123456"
        assert meta["charged_amount"] == 5000 and meta["paygate_requested_amount"] == 5000
    # Jeton à usage unique.
    assert client.get(f"/paiement/{token}").status_code == 410


@pytest.mark.parametrize("data, message", [
    ({"reseau": "", "numero": "+228 96 12 34 56"}, "Choisis Flooz ou T-Money"),
    ({"reseau": "FLOOZ", "numero": "+225 07 07 00 00"}, "Numéro invalide"),
])
def test_formulaire_invalide_rien_ne_part(client, data, message):
    _, token = _purchase()
    with patch(HTTPX_POST) as post:
        page = client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "direct", **data})
    post.assert_not_called()
    assert message in page.text
    assert client.get(f"/paiement/{token}").status_code == 200


def test_refus_de_paygate_rend_le_jeton(client, caplog):
    gateway = Gateway(pay={"status": 4})
    payment_id, token = _purchase()
    with patch(HTTPX_POST, side_effect=gateway), caplog.at_level(logging.DEBUG):
        page = client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "direct",
                                                       "reseau": "TMONEY", "numero": "90001111"})
    assert page.status_code == 200 and "pas pu envoyer la demande" in page.text
    assert _status(payment_id) == "PENDING"
    assert client.get(f"/paiement/{token}").status_code == 200
    assert any("paramètres invalides" in r.getMessage() for r in caplog.records)
    assert all(KEY not in r.getMessage() for r in caplog.records)


def test_numeros_et_reseaux():
    assert paygate_client.normalize_phone("+228 90 00 11 11") == "90001111"
    assert paygate_client.normalize_phone("0022896123456") == "96123456"
    assert paygate_client.normalize_phone("70123456") == "70123456"
    assert paygate_client.normalize_phone("+2250707000000") is None
    assert paygate_client.normalize_phone("60123456") is None
    assert paygate_client.guess_network("90001111") == "TMONEY"
    assert paygate_client.guess_network("96123456") == "FLOOZ"
    assert paygate_client.payment_id_of("pk-12-0123456789ab") == 12
    assert paygate_client.payment_id_of("pk-12-xyz") is None


# ── La clé : jamais dans une URL, jamais dans un journal ────────────────


def test_cle_jamais_dans_une_url_ni_un_journal(client, settings, monkeypatch, caplog):
    monkeypatch.setattr(settings, "paygate_payment_link_id", LINK)
    caplog.set_level(logging.DEBUG)
    # PayGate qui renverrait la clé dans un message d'erreur : elle est masquée.
    echo = Gateway(status=2, pay={"status": 2, "message": f"auth_token {KEY} invalide"},
                   balance=({"error_message": f"IP non autorisée pour {KEY}"}, 403))
    payment_id, token = _purchase()
    with patch(HTTPX_POST, side_effect=echo) as post:
        client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "direct", "reseau": "FLOOZ",
                                                "numero": "96123456"})
        balance = paygate_client.provider.check_balance()
        redirect = client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "redirect"})
    assert KEY not in balance["message"]
    for call in post.call_args_list:
        # La clé n'est que dans le corps JSON, jamais dans l'adresse.
        assert KEY not in call.args[0] and call.args[0].startswith("https://paygateglobal.com/api/")
        assert call.kwargs["json"]["auth_token"] == KEY
        assert "params" not in call.kwargs
    location = redirect.headers["location"]
    assert location.startswith("https://paygateglobal.com/v1/page?") and KEY not in location
    query = parse_qs(urlparse(location).query)
    with TestingSessionLocal() as db:
        identifier = db.get(MarketplacePayment, payment_id).provider_reference
    assert query["token"] == [LINK] and query["amount"] == ["5000"] and query["identifier"] == [identifier]
    assert query["description"] == ["Vérification vendeur"]
    with patch(HTTPX_POST, side_effect=Gateway(status=0, amount=1)):
        _ipn(client, identifier)
    with patch(HTTPX_POST, side_effect=paygate_client.httpx.ConnectError(f"refus {KEY}")):
        _ipn(client, identifier)
    assert caplog.records
    for record in caplog.records:
        assert KEY not in record.getMessage()
        assert KEY not in str(record.exc_info or "")


# ── Choix du fournisseur mobile money ───────────────────────────────────


def _choose(phone, db=None):
    provider = registry.provider_for("mobile_money", db, phone)
    return provider.name if provider else None


def test_choix_auto(client, with_paydunya, monkeypatch):
    with TestingSessionLocal() as db:
        # Togo → PayGate ; autres pays → PayDunya.
        assert _choose(TOGO, db) == "paygate"
        assert _choose(IVORY, db) == "paydunya"
        # Sans clé PayGate : le Togo passe par PayDunya.
        monkeypatch.setattr(with_paydunya, "paygate_auth_token", "")
        assert _choose(TOGO, db) == "paydunya"


def test_choix_auto_sans_paydunya(client):
    with TestingSessionLocal() as db:
        assert _choose(TOGO, db) == "paygate"
        # PayGate ne sert que le Togo en auto : pas de repli pour les autres.
        assert _choose(IVORY, db) is None


def test_choix_force_depuis_la_console(client, with_paydunya):
    with TestingSessionLocal() as db:
        db.add(SystemSetting(key="mobile_money_provider", value="paydunya"))
        db.commit()
        assert _choose(TOGO, db) == "paydunya"
        db.query(SystemSetting).filter_by(key="mobile_money_provider").update({"value": "paygate"})
        db.commit()
        assert _choose(IVORY, db) == "paygate" and _choose(TOGO, db) == "paygate"


def test_choix_force_sans_cle_aucun_repli(client, with_paydunya, monkeypatch):
    monkeypatch.setattr(with_paydunya, "paygate_auth_token", "")
    monkeypatch.setattr(with_paydunya, "mobile_money_provider", "paygate")
    with TestingSessionLocal() as db:
        # PayDunya est configuré, mais PayGate est imposé : indisponible.
        assert _choose(TOGO, db) is None and _choose(IVORY, db) is None


def test_aucun_fournisseur_configure(client, settings, monkeypatch, caplog):
    monkeypatch.setattr(settings, "paygate_auth_token", "")
    _buyer()
    with TestingSessionLocal() as db, patch("httpx.post") as post, caplog.at_level("ERROR"):
        user = db.query(User).filter_by(phone=TOGO).first()
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="x", metadata={},
                                 method="mobile_money")
        assert payment.status == "FAILED"
        assert payment.metadata_json["error"] == "Paiement mobile money momentanément indisponible"
    post.assert_not_called()
    assert any("PayGate n'est pas configuré" in r.getMessage() for r in caplog.records)
    _, token = _purchase()
    with patch("httpx.post") as post:
        page = client.post(f"/paiement/{token}", data={"methode": "mobile_money"})
    post.assert_not_called()
    assert "Paiement mobile money momentanément indisponible" in page.text


def test_parcours_direct_de_l_appli_devine_le_reseau(client):
    """`create_payment(method="mobile_money")` (mode direct) : réseau deviné
    d'après le numéro du compte."""
    _buyer()
    gateway = Gateway()
    with TestingSessionLocal() as db, patch(HTTPX_POST, side_effect=gateway):
        user = db.query(User).filter_by(phone=TOGO).first()
        payment = create_payment(db, user, kind="VERIFICATION", amount=5000, description="x", metadata={},
                                 method="mobile_money")
        assert payment.provider == "paygate" and payment.status == "PENDING"
        assert "/paiement/retour/" in payment.payment_url
    body = gateway.urls(paygate_settings.PAY_URL)[0][1]
    assert body["network"] == "TMONEY" and body["phone_number"] == "90001111"


# ── IPN : relecture obligatoire, montant, idempotence ───────────────────


def test_ipn_statut_relu_0_et_bon_montant_accorde(client):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    gateway = Gateway(status=0)
    with patch(HTTPX_POST, side_effect=gateway):
        response = _ipn(client, identifier)
    assert response.status_code == 200, response.text
    assert response.json()["status"] == "confirmed"
    # Relu chez PayGate (v2, par l'identifier) AVANT d'accorder.
    assert gateway.calls == [(paygate_settings.STATUS_V2_URL, {"auth_token": KEY, "identifier": identifier})]
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        assert payment.status == "CONFIRMED"
        assert payment.metadata_json["paygate_payment_reference"] == "MP261227.1"


def test_ipn_montant_relu_correct_accorde(client):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    with patch(HTTPX_POST, side_effect=Gateway(status=0, amount="5000")):
        assert _ipn(client, identifier).json()["status"] == "confirmed"


@pytest.mark.parametrize("code, expected_status, expected_payment", [
    (2, "pending", "PENDING"),
    (4, "failed", "FAILED"),
    (6, "failed", "FAILED"),
])
def test_ipn_statut_relu_non_reussi_n_accorde_rien(client, code, expected_status, expected_payment):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    # L'IPN dit « payé » (rien ne l'empêche, elle n'est pas signée) : c'est
    # l'état relu qui compte.
    with patch(HTTPX_POST, side_effect=Gateway(status=code)):
        response = _ipn(client, identifier)
    assert response.status_code == 200 and response.json()["status"] == expected_status
    assert _status(payment_id) == expected_payment


@pytest.mark.parametrize("ipn_amount, read_amount", [(5000, 100), (100, None), (100, 5000)])
def test_ipn_montant_different_refuse(client, ipn_amount, read_amount, caplog):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    with patch(HTTPX_POST, side_effect=Gateway(status=0, amount=read_amount)), caplog.at_level("ERROR"):
        response = _ipn(client, identifier, amount=ipn_amount)
    assert response.status_code == 200
    assert response.json() == {"status": "ignored", "reason": "amount mismatch"}
    assert _status(payment_id) == "PENDING"
    assert any("amount mismatch" in r.getMessage() for r in caplog.records)
    with TestingSessionLocal() as db:
        # Rien n'est retenu : une vraie notification sera encore traitée.
        assert db.query(PaymentWebhookEvent).filter_by(provider="paygate").count() == 0


def test_redirection_sans_montant_relu_n_accorde_rien(client, settings, monkeypatch):
    """En redirection, le montant de l'adresse est modifiable par l'acheteur :
    sans montant dans la relecture, rien n'est accordé."""
    monkeypatch.setattr(settings, "paygate_payment_link_id", LINK)
    monkeypatch.setattr(settings, "paygate_method", "redirect")
    payment_id, token = _purchase()
    with patch(HTTPX_POST) as post:
        response = client.post(f"/paiement/{token}", data={"methode": "mobile_money"})
    post.assert_not_called()  # la redirection ne demande aucun appel
    assert response.headers["location"].startswith(paygate_settings.PAGE_URL)
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        identifier = payment.provider_reference
        assert payment.metadata_json["paygate_flow"] == "redirect"
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert _ipn(client, identifier).json() == {"status": "ignored", "reason": "amount unverifiable"}
    with patch(HTTPX_POST, side_effect=Gateway(status=0, amount=5000)):
        assert _ipn(client, identifier).json()["status"] == "confirmed"


def test_ipn_rejouee_idempotente(client):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert _ipn(client, identifier).json()["status"] == "confirmed"
    replay = Gateway(status=0)
    with patch(HTTPX_POST, side_effect=replay):
        again = _ipn(client, identifier)
    assert again.status_code == 200 and again.json()["status"] == "duplicate"
    assert replay.calls == []  # ni relecture, ni second effet
    with TestingSessionLocal() as db:
        assert db.query(PaymentWebhookEvent).filter_by(provider="paygate").count() == 1
        assert db.get(MarketplacePayment, payment_id).status == "CONFIRMED"


def _relaunch(client, payment_id, gateway):
    """Relance depuis le compte : nouveau jeton, nouvelle tentative PayGate."""
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        token = checkout.issue_token(db, payment)
        db.commit()
    with patch(HTTPX_POST, side_effect=gateway):
        response = client.post(f"/paiement/{token}", data={"methode": "mobile_money", "voie": "direct",
                                                           "reseau": "TMONEY", "numero": "90001111"})
    assert response.status_code == 303
    with TestingSessionLocal() as db:
        return db.get(MarketplacePayment, payment_id)


def test_relance_l_ancienne_tentative_reste_reconnue(client):
    payment_id, _, first, _ = _pay_direct(client, Gateway())
    payment = _relaunch(client, payment_id, Gateway(tx=111222))
    second = payment.provider_reference
    assert second != first
    meta = payment.metadata_json
    # La nouvelle tentative ne garde rien de l'ancienne…
    assert meta["paygate_tx_reference"] == "111222" and meta["paygate_network"] == "TMONEY"
    # … qui reste connue, avec sa transaction et son montant.
    assert meta["paygate_attempts"] == [{"identifier": first, "flow": "direct", "tx_reference": "778899",
                                         "requested_amount": 5000}]
    # L'ancienne expire : le paiement n'échoue pas (la nouvelle court encore).
    with patch(HTTPX_POST, side_effect=Gateway(status=4)):
        assert _ipn(client, first).json() == {"status": "ignored", "reason": "stale attempt"}
    assert _status(payment_id) == "PENDING"
    # L'ancienne finit par être payée : accordée (argent bien débité).
    with patch(HTTPX_POST, side_effect=Gateway(status=0)) as gateway:
        assert _ipn(client, first).json()["status"] == "confirmed"
    assert gateway.call_args.kwargs["json"]["identifier"] == first
    assert _status(payment_id) == "CONFIRMED"


def test_relance_la_nouvelle_tentative_confirme(client):
    payment_id, _, _, _ = _pay_direct(client, Gateway())
    second = _relaunch(client, payment_id, Gateway(tx=111222)).provider_reference
    # Une transaction relue qui n'est pas celle de NOTRE appel : refusée.
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert _ipn(client, second).json() == {"status": "ignored", "reason": "transaction mismatch"}
    with patch(HTTPX_POST, side_effect=Gateway(status=0, tx=111222)):
        assert _ipn(client, second).json()["status"] == "confirmed"


def test_ipn_identifiant_inconnu(client, caplog):
    gateway = Gateway(status=0)
    with patch(HTTPX_POST, side_effect=gateway), caplog.at_level("WARNING"):
        response = _ipn(client, "pk-999-0123456789ab")
    assert response.status_code == 200
    assert response.json() == {"status": "ignored", "reason": "unknown payment"}
    assert gateway.calls == []
    assert any("identifiant inconnu" in r.getMessage() for r in caplog.records)


def test_ipn_illisible(client):
    assert client.post("/api/v1/webhooks/paygate", json={"amount": 5000}).status_code == 400


def test_ipn_relecture_impossible_503(client):
    payment_id, _, identifier, _ = _pay_direct(client, Gateway())
    with patch(HTTPX_POST, side_effect=paygate_client.httpx.ConnectError("hors ligne")):
        response = _ipn(client, identifier)
    assert response.status_code == 503
    assert _status(payment_id) == "PENDING"
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert _ipn(client, identifier).json()["status"] == "confirmed"


def test_ipn_n_accorde_pas_un_paiement_paydunya(client, with_paydunya):
    """Un identifiant qui désigne un paiement d'un autre fournisseur : ignoré."""
    with TestingSessionLocal() as db:
        user_id = _buyer(IVORY)
        db.add(MarketplacePayment(user_id=user_id, kind="VERIFICATION", amount=5000, currency="XOF",
                                  provider="paydunya", provider_reference="pk-1-0123456789ab", status="PENDING",
                                  metadata_json={"charged_amount": 5000}))
        db.commit()
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert _ipn(client, "pk-1-0123456789ab").json()["reason"] == "unknown payment"


# ── La page relit à la demande (au plus toutes les 5 s) ─────────────────


def _age_check(payment_id, seconds=10):
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        payment.metadata_json = {**payment.metadata_json, "paygate_checked_at":
                                 (datetime.utcnow() - timedelta(seconds=seconds)).isoformat()}
        db.commit()


def test_page_d_attente_relit_a_la_demande(client):
    payment_id, _, _, response = _pay_direct(client, Gateway())
    path = response.headers["location"].replace("https://pokou.app", "")
    pending = Gateway(status=2)
    with patch(HTTPX_POST, side_effect=pending):
        page = client.get(path)
        assert "Valide le paiement sur ton téléphone" in page.text
        assert "code Flooz / T-Money" in page.text and "+228 96 12 34 56" in page.text
        assert '<meta http-equiv="refresh" content="5">' in page.text
        assert "pay__state--wait" in page.text
        # Un rechargement dans les 5 s ne relit pas chez PayGate.
        client.get(path)
    assert len(pending.urls(paygate_settings.STATUS_V2_URL)) == 1
    _age_check(payment_id)
    with patch(HTTPX_POST, side_effect=Gateway(status=0)):
        done = client.get(path)
    assert "Paiement confirmé" in done.text and "revenir dans l'application" in done.text
    assert _status(payment_id) == "CONFIRMED"


def test_page_d_attente_paiement_expire(client):
    payment_id, _, _, response = _pay_direct(client, Gateway())
    path = response.headers["location"].replace("https://pokou.app", "")
    with patch(HTTPX_POST, side_effect=Gateway(status=4)):
        page = client.get(path)
    assert "Paiement non abouti" in page.text and _status(payment_id) == "FAILED"


def test_relecture_periodique(client):
    first, _, _, _ = _pay_direct(client, Gateway())
    second, _, _, _ = _pay_direct(client, Gateway(), numero="90001111", network="TMONEY")
    _age_check(first)
    _age_check(second)
    with TestingSessionLocal() as db, patch(HTTPX_POST, side_effect=Gateway(status=0)):
        assert checkout.reconcile_paygate(db) == {"checked": 2, "confirmed": 2, "failed": 0}
    assert _status(first) == _status(second) == "CONFIRMED"


# ── Console : page Paiements, section PayGate ───────────────────────────


def _staff(role=UserRole.ADMIN, phone="+22890700001"):
    with TestingSessionLocal() as db:
        user = User(phone=phone, full_name="Équipe", is_active=True, role=role,
                    console_password_hash=hash_password("motdepasse-solide"))
        db.add(user)
        db.commit()
        uid = user.id
    return console_bearer(TestingSessionLocal, uid)


def _last_audit():
    with TestingSessionLocal() as db:
        return db.query(AuditLog).order_by(AuditLog.id.desc()).first()


def test_console_droits(client):
    support = _staff(UserRole.SUPPORT, "+22890700002")
    assert client.get("/api/v1/admin/payments/paygate", headers=support).status_code == 403
    assert client.put("/api/v1/admin/payments/paygate", json={"method": "direct", "provider_choice": "auto"},
                      headers=support).status_code == 403
    assert client.post("/api/v1/admin/payments/paygate/test", headers=support).status_code == 403
    assert client.get("/api/v1/admin/payments/paygate").status_code in (401, 403)


def test_console_cle_masquee_champ_vide_conserve_audit_sans_valeur(client):
    admin = _staff()
    view = client.get("/api/v1/admin/payments/paygate", headers=admin)
    assert view.status_code == 200
    data = view.json()
    assert data["auth_token"] == {"label": "Clé API", "configured": True, "last4": "••••cdef", "source": "env"}
    assert data["callback_url"] == "https://api.pokou.app/api/v1/webhooks/paygate"
    assert data["server_ip"] == "169.58.195.18"
    assert data["provider_choice"] == "auto" and data["method"] == "direct"
    assert KEY not in view.text

    body = {"auth_token": CONSOLE_KEY, "payment_link_id": LINK, "method": "redirect", "provider_choice": "auto"}
    saved = client.put("/api/v1/admin/payments/paygate", json=body, headers=admin)
    assert saved.status_code == 200, saved.text
    out = saved.json()
    assert out["auth_token"]["last4"] == "••••9876" and out["auth_token"]["source"] == "console"
    assert out["payment_link_id"] == LINK and out["method"] == "redirect" and out["redirect_available"] is True
    assert CONSOLE_KEY not in saved.text
    audit = _last_audit()
    assert audit.action == "paygate_settings_update"
    assert audit.changes["replaced"] == ["auth_token"]
    assert audit.changes["method"] == {"from": "direct", "to": "redirect"}
    assert CONSOLE_KEY not in json.dumps(audit.changes) and KEY not in json.dumps(audit.changes)
    with TestingSessionLocal() as db:
        assert db.query(SystemSetting).filter_by(key="paygate_auth_token").one().value == CONSOLE_KEY

    # Champ vide : la clé est conservée. Le choix forcé est noté.
    again = client.put("/api/v1/admin/payments/paygate",
                       json={"auth_token": "", "method": "redirect", "provider_choice": "paygate"}, headers=admin)
    assert again.status_code == 200
    assert again.json()["auth_token"]["last4"] == "••••9876" and again.json()["provider_choice"] == "paygate"
    assert "replaced" not in _last_audit().changes
    assert _last_audit().changes["provider_choice"] == {"from": "auto", "to": "paygate"}
    # Pris en compte au paiement suivant, sans redéploiement.
    with TestingSessionLocal() as db:
        assert _choose(IVORY, db) == "paygate"
    # Revenir à l'environnement.
    cleared = client.put("/api/v1/admin/payments/paygate",
                         json={"method": "direct", "provider_choice": "auto", "clear": ["auth_token"]}, headers=admin)
    assert cleared.json()["auth_token"]["source"] == "env"
    assert _last_audit().changes["cleared"] == ["auth_token"]


def test_console_validation(client, settings, monkeypatch):
    admin = _staff()
    put = lambda body: client.put("/api/v1/admin/payments/paygate", json=body, headers=admin)  # noqa: E731
    assert put({"method": "direct", "provider_choice": "semoa"}).status_code == 422
    assert put({"method": "direct", "provider_choice": "auto", "auth_token": "trop court"}).status_code == 422
    assert put({"method": "direct", "provider_choice": "auto", "inconnu": 1}).status_code == 422
    # Redirection sans identifiant de lien : refusée.
    assert put({"method": "redirect", "provider_choice": "auto"}).status_code == 422
    # PayGate imposé sans clé : refusé (le mobile money serait indisponible).
    monkeypatch.setattr(settings, "paygate_auth_token", "")
    assert put({"method": "direct", "provider_choice": "paygate"}).status_code == 422


def test_console_tester_la_connexion_reussie(client):
    admin = _staff()
    gateway = Gateway()
    with patch(HTTPX_POST, side_effect=gateway):
        result = client.post("/api/v1/admin/payments/paygate/test", headers=admin)
    assert result.status_code == 200
    data = result.json()
    assert data["ok"] is True and data["flooz"] == 15000 and data["tmoney"] == 4200.5
    # Le solde, et rien d'autre : aucun paiement créé.
    assert gateway.calls == [(paygate_settings.BALANCE_URL, {"auth_token": KEY})]
    assert KEY not in result.text
    assert _last_audit().action == "paygate_connection_test"
    assert _last_audit().changes == {"ok": True, "reason": None}
    with TestingSessionLocal() as db:
        assert db.query(MarketplacePayment).count() == 0


def test_console_tester_la_connexion_ip_refusee(client):
    admin = _staff()
    gateway = Gateway(balance=({"error_message": "Adresse IP non autorisée"}, 403))
    with patch(HTTPX_POST, side_effect=gateway):
        data = client.post("/api/v1/admin/payments/paygate/test", headers=admin).json()
    assert data["ok"] is False and data["reason"] == "ip_not_allowed"
    assert "169.58.195.18" in data["message"] and data["ip"] == "169.58.195.18"
    assert _last_audit().changes == {"ok": False, "reason": "ip_not_allowed"}


def test_console_tester_la_connexion_sans_cle(client, settings, monkeypatch):
    monkeypatch.setattr(settings, "paygate_auth_token", "")
    admin = _staff()
    with patch("httpx.post") as post:
        data = client.post("/api/v1/admin/payments/paygate/test", headers=admin).json()
    post.assert_not_called()
    assert data["ok"] is False and data["reason"] == "no_key" and data["message"] == "Clé API PayGate absente"


def test_console_paiements_recents_libelle_paygate(client):
    admin = _staff()
    _pay_direct(client, Gateway())
    listing = client.get("/api/v1/admin/payments/recent", headers=admin).json()
    assert listing["labels"]["paygate"] == "PayGate Global"
    assert any(i["provider_label"] == "PayGate Global" for i in listing["items"])
