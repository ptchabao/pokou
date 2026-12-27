"""Garde-fous du 27 déc. 2026 : le web ne crée jamais de compte, et les
demandes de code sont plafonnées par adresse IP (derrière Cloudflare)."""
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import PhoneOTP, User
from app.services.auth import otp_guard, otp_service

engine = create_engine("sqlite:///./test_pokou_otp_guard.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
WEB = {"X-Pokou-Crypto": ""}


def _db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client(monkeypatch):
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _db
    otp_guard._local.clear()
    monkeypatch.setattr(otp_guard, "_redis_checked", True)
    monkeypatch.setattr(otp_guard, "_redis", None)
    yield TestClient(app)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _code(sms):
    import re
    return re.search(r"\b(\d{6})\b", sms.call_args.args[2]).group(1)


def test_le_web_ne_cree_pas_de_compte_et_n_envoie_pas_de_sms(client):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        r = client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800001"}, headers=WEB)
    assert r.status_code == 403
    assert "application" in r.json()["detail"]
    sms.assert_not_called()
    v = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890800001", "code": "123456"}, headers=WEB)
    assert v.status_code == 403
    with TestingSessionLocal() as db:
        assert db.query(User).filter(User.phone == "+22890800001").first() is None
        assert db.query(PhoneOTP).count() == 0


def test_le_web_reste_ouvert_aux_comptes_existants(client):
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms:
        assert client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800002"}).status_code == 200
        ok = client.post("/api/v1/auth/phone/verify-otp", json={"phone": "+22890800002", "code": _code(sms)})
        assert ok.status_code == 200, ok.text
    with patch.object(otp_service, "datetime") as clock, \
         patch.object(otp_service.sms_service, "send_sms", return_value=True) as sms2:
        from datetime import datetime, timedelta
        clock.utcnow.return_value = datetime.utcnow() + timedelta(minutes=20)
        r = client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800002"}, headers=WEB)
    assert r.status_code == 200, r.text
    assert sms2.call_count == 1


def test_plafond_par_adresse_ip(client):
    from app.services.settings_service import set_setting
    with TestingSessionLocal() as db:
        set_setting(db, "otp_ip_limit_hour", "3")
    headers = {"CF-Connecting-IP": "41.207.1.2"}
    with patch.object(otp_service.sms_service, "send_sms", return_value=True):
        codes = [client.post("/api/v1/auth/phone/request-otp", json={"phone": f"+2289080010{i}"},
                             headers=headers).status_code for i in range(5)]
        other = client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800109"},
                            headers={"CF-Connecting-IP": "41.207.9.9"}).status_code
    assert codes == [200, 200, 200, 429, 429]
    assert other == 200


def test_l_ip_vient_de_cloudflare():
    class R:
        def __init__(self, h):
            self.headers = h
            self.client = None
    assert otp_guard.client_ip(R({"cf-connecting-ip": "41.1.1.1", "x-forwarded-for": "6.6.6.6, 1.2.3.4"})) == "41.1.1.1"
    assert otp_guard.client_ip(R({"x-forwarded-for": "7.7.7.7, 1.2.3.4"})) == "7.7.7.7"


def test_le_journal_note_l_ip_le_navigateur_et_les_refus(client):
    from app.models.auth import OtpRequestLog
    web = {"X-Pokou-Crypto": "", "CF-Connecting-IP": "41.207.5.5", "User-Agent": "robot/1.0"}
    with patch.object(otp_service.sms_service, "send_sms", return_value=True):
        assert client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800201"}, headers=web).status_code == 403
        app_h = {"CF-Connecting-IP": "41.207.6.6", "User-Agent": "Dart/3.9 (dart:io)"}
        assert client.post("/api/v1/auth/phone/request-otp", json={"phone": "+22890800202"}, headers=app_h).status_code == 200
    with TestingSessionLocal() as db:
        refused = db.query(OtpRequestLog).filter(OtpRequestLog.phone == "+22890800201").one()
        assert (refused.refusal_reason, refused.ip, refused.user_agent, refused.client_kind) == ("web_signup", "41.207.5.5", "robot/1.0", "web")
        ok = db.query(OtpRequestLog).filter(OtpRequestLog.phone == "+22890800202").one()
        assert (ok.ip, ok.client_kind) == ("41.207.6.6", "app")
