"""La page de paiement du site (pokou.app/paiement) : jeton, choix du moyen,
retours, connexion par code SMS, compte. Fournisseurs simulés."""
import re
from datetime import datetime, timedelta
from types import SimpleNamespace
from unittest.mock import MagicMock, patch

import pytest
import stripe
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.config import get_settings
from app.core.database import Base, get_db
from app.main import app
from app.models import MarketplacePayment, PaymentCheckoutToken, PaymentSubscription, User
from app.services.auth import otp_service
from app.services.marketplace.marketplace_monetization_service import create_payment
from app.services.payments import checkout

engine = create_engine("sqlite:///./test_pokou_payment_site.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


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
    yield TestClient(app, follow_redirects=False)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)


@pytest.fixture(autouse=True)
def configured(monkeypatch):
    settings = get_settings()
    monkeypatch.setattr(settings, "stripe_secret_key", "sk_test_simule")
    monkeypatch.setattr(settings, "paydunya_master_key", "")
    monkeypatch.setattr(settings, "paydunya_private_key", "")
    monkeypatch.setattr(settings, "paydunya_token", "")
    monkeypatch.setattr(settings, "payment_checkout_mode", "web")
    return settings


def _user(db, phone="+22890002222", name="Afi Mensah"):
    user = User(phone=phone, full_name=name, is_active=True)
    db.add(user)
    db.commit()
    return user


def _purchase(phone="+22890002222", kind="VERIFICATION", amount=5000, metadata=None):
    db = TestingSessionLocal()
    user = db.query(User).filter_by(phone=phone).first() or _user(db, phone)
    payment = create_payment(db, user, kind=kind, amount=amount, description="Vérification vendeur",
                             metadata=metadata or {})
    token = payment.payment_url.rsplit("/", 1)[1]
    result = (payment.id, user.id, token)
    db.close()
    return result


def test_page_affiche_l_achat_et_les_moyens(client):
    payment_id, _, token = _purchase()
    page = client.get(f"/paiement/{token}")
    assert page.status_code == 200
    text = page.text
    assert "Vérification vendeur" in text
    assert "5 000 F CFA" in text
    # Togo : aucune TVA (décision du 28 déc.) → ni « TTC », mais la mention.
    assert "TTC" not in text and "TVA non applicable" in text
    assert 'value="card"' in text and 'value="mobile_money"' in text
    # PayDunya non configuré : le mobile money est indisponible — ni Semoa
    # ni CashPay en repli.
    assert "CashPay" not in text and "Semoa" not in text
    assert 'value="mobile_money" disabled' in text
    assert page.headers["Referrer-Policy"] == "no-referrer"
    assert "script-src 'none'" in page.headers["Content-Security-Policy"]
    assert "noindex" in text


def test_sans_tva_pas_de_ttc(client):
    db = TestingSessionLocal()
    _user(db, phone="+22177000000")  # Sénégal : pas de TVA configurée.
    db.close()
    _, _, token = _purchase(phone="+22177000000")
    text = client.get(f"/paiement/{token}").text
    assert "TTC" not in text


def test_carte_redirige_vers_stripe_et_consomme_le_jeton(client):
    payment_id, _, token = _purchase()
    with patch.object(stripe.checkout.Session, "create",
                      return_value=SimpleNamespace(id="cs_site", url="https://checkout.stripe.com/c/pay/site")) as create:
        response = client.post(f"/paiement/{token}", data={"methode": "card"})
    assert response.status_code == 303
    assert response.headers["location"] == "https://checkout.stripe.com/c/pay/site"
    success_url = create.call_args.kwargs["success_url"]
    assert re.match(rf"https://pokou\.app/paiement/retour/{payment_id}/[0-9a-f]{{32}}\?issue=succes", success_url)
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        assert payment.provider == "stripe" and payment.provider_reference == "cs_site"
    # Usage unique : le lien a servi.
    assert client.get(f"/paiement/{token}").status_code == 410
    assert client.post(f"/paiement/{token}", data={"methode": "card"}).status_code == 410


def test_echec_du_fournisseur_garde_le_jeton(client):
    _, _, token = _purchase()
    with patch.object(stripe.checkout.Session, "create", side_effect=stripe.APIConnectionError("hors ligne")):
        response = client.post(f"/paiement/{token}", data={"methode": "card"})
    assert response.status_code == 200
    assert "ne répond pas" in response.text
    assert client.get(f"/paiement/{token}").status_code == 200


def test_mobile_money_sans_paydunya_erreur_claire_sans_repli(client, caplog):
    """Sans PayDunya, aucun paiement ne part (ni chez Semoa, ni ailleurs) :
    la page dit clairement que le mobile money est indisponible, et le
    journal le note."""
    payment_id, _, token = _purchase()
    with patch("httpx.post") as post, caplog.at_level("ERROR"):
        response = client.post(f"/paiement/{token}", data={"methode": "mobile_money"})
    post.assert_not_called()
    assert response.status_code == 200
    assert "Paiement mobile money momentanément indisponible" in response.text
    assert any("PayDunya n'est pas configuré" in r.getMessage() for r in caplog.records)
    with TestingSessionLocal() as db:
        payment = db.get(MarketplacePayment, payment_id)
        assert payment.status == "PENDING" and payment.provider == "web"
    # Le lien reste valable : il resservira dès que PayDunya sera configuré.
    assert client.get(f"/paiement/{token}").status_code == 200


def test_retour_paydunya_avec_token_ajoute(client):
    """PayDunya ajoute « ?token=… » à l'adresse de retour, qui porte déjà
    « ?issue=annule » : l'annulation reste reconnue."""
    from app.services.payments import checkout

    payment_id, _, _ = _purchase()
    _, cancel_url = checkout.return_urls(payment_id)
    path = cancel_url.replace("https://pokou.app", "") + "?token=test_tok"
    page = client.get(path)
    assert page.status_code == 200 and "Paiement annulé" in page.text


def test_carte_absente_bouton_desactive(client, configured, monkeypatch):
    monkeypatch.setattr(configured, "stripe_secret_key", "")
    _, _, token = _purchase()
    text = client.get(f"/paiement/{token}").text
    assert re.search(r'value="card" disabled', text)
    assert "Bientôt disponible" in text
    assert "pas disponible" in client.post(f"/paiement/{token}", data={"methode": "card"}).text


def test_jeton_expire_ou_inconnu(client):
    _, _, token = _purchase()
    with TestingSessionLocal() as db:
        row = db.query(PaymentCheckoutToken).one()
        row.expires_at = datetime.utcnow() - timedelta(minutes=1)
        db.commit()
    assert client.get(f"/paiement/{token}").status_code == 410
    assert client.get("/paiement/nimportequoi").status_code == 410


def test_retour_signe_relit_l_etat(client):
    payment_id, _, token = _purchase()
    with patch.object(stripe.checkout.Session, "create",
                      return_value=SimpleNamespace(id="cs_ret", url="https://checkout.stripe.com/x")):
        client.post(f"/paiement/{token}", data={"methode": "card"})
    signature = checkout.return_signature(payment_id)
    assert client.get(f"/paiement/retour/{payment_id}/{'0' * 32}?issue=succes").status_code == 404
    session = MagicMock()
    session.to_dict.return_value = {"id": "cs_ret", "payment_status": "paid", "mode": "payment",
                                    "metadata": {"payment_id": str(payment_id)}}
    with patch.object(stripe.checkout.Session, "retrieve", return_value=session):
        page = client.get(f"/paiement/retour/{payment_id}/{signature}?issue=succes")
    assert "Paiement confirmé" in page.text
    with TestingSessionLocal() as db:
        assert db.get(MarketplacePayment, payment_id).status == "CONFIRMED"


def test_retour_annule(client):
    payment_id, _, _ = _purchase()
    signature = checkout.return_signature(payment_id)
    page = client.get(f"/paiement/retour/{payment_id}/{signature}?issue=annule")
    assert "Paiement annulé" in page.text


def _login(client, phone):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as send:
        page = client.post("/paiement/connexion", data={"phone": phone})
    assert "Ton code" in page.text
    code = re.search(r"\b(\d{6})\b", send.call_args.args[2]).group(1)
    return client.post("/paiement/connexion/code", data={"phone": phone, "code": code})


def test_connexion_par_code_et_compte(client):
    payment_id, _, _ = _purchase()
    assert client.get("/paiement/compte").headers["location"] == "/paiement/connexion"
    response = _login(client, "+22890002222")
    assert response.status_code == 303 and response.headers["location"] == "/paiement/compte"
    page = client.get("/paiement/compte")
    assert "Afi Mensah" in page.text and "Vérification vendeur" in page.text
    # Payer un achat en attente : un jeton neuf, la page de paiement.
    response = client.post(f"/paiement/compte/payer/{payment_id}")
    assert response.status_code == 303 and response.headers["location"].startswith("/paiement/")
    assert client.get(response.headers["location"]).status_code == 200


def test_connexion_sans_compte_refusee(client):
    Base.metadata.create_all(bind=engine)
    response = _login(client, "+22890009999")
    assert response.status_code == 200 and "Aucun compte" in response.text
    with TestingSessionLocal() as db:
        # Le site ne crée pas de compte.
        assert db.query(User).filter_by(phone="+22890009999").count() == 0


def test_lien_d_un_autre_compte_refuse_si_connecte(client):
    _purchase(phone="+22890002222")
    _, _, other_token = _purchase(phone="+22890003333")
    _login(client, "+22890002222")
    assert client.get(f"/paiement/{other_token}").status_code == 403


def test_resiliation_d_un_abonnement_par_carte(client):
    _, user_id, _ = _purchase()
    with TestingSessionLocal() as db:
        db.add(PaymentSubscription(provider="stripe", external_id="sub_site", user_id=user_id,
                                   kind="CERTIFIED_SUBSCRIPTION", status="active",
                                   metadata_json={"checkout_label": "Pokou certifié"}))
        db.commit()
        sub_id = db.query(PaymentSubscription).one().id
    _login(client, "+22890002222")
    assert "Résilier" in client.get("/paiement/compte").text
    with patch.object(stripe.Subscription, "modify") as modify:
        assert client.post(f"/paiement/compte/resilier/{sub_id}").status_code == 303
    assert modify.call_args.kwargs["cancel_at_period_end"] is True
    with TestingSessionLocal() as db:
        assert db.get(PaymentSubscription, sub_id).cancel_at_period_end is True


def test_connect_ferme_par_defaut(client):
    assert client.get("/paiement/connect/retour/1").status_code == 404
    assert client.post("/api/v1/webhooks/stripe-connect", content=b"{}").status_code == 404
