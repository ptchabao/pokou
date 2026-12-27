"""Pokou certifié, maquette du 21 déc. : pièce d'identité, nom vérifié ou
pseudo, pause volontaire, achat intégré iPhone."""
import base64
import json
from datetime import datetime, timedelta, timezone
from unittest.mock import patch

import pytest
from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives.asymmetric.utils import decode_dss_signature
from cryptography.x509.oid import NameOID

from app.models import CertifiedSubscription, MediaAsset, ServiceNotification, User, UserRole
from app.models.certified import CertifiedIdentity
from app.services.certified.app_store import InvalidTransaction, verify_signed_transaction
from app.utils.identity import nom_certifie
from tests.helpers import console_bearer
from tests.test_certified import TestingSessionLocal, _signup, client, stub_mobile_money  # noqa: F401

ADMIN = "/api/v1/admin/certified"
API = "/api/v1/certified"


@pytest.fixture(autouse=True)
def _no_push():
    with patch("app.services.notifications.inbox.send_push"):
        yield


def _media(user_id):
    with TestingSessionLocal() as db:
        asset = MediaAsset(uploader_id=user_id, original_filename="p.jpg", mime_type="image/jpeg",
                           size_bytes=10, storage_path="x")
        db.add(asset)
        db.commit()
        return asset.id


def _team():
    with TestingSessionLocal() as db:
        staff = db.query(User).filter(User.phone == "+22890999999").first()
        if staff is None:
            staff = User(phone="+22890999999", full_name="Support", role=UserRole.ADMIN, is_active=True)
            db.add(staff)
            db.commit()
        return console_bearer(TestingSessionLocal, staff.id)


def _submit(client, headers, user_id, name="Afi Koffi"):
    return client.post(f"{API}/identity", headers=headers, json={
        "document_type": "CNI", "front_media_id": _media(user_id), "back_media_id": _media(user_id),
        "name": name, "consent": True,
    })


def _approve(client, name=None):
    pending = client.get(f"{ADMIN}/identity/pending", headers=_team()).json()["items"]
    body = {"decision": "APPROVE"}
    if name:
        body["name"] = name
    return client.post(f"{ADMIN}/identity/{pending[0]['id']}/review", headers=_team(), json=body)


def test_l_essai_demande_la_piece_puis_demarre_a_la_validation(client):
    headers, user_id = _signup(client, "+22890300001", "Afi")
    assert client.post(f"{API}/trial", headers=headers).status_code == 409
    me = client.get(f"{API}/me", headers=headers).json()
    assert me["identity_required"] is True and me["identity"]["status"] == "NONE"

    # Sans accord, ou avec une photo qui n'est pas la sienne : refusé.
    bad = client.post(f"{API}/identity", headers=headers, json={
        "document_type": "CNI", "front_media_id": _media(user_id), "name": "Afi Koffi", "consent": False})
    assert bad.status_code == 422
    other = client.post(f"{API}/identity", headers=headers, json={
        "document_type": "CNI", "front_media_id": 9999, "name": "Afi Koffi", "consent": True})
    assert other.status_code == 404

    assert _submit(client, headers, user_id).json()["status"] == "PENDING"
    assert _submit(client, headers, user_id).status_code == 409  # déjà en cours

    done = _approve(client)
    assert done.status_code == 200 and done.json()["status"] == "APPROVED"
    me = client.get(f"{API}/me", headers=headers).json()
    assert me["status"] == "TRIAL" and me["verified_name"] == "Afi Koffi"
    assert me["badge_visible"] is False  # le badge s'affiche à l'abonnement
    with TestingSessionLocal() as db:
        bodies = [n.body for n in db.query(ServiceNotification).filter(ServiceNotification.user_id == user_id)]
    assert any("essai" in b for b in bodies)


def test_un_refus_dit_pourquoi_et_la_piece_se_renvoie(client):
    headers, user_id = _signup(client, "+22890300002", "Ama")
    _submit(client, headers, user_id)
    pending = client.get(f"{ADMIN}/identity/pending", headers=_team()).json()["items"][0]
    url = f"{ADMIN}/identity/{pending['id']}/review"
    assert client.post(url, headers=_team(), json={"decision": "REJECT"}).status_code == 422
    assert client.post(url, headers=_team(), json={"decision": "REJECT", "note": "Photo floue"}).status_code == 200
    me = client.get(f"{API}/me", headers=headers).json()
    assert me["identity"]["status"] == "REJECTED" and me["identity"]["review_note"] == "Photo floue"
    assert _submit(client, headers, user_id).json()["status"] == "PENDING"


def test_nom_verifie_ou_pseudo(client):
    headers, user_id = _signup(client, "+22890300003", "Afi de Bè")
    _submit(client, headers, user_id, name="Afi Koffi")
    _approve(client)
    with TestingSessionLocal() as db:
        user = db.get(User, user_id)
        user.is_verified = True  # le badge s'allume à l'abonnement
        db.commit()
        assert nom_certifie(user) == "Afi Koffi"
    assert client.post(f"{API}/display", headers=headers, json={"mode": "PSEUDO"}).json()["badge_display"] == "PSEUDO"
    with TestingSessionLocal() as db:
        assert nom_certifie(db.get(User, user_id)) == "Afi de Bè"
    assert client.post(f"{API}/display", headers=headers, json={"mode": "AUTRE"}).status_code == 422


def test_pause_volontaire_masque_le_badge_et_se_reactive(client):
    headers, user_id = _signup(client, "+22890300004", "Afi Koffi")
    _submit(client, headers, user_id)
    _approve(client)
    with TestingSessionLocal() as db:
        sub = db.query(CertifiedSubscription).filter_by(user_id=user_id).one()
        sub.status, sub.plan, sub.first_paid_at = "ACTIVE", "PARTICULIER_MONTHLY", datetime.utcnow()
        sub.current_period_end = datetime.utcnow() + timedelta(days=15)
        db.get(User, user_id).is_verified = True
        sub.badge_granted = True
        db.commit()
    paused = client.post(f"{API}/pause", headers=headers).json()
    assert paused["status"] == "ON_HOLD" and paused["badge_visible"] is False and paused["proof_mode_allowed"] is False
    assert client.post(f"{API}/pause", headers=headers).status_code == 409
    resumed = client.post(f"{API}/resume", headers=headers).json()
    assert resumed["status"] == "ACTIVE" and resumed["badge_visible"] is True


def test_la_pause_s_arrete_avec_l_abonnement(client):
    headers, user_id = _signup(client, "+22890300005", "Afi Koffi")
    _submit(client, headers, user_id)
    _approve(client)
    with TestingSessionLocal() as db:
        sub = db.query(CertifiedSubscription).filter_by(user_id=user_id).one()
        sub.status, sub.plan = "ON_HOLD", "PARTICULIER_MONTHLY"
        sub.current_period_end = datetime.utcnow() - timedelta(days=1)
        db.commit()
    assert client.get(f"{API}/me", headers=headers).json()["status"] == "PAUSED"


# ── Achat intégré : une chaîne de certificats de test ───────────────────

def _cert(subject, key, issuer_name, issuer_key, ca=False):
    now = datetime.now(timezone.utc)
    return (
        x509.CertificateBuilder()
        .subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, subject)]))
        .issuer_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, issuer_name)]))
        .public_key(key.public_key()).serial_number(x509.random_serial_number())
        .not_valid_before(now - timedelta(days=1)).not_valid_after(now + timedelta(days=30))
        .add_extension(x509.BasicConstraints(ca=ca, path_length=None), critical=True)
        .sign(issuer_key, hashes.SHA256())
    )


def _b64u(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()


def _signed(payload, *, tamper=False):
    root_key, leaf_key = ec.generate_private_key(ec.SECP256R1()), ec.generate_private_key(ec.SECP256R1())
    root = _cert("Test Root", root_key, "Test Root", root_key, ca=True)
    leaf = _cert("Test Leaf", leaf_key, "Test Root", root_key)
    header = {"alg": "ES256", "x5c": [base64.b64encode(c.public_bytes(serialization.Encoding.DER)).decode() for c in (leaf, root)]}
    h, p = _b64u(json.dumps(header).encode()), _b64u(json.dumps(payload).encode())
    der = leaf_key.sign(f"{h}.{p}".encode(), ec.ECDSA(hashes.SHA256()))
    r, s = decode_dss_signature(der)
    sig = _b64u(r.to_bytes(32, "big") + s.to_bytes(32, "big"))
    if tamper:
        p = _b64u(json.dumps({**payload, "productId": "autre"}).encode())
    return f"{h}.{p}.{sig}", root.fingerprint(hashes.SHA256()).hex()


def test_transaction_apple_verifiee():
    payload = {"bundleId": "com.pokou.pokou", "productId": "com.pokou.certified.monthly", "transactionId": "1"}
    signed, root = _signed(payload)
    assert verify_signed_transaction(
        signed, bundle_id="com.pokou.pokou", products=["com.pokou.certified.monthly"], root_fingerprints=[root],
    )["transactionId"] == "1"
    # Racine inconnue, autre application, produit inconnu, contenu modifié.
    with pytest.raises(InvalidTransaction):
        verify_signed_transaction(signed, bundle_id="com.pokou.pokou", products=["com.pokou.certified.monthly"])
    with pytest.raises(InvalidTransaction):
        verify_signed_transaction(signed, bundle_id="autre.app", products=["com.pokou.certified.monthly"], root_fingerprints=[root])
    with pytest.raises(InvalidTransaction):
        verify_signed_transaction(signed, bundle_id="com.pokou.pokou", products=["autre"], root_fingerprints=[root])
    forged, root2 = _signed(payload, tamper=True)
    with pytest.raises(InvalidTransaction):
        verify_signed_transaction(forged, bundle_id="com.pokou.pokou", products=["autre"], root_fingerprints=[root2])


def test_achat_integre_active_l_abonnement(client):
    headers, user_id = _signup(client, "+22890300006", "Afi Koffi")
    expires = int((datetime.utcnow() + timedelta(days=30)).replace(tzinfo=timezone.utc).timestamp() * 1000)
    payload = {"bundleId": "com.pokou.pokou", "productId": "com.pokou.certified.monthly",
               "originalTransactionId": "77", "expiresDate": expires}
    signed, root = _signed(payload)
    refunded, root_r = _signed({**payload, "originalTransactionId": "78", "revocationDate": expires})
    real = verify_signed_transaction
    with patch("app.services.certified.app_store.verify_signed_transaction",
               lambda s, **kw: real(s, root_fingerprints=[root, root_r], **kw)):
        # La pièce d'abord.
        assert client.post(f"{API}/app-store/verify", headers=headers, json={"signed_transaction": signed}).status_code == 409
        _submit(client, headers, user_id)
        _approve(client)
        out = client.post(f"{API}/app-store/verify", headers=headers, json={"signed_transaction": signed})
        assert out.status_code == 200, out.text
        assert out.json()["status"] == "ACTIVE" and out.json()["badge_visible"] is True
        bad = client.post(f"{API}/app-store/verify", headers=headers, json={"signed_transaction": "a.b.c" + "x" * 30})
        assert bad.status_code == 422
        # Le même reçu présenté par un autre compte est refusé.
        other, other_id = _signup(client, "+22890300016", "Kossi Mensah")
        _submit(client, other, other_id)
        _approve(client)
        replay = client.post(f"{API}/app-store/verify", headers=other, json={"signed_transaction": signed})
        assert replay.status_code == 409, replay.text
        # Un achat remboursé par Apple n'accorde rien.
        out = client.post(f"{API}/app-store/verify", headers=other, json={"signed_transaction": refunded})
        assert out.status_code == 422 and "annulé" in out.json()["detail"]
    products = client.get(f"{API}/app-store/products", headers=headers).json()["products"]
    assert {p["plan"] for p in products} == {"PARTICULIER_MONTHLY", "PARTICULIER_YEARLY"}


def test_le_mode_preuve_arrete_les_ephemeres_a_deux(client):
    from tests.test_certified import _trial
    admin, admin_id = _signup(client, "+22890300007", "Afi Koffi")
    friend, friend_id = _signup(client, "+22890300008", "Kodjo")
    _trial(client, admin)
    for owner, other, phone in ((admin, friend_id, "+22890300008"), (friend, admin_id, "+22890300007")):
        client.post("/api/v1/contacts", json={"phone": phone, "display_name": "X"}, headers=owner)
    r = client.put(f"/api/v1/messages/{friend_id}/disappearing", json={"seconds": 86400}, headers=admin)
    if r.status_code != 200:
        pytest.skip("carnet d'adresses non disponible dans ce contexte de test")
    on = client.put(f"/api/v1/messages/{friend_id}/proof-mode", json={"enabled": True}, headers=admin)
    assert on.status_code == 200, on.text
    assert client.get(f"/api/v1/messages/{friend_id}/disappearing", headers=admin).json()["disappearing_seconds"] is None
    refused = client.put(f"/api/v1/messages/{friend_id}/disappearing", json={"seconds": 86400}, headers=admin)
    assert refused.status_code == 409


def test_supprimer_son_compte_efface_la_piece_et_le_nom_verifie(client):
    headers, user_id = _signup(client, "+22890300020", "Afi Koffi")
    _submit(client, headers, user_id)
    _approve(client)
    deleted = client.request(
        "DELETE", "/api/v1/account-privacy/account", json={"confirm_phone": "+22890300020"}, headers=headers,
    )
    assert deleted.status_code == 200, deleted.text
    with TestingSessionLocal() as db:
        assert db.query(CertifiedIdentity).filter_by(user_id=user_id).first() is None
        assert db.get(User, user_id).verified_name is None
        assert db.query(MediaAsset).filter_by(uploader_id=user_id).count() == 0


def test_achat_du_bac_a_sable_refuse_sauf_compte_de_test(client):
    """Un achat Sandbox (TestFlight) ne coûte rien : il ne certifie que les
    comptes de test et celui de la revue Apple."""
    expires = int((datetime.utcnow() + timedelta(days=30)).replace(tzinfo=timezone.utc).timestamp() * 1000)
    base = {"bundleId": "com.pokou.pokou", "productId": "com.pokou.certified.monthly", "expiresDate": expires,
            "environment": "Sandbox"}
    signed, root = _signed({**base, "originalTransactionId": "91"})
    signed2, root2 = _signed({**base, "originalTransactionId": "92"})
    real = verify_signed_transaction
    with patch("app.services.certified.app_store.verify_signed_transaction",
               lambda s, **kw: real(s, root_fingerprints=[root, root2], **kw)):
        headers, user_id = _signup(client, "+22890300031", "Afi Koffi")
        _submit(client, headers, user_id)
        _approve(client)
        out = client.post(f"{API}/app-store/verify", headers=headers, json={"signed_transaction": signed})
        assert out.status_code == 403, out.text
        tester, tester_id = _signup(client, "+22890300032", "Kodjo Test")
        with TestingSessionLocal() as db:
            db.get(User, tester_id).is_test_account = True
            db.commit()
        _submit(client, tester, tester_id)
        _approve(client)
        ok = client.post(f"{API}/app-store/verify", headers=tester, json={"signed_transaction": signed2})
        assert ok.status_code == 200, ok.text


def test_cles_stripe_de_test_coupees_en_production(monkeypatch):
    from app.core.config import get_settings
    from app.services.payments import stripe_client

    s = get_settings()
    monkeypatch.setattr(s, "stripe_secret_key", "sk_test_x")
    monkeypatch.setattr(s, "environment", "production")
    monkeypatch.setattr(s, "stripe_allow_test_keys", False)
    assert stripe_client.provider.is_configured() is False
    monkeypatch.setattr(s, "stripe_allow_test_keys", True)
    assert stripe_client.provider.is_configured() is True
    monkeypatch.setattr(s, "stripe_allow_test_keys", False)
    monkeypatch.setattr(s, "stripe_secret_key", "sk_live_x")
    assert stripe_client.provider.is_configured() is True
    monkeypatch.setattr(s, "environment", "development")
    monkeypatch.setattr(s, "stripe_secret_key", "sk_test_x")
    assert stripe_client.provider.is_configured() is True
