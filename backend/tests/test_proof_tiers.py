"""Mode preuve à deux selon les formules, et messages éphémères à deux.

Rang : sans certification < mensuel (essai compris) < annuel ; le Pro
impose le mode preuve. Éphémères : un certifié garde les messages échus.
"""
import re
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import CertifiedSubscription, DirectMessage, MarketplacePayment, SystemSetting
from app.services.auth import otp_service
from app.services.marketplace.marketplace_monetization_service import confirm_payment

TEST_DATABASE_URL = "sqlite:///./test_pokou_proof_tiers.db"

engine = create_engine(TEST_DATABASE_URL, connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    try:
        db = TestingSessionLocal()
        yield db
    finally:
        db.close()


@pytest.fixture(scope="function")
def client():
    Base.metadata.create_all(bind=engine)
    with TestingSessionLocal() as db:
        db.add(SystemSetting(key="country.TG", value='{"modules": ["discussions", "certified"]}'))
        db.commit()
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = override_get_db
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)


@pytest.fixture(autouse=True)
def stub_mobile_money():
    from app.services.marketplace import marketplace_monetization_service as service

    with patch.object(service, "semoa_client") as gateway:
        gateway.create_order.side_effect = lambda db, **kw: {
            "order_reference": kw["merchant_reference"], "payment_url": "https://exemple.test/payer",
        }
        gateway.build_callback_url.return_value = "https://exemple.test/webhook"
        yield gateway


_PHONE = iter(range(100, 999))


def _signup(client, name):
    phone = f"+22890500{next(_PHONE)}"
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as mock_send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", mock_send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    headers = {"Authorization": f"Bearer {body['access_token']}"}
    client.patch("/api/v1/auth/me", json={"full_name": name}, headers=headers)
    return headers, body["user"]["id"], phone


def _pair(client):
    a, a_id, a_phone = _signup(client, "Afi")
    b, b_id, b_phone = _signup(client, "Kodjo")
    client.post("/api/v1/contacts", json={"phone": b_phone, "display_name": "Kodjo"}, headers=a)
    client.post("/api/v1/contacts", json={"phone": a_phone, "display_name": "Afi"}, headers=b)
    return a, a_id, b, b_id


def _subscribe(user_id, plan=None, trial=False):
    """Pose directement une formule en cours (le paiement a ses propres tests)."""
    now = datetime.utcnow()
    with TestingSessionLocal() as db:
        db.add(CertifiedSubscription(
            user_id=user_id,
            plan=plan or "PARTICULIER_MONTHLY",
            status="TRIAL" if trial else "ACTIVE",
            trial_ends_at=now + timedelta(days=30) if trial else None,
            current_period_end=None if trial else now + timedelta(days=20),
            first_paid_at=None if trial else now - timedelta(days=10),
        ))
        db.commit()


def _proof(client, headers, other_id, enabled=None):
    url = f"/api/v1/messages/{other_id}/proof-mode"
    if enabled is None:
        return client.get(url, headers=headers)
    return client.put(url, json={"enabled": enabled}, headers=headers)


# ── A. Mode preuve ──────────────────────────────────────────────────────


def test_seul_un_certifie_peut_activer(client):
    a, a_id, b, b_id = _pair(client)
    state = _proof(client, a, b_id).json()
    assert state["my_tier"] == "NONE" and state["blocked_reason"] == "NOT_CERTIFIED"
    assert not state["can_enable"]
    assert _proof(client, a, b_id, True).status_code == 403


def test_meme_offre_memes_droits(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(a_id, trial=True)  # l'essai compte comme un mensuel
    _subscribe(b_id, "PARTICULIER_MONTHLY")
    assert _proof(client, a, b_id, True).json()["enabled"] is True
    # B n'a pas activé, mais a la même offre : il peut couper.
    seen = _proof(client, b, a_id).json()
    assert seen["can_disable"] and not seen["enabled_by_me"]
    off = _proof(client, b, a_id, False)
    assert off.status_code == 200 and off.json()["enabled"] is False


def test_offre_superieure_a_la_main(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(a_id, "PARTICULIER_MONTHLY")
    _subscribe(b_id, "PARTICULIER_YEARLY")
    # Le mensuel ne peut pas activer face à l'annuel : invité à monter.
    state = _proof(client, a, b_id).json()
    assert state["blocked_reason"] == "LOWER_TIER" and not state["can_enable"]
    upgrade = state["upgrade"]
    assert upgrade["code"] == "PARTICULIER_YEARLY"
    # La différence : 5000 - 500 HT, TVA du pays en sus.
    assert upgrade["price_ht"] == 4500
    refused = _proof(client, a, b_id, True)
    assert refused.status_code == 403
    assert refused.json()["detail"]["code"] == "proof_upgrade_required"

    # L'annuel active ; le mensuel ne peut pas couper.
    assert _proof(client, b, a_id, True).json()["enabled"] is True
    assert _proof(client, a, b_id, False).status_code == 403
    assert _proof(client, b, a_id, False).json()["enabled"] is False


def test_non_certifie_face_a_un_certifie_invite_a_son_offre(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(b_id, "PARTICULIER_YEARLY")
    state = _proof(client, a, b_id).json()
    assert state["blocked_reason"] == "NOT_CERTIFIED"
    # Rien payé : le prix entier de l'offre de l'autre.
    assert state["upgrade"]["code"] == "PARTICULIER_YEARLY" and state["upgrade"]["price_ht"] == 5000


def test_passer_a_l_annuel_ne_coute_que_la_difference(client):
    a, a_id, _, _ = _pair(client)
    _subscribe(a_id, "PARTICULIER_MONTHLY")
    with TestingSessionLocal() as db:
        end = db.query(CertifiedSubscription).filter_by(user_id=a_id).one().current_period_end
    payment = client.post("/api/v1/certified/subscribe", json={"plan": "PARTICULIER_YEARLY"}, headers=a).json()
    with TestingSessionLocal() as db:
        row = db.query(MarketplacePayment).get(payment["payment_id"])
        assert row.metadata_json["price_ht"] == 4500 and row.metadata_json["upgrade_from"] == "PARTICULIER_MONTHLY"
        reference = row.provider_reference
    confirm_payment(TestingSessionLocal(), reference)
    with TestingSessionLocal() as db:
        sub = db.query(CertifiedSubscription).filter_by(user_id=a_id).one()
        assert sub.plan == "PARTICULIER_YEARLY"
        # L'annuel remplace le mois en cours depuis son début.
        expected = end - timedelta(days=30) + timedelta(days=365)
        assert abs((sub.current_period_end - expected).total_seconds()) < 5
    assert client.get("/api/v1/certified/me", headers=a).json()["tier"] == "YEARLY"


def test_pro_impose_le_mode_preuve(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(a_id, "PRO_MONTHLY")
    _subscribe(b_id, "PARTICULIER_YEARLY")
    # Le premier message déjà part en mode preuve, annoncé dans le fil.
    sent = client.post("/api/v1/messages", json={"recipient_id": a_id, "content": "Bonjour"}, headers=b).json()
    assert sent["proof_mode"] is True
    with TestingSessionLocal() as db:
        notice = db.query(DirectMessage).filter(DirectMessage.payload.isnot(None)).all()
        assert [m.payload for m in notice] == [{"kind": "proof_mode", "enabled": True, "auto": "pro"}]
    state = _proof(client, b, a_id).json()
    assert state["enabled"] and state["forced"] and not state["can_disable"]
    for headers, other in ((a, b_id), (b, a_id)):
        refused = _proof(client, headers, other, False)
        assert refused.status_code == 403 and refused.json()["detail"]["code"] == "proof_pro_forced"


def test_pro_face_a_un_non_certifie_a_la_lecture(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(a_id, "PRO_MONTHLY")
    state = _proof(client, b, a_id).json()
    assert state["enabled"] and state["forced"]


# ── B. Éphémères à deux ─────────────────────────────────────────────────


def _expired_message(sender_id, recipient_id):
    with TestingSessionLocal() as db:
        message = DirectMessage(
            sender_id=sender_id, recipient_id=recipient_id, content="éphémère",
            expires_at=datetime.utcnow() - timedelta(minutes=1),
        )
        db.add(message)
        db.commit()
        return message.id


def test_ephemere_tout_le_monde_peut_le_regler(client):
    a, a_id, b, b_id = _pair(client)
    on = client.put(f"/api/v1/messages/{b_id}/disappearing", json={"seconds": 86400}, headers=a)
    assert on.status_code == 200 and on.json()["disappearing_seconds"] == 86400
    sent = client.post("/api/v1/messages", json={"recipient_id": b_id, "content": "x"}, headers=a).json()
    assert sent["expires_at"] is not None
    off = client.put(f"/api/v1/messages/{b_id}/disappearing", json={"seconds": None}, headers=a).json()
    assert off["disappearing_seconds"] is None


def test_ephemere_avertit_le_non_certifie_face_a_un_certifie(client):
    a, a_id, b, b_id = _pair(client)
    assert client.get(f"/api/v1/messages/{b_id}/disappearing", headers=a).json()["contact_keeps_expired"] is False
    _subscribe(b_id, "PARTICULIER_MONTHLY")
    state = client.get(f"/api/v1/messages/{b_id}/disappearing", headers=a).json()
    assert state["contact_keeps_expired"] is True and state["contact_certified"] is True
    # Le certifié, lui, n'a rien à apprendre.
    assert client.get(f"/api/v1/messages/{a_id}/disappearing", headers=b).json()["contact_keeps_expired"] is False


def test_un_certifie_garde_les_ephemeres_echus(client):
    a, a_id, b, b_id = _pair(client)
    _subscribe(b_id, "PARTICULIER_MONTHLY")
    message_id = _expired_message(a_id, b_id)
    seen_by_a = client.get(f"/api/v1/messages/{b_id}", headers=a).json()["items"]
    seen_by_b = client.get(f"/api/v1/messages/{a_id}", headers=b).json()["items"]
    assert client.get(f"/api/v1/messages/{b_id}", headers=a).json()["keeps_expired"] is False
    assert client.get(f"/api/v1/messages/{a_id}", headers=b).json()["keeps_expired"] is True
    assert message_id not in [m["id"] for m in seen_by_a]
    assert message_id in [m["id"] for m in seen_by_b]
    assert client.get(f"/api/v1/messages/by-id/{message_id}", headers=a).status_code == 404
    assert client.get(f"/api/v1/messages/by-id/{message_id}", headers=b).status_code == 200
    # Pas de purge : la ligne reste en base pour le certifié.
    with TestingSessionLocal() as db:
        assert db.query(DirectMessage).filter(DirectMessage.id == message_id).first() is not None
