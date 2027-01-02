"""Codes de connexion par Twilio Verify : Twilio génère, envoie et vérifie
le code ; Pokou garde la limite de débit et le verrouillage. Twilio est
simulé — aucun appel réseau."""
import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from unittest.mock import MagicMock, patch

from app.core.database import Base, get_db
from app.main import app
from app.models import PhoneOTP
from app.services.auth import otp_service, twilio_verify

engine = create_engine("sqlite:///./test_pokou_verify.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def _db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


class FakeTwilio:
    """Le strict nécessaire de l'API Verify : un code par numéro."""

    def __init__(self, fail_start=False, down=False):
        self.codes = {}
        self.started = []
        self.fail_start = fail_start
        self.down = down

    def _resp(self, status, body):
        r = MagicMock()
        r.status_code = status
        r.json.return_value = body
        r.raise_for_status.side_effect = None if status < 400 else Exception(f"HTTP {status}")
        return r

    def post(self, url, data=None, auth=None, timeout=None):
        if self.down:
            raise ConnectionError("Twilio injoignable")
        if url.endswith("/Verifications"):
            if self.fail_start:
                return self._resp(400, {"code": 60200, "message": "Invalid parameter"})
            self.codes[data["To"]] = "424242"
            self.started.append((data["To"], data["Channel"]))
            return self._resp(201, {"status": "pending"})
        if url.endswith("/VerificationCheck"):
            code = self.codes.get(data["To"])
            if code is None:
                return self._resp(404, {"code": 20404})
            if data["Code"] == code:
                del self.codes[data["To"]]
                return self._resp(200, {"status": "approved"})
            return self._resp(200, {"status": "pending"})
        raise AssertionError(url)


@pytest.fixture
def client(monkeypatch):
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _db
    monkeypatch.setattr(twilio_verify, "configured", lambda: True)
    monkeypatch.setattr(twilio_verify, "service_sid", lambda db: "VA_test")
    yield TestClient(app)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _request(client, phone, **body):
    return client.post("/api/v1/auth/phone/request-otp", json={"phone": phone, **body})


def test_le_code_part_par_twilio_verify_et_s_y_verifie(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "send_sms") as sms:
        assert _request(client, "+22890700001").status_code == 200
        sms.assert_not_called()  # pas de SMS maison : Twilio s'en charge
        assert fake.started == [("+22890700001", "sms")]

        wrong = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700001", "code": "000000"})
        assert wrong.status_code == 400
        assert "4 essais" in wrong.json()["detail"]["message"]
        assert wrong.json()["detail"]["attempts_left"] == 4

        ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700001", "code": "424242"})
        assert ok.status_code == 200, ok.text
        assert ok.json()["access_token"]

    with TestingSessionLocal() as db:
        row = db.query(PhoneOTP).filter(PhoneOTP.phone == "+22890700001").one()
        assert row.code_hash == otp_service.VERIFY_MARKER  # Pokou ne connaît pas le code
        assert row.consumed_at is not None


def test_le_renvoi_par_whatsapp_passe_par_verify(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        assert _request(client, "+22890700002", channel="whatsapp").status_code == 200
    assert fake.started == [("+22890700002", "whatsapp")]


def test_si_verify_refuse_l_envoi_le_code_pokou_part_par_sms(client):
    fake = FakeTwilio(fail_start=True)
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert _request(client, "+22890700003", channel="sms").status_code == 200
    assert sms.call_count == 1
    import re
    code = re.search(r"\b(\d{6})\b", sms.call_args.args[2]).group(1)
    ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700003", "code": code})
    assert ok.status_code == 200, ok.text


def test_le_code_de_secours_vaut_encore_apres_deux_minutes(client):
    """Verify refuse le numéro (fraude présumée, code 60410) : le code de
    secours part par SMS. Au Togo il arrive souvent après une minute — il
    doit encore valoir, comme un code Verify (10 minutes)."""
    from datetime import datetime, timedelta

    fake = FakeTwilio(fail_start=True)
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert _request(client, "+22890700005", channel="sms").status_code == 200
    import re
    code = re.search(r"\b(\d{6})\b", sms.call_args.args[2]).group(1)
    assert "10 minutes" in sms.call_args.args[2]
    later = datetime.utcnow() + timedelta(minutes=2)
    with patch.object(otp_service, "datetime") as clock:
        clock.utcnow.return_value = later
        ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700005", "code": code})
    assert ok.status_code == 200, ok.text


def test_twilio_injoignable_a_la_verification_ne_compte_pas_comme_une_erreur(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        _request(client, "+22890700004")
    fake.down = True
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        r = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700004", "code": "424242"})
    assert r.status_code == 400
    with TestingSessionLocal() as db:
        assert db.query(PhoneOTP).filter(PhoneOTP.phone == "+22890700004").one().attempts == 0


def test_cinq_erreurs_verrouillent_le_numero_meme_avec_verify(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        _request(client, "+22890700005")
        for _ in range(5):
            r = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700005", "code": "111111"})
        assert r.status_code == 429
        # Même le bon code ne passe plus : le verrou est le nôtre.
        r = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700005", "code": "424242"})
        assert r.status_code == 429


def test_sans_whatsapp_le_renvoi_whatsapp_repart_par_sms_verify(client, monkeypatch):
    """Verify n'a pas de WhatsApp et aucune autre voie n'existe : le bouton
    « Envoyer par WhatsApp » renvoie le code par SMS au lieu de créer un
    code que personne ne recevrait."""
    from app.services.notifications import whatsapp_service

    monkeypatch.setattr(whatsapp_service, "available", lambda: False)
    fake = FakeTwilio()
    real_post = fake.post

    def post(url, data=None, auth=None, timeout=None):
        if url.endswith("/Verifications") and data["Channel"] == "whatsapp":
            return fake._resp(400, {"code": 60223, "message": "Delivery channel disabled: WHATSAPP"})
        return real_post(url, data=data, auth=auth, timeout=timeout)

    with patch.object(twilio_verify.httpx, "post", side_effect=post), \
         patch.object(otp_service.sms_service, "send_sms") as sms:
        assert _request(client, "+2250700700010", channel="whatsapp").status_code == 200
        sms.assert_not_called()
        assert fake.started == [("+2250700700010", "sms")]
        ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+2250700700010", "code": "424242"})
    assert ok.status_code == 200, ok.text


def test_au_togo_sans_whatsapp_le_code_part_par_l_expediteur_pokou(client, monkeypatch):
    """+228 : pas de repli par le SMS de Verify, que Moov ne livre pas. Le
    code Pokou part par l'expéditeur SMS POKOU (2 janv. 2027)."""
    from app.services.notifications import whatsapp_service

    monkeypatch.setattr(whatsapp_service, "available", lambda: False)
    monkeypatch.setattr(otp_service.sms_service, "twilio_configured", lambda: True)
    fake = FakeTwilio()
    real_post = fake.post

    def post(url, data=None, auth=None, timeout=None):
        if url.endswith("/Verifications") and data["Channel"] == "whatsapp":
            return fake._resp(400, {"code": 60223, "message": "Delivery channel disabled: WHATSAPP"})
        return real_post(url, data=data, auth=auth, timeout=timeout)

    with patch.object(twilio_verify.httpx, "post", side_effect=post), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert _request(client, "+22890700012", channel="whatsapp").status_code == 200
    assert fake.started == []
    sms.assert_called_once()


def test_un_repli_silencieux_de_verify_vers_le_sms_est_annule(client, monkeypatch):
    """Verify accepte « whatsapp » mais envoie en réalité par SMS (modèles
    WhatsApp pas encore approuvés) : l'envoi est annulé, et au Togo le code
    part par l'expéditeur POKOU."""
    from app.services.notifications import whatsapp_service

    monkeypatch.setattr(whatsapp_service, "available", lambda: False)
    monkeypatch.setattr(otp_service.sms_service, "twilio_configured", lambda: True)
    fake = FakeTwilio()
    canceled = []
    real_post = fake.post

    def post(url, data=None, auth=None, timeout=None):
        if url.endswith("/Verifications") and data["Channel"] == "whatsapp":
            return fake._resp(201, {"status": "pending", "channel": "whatsapp",
                                    "send_code_attempts": [{"channel": "sms"}]})
        if "/Verifications/" in url and data.get("Status") == "canceled":
            canceled.append(url.rsplit("/", 1)[-1])
            return fake._resp(200, {"status": "canceled"})
        return real_post(url, data=data, auth=auth, timeout=timeout)

    with patch.object(twilio_verify.httpx, "post", side_effect=post), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert _request(client, "+22890700013", channel="whatsapp").status_code == 200
    assert canceled == ["+22890700013"]
    sms.assert_called_once()


def test_le_sms_d_une_demande_precedente_passe_encore_apres_un_renvoi(client):
    """Au Togo, le SMS de la première demande arrive souvent après le
    renvoi. Si le renvoi a produit un code Pokou (Verify refusé), le code
    Verify reçu en retard doit encore être accepté."""
    from datetime import datetime, timedelta

    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        assert _request(client, "+22890700011").status_code == 200
    fake.fail_start = True
    later = datetime.utcnow() + timedelta(seconds=70)
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True), \
         patch.object(otp_service, "datetime") as clock:
        clock.utcnow.return_value = later
        assert _request(client, "+22890700011", channel="sms").status_code == 200
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700011", "code": "424242"})
    assert ok.status_code == 200, ok.text
    with TestingSessionLocal() as db:
        rows = db.query(PhoneOTP).filter(PhoneOTP.phone == "+22890700011").all()
        assert len(rows) == 2 and all(r.consumed_at is not None for r in rows)


def test_sans_verify_ni_whatsapp_le_renvoi_whatsapp_part_par_sms(client, monkeypatch):
    from app.services.notifications import whatsapp_service

    monkeypatch.setattr(twilio_verify, "configured", lambda: False)
    monkeypatch.setattr(whatsapp_service, "available", lambda: False)
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms, \
         patch.object(otp_service, "_send_whatsapp_otp") as wa:
        assert _request(client, "+22890700012", channel="whatsapp").status_code == 200
    assert sms.call_count == 1
    wa.assert_not_called()


def test_au_togo_le_code_sms_part_sous_pokou_et_non_par_verify(client):
    """+228 : le SMS part par le service de messagerie (expéditeur POKOU)
    avec un code Pokou ; Verify n'est pas appelé, et le code reçu passe."""
    import re

    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "twilio_configured", return_value=True), \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert _request(client, "+22890700020").status_code == 200
    assert fake.started == []
    assert sms.call_count == 1
    code = re.search(r"\b(\d{6})\b", sms.call_args.args[2]).group(1)
    ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890700020", "code": code})
    assert ok.status_code == 200, ok.text


def test_au_togo_l_appel_reste_chez_verify(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "twilio_configured", return_value=True), \
         patch.object(otp_service.sms_service, "send_sms") as sms:
        assert _request(client, "+22890700021", channel="call").status_code == 200
    assert fake.started == [("+22890700021", "call")]
    sms.assert_not_called()


def test_reglage_vide_tout_repasse_par_verify(client):
    from app.services.settings_service import set_setting

    with TestingSessionLocal() as db:
        set_setting(db, otp_service.DIRECT_SMS_PREFIXES_SETTING, "")
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "twilio_configured", return_value=True), \
         patch.object(otp_service.sms_service, "send_sms") as sms:
        assert _request(client, "+22890700022").status_code == 200
    assert fake.started == [("+22890700022", "sms")]
    sms.assert_not_called()


def test_hors_togo_le_sms_reste_chez_verify(client):
    fake = FakeTwilio()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post), \
         patch.object(otp_service.sms_service, "twilio_configured", return_value=True), \
         patch.object(otp_service.sms_service, "send_sms") as sms:
        assert _request(client, "+33612345678").status_code == 200
    assert fake.started == [("+33612345678", "sms")]
    sms.assert_not_called()


def test_aucune_passerelle_whatsapp_par_defaut():
    """Sans configuration, aucune voie WhatsApp n'est annoncée : sinon le
    code « par WhatsApp » part vers une passerelle inexistante, sans repli."""
    from app.core.config import Settings

    assert Settings.model_fields["whatsapp_service_url"].default == ""
