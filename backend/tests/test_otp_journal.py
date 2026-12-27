"""Journal des demandes de code et page « Codes de connexion » de la console.

Une ligne par demande (acceptée ou refusée), l'issue suivie jusqu'à la
vérification, jamais le code, un journal en panne qui ne casse rien, le
statut du compte, les compteurs et filtres, les droits, le déblocage, la
relecture Twilio (simulée), l'export CSV et la purge à 90 jours."""
import re
from datetime import datetime, timedelta
from unittest.mock import MagicMock, patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.config import get_settings
from app.core.database import Base, get_db
from app.main import app
from app.models import AdminRole, AuditLog, OtpRequestLog, PhoneOTP, User, UserRole
from app.services.auth import otp_journal, otp_service, twilio_verify
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_otp_journal.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def _db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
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


class FakeSms:
    """sms_service.send_sms simulé : garde le texte, rend un sid Twilio."""

    def __init__(self, ok=True):
        self.texts = []
        self.ok = ok

    def __call__(self, db, to, text, sender, receipt=None):
        self.texts.append(text)
        if receipt is not None:
            if self.ok:
                receipt["sid"] = f"SM{len(self.texts):032d}"
            else:
                receipt["error"] = "HTTP 400, code=21408, message=Permission to send an SMS has not been enabled"
        return self.ok

    @property
    def code(self):
        return re.search(r"\b(\d{6})\b", self.texts[-1]).group(1)


class FakeVerify:
    def __init__(self, fail=False):
        self.fail = fail
        self.codes = {}

    def post(self, url, data=None, auth=None, timeout=None):
        r = MagicMock()
        if url.endswith("/Verifications"):
            if self.fail:
                r.status_code = 400
                r.json.return_value = {"code": 60410, "message": "blocked"}
                r.raise_for_status.side_effect = Exception("HTTP 400")
                return r
            self.codes[data["To"]] = "424242"
            r.status_code = 201
            r.json.return_value = {"sid": "VE" + "1" * 32, "status": "pending"}
            r.raise_for_status.side_effect = None
            return r
        code = self.codes.get(data["To"])
        r.status_code = 200 if code else 404
        r.json.return_value = {"status": "approved" if data["Code"] == code else "pending"}
        return r


def _request(client, phone, **body):
    return client.post("/api/v1/auth/phone/request-otp", json={"phone": phone, **body})


def _verify(client, phone, code):
    return client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code})


def _logs(phone=None):
    with TestingSessionLocal() as db:
        q = db.query(OtpRequestLog)
        if phone:
            q = q.filter(OtpRequestLog.phone == phone)
        rows = q.order_by(OtpRequestLog.id).all()
        db.expunge_all()
        return rows


def _staff(phone, role):
    with TestingSessionLocal() as db:
        user = User(phone=phone, full_name=f"Équipe {role.value}", is_active=True, role=role,
                    terms_accepted_at=datetime.utcnow())
        db.add(user)
        db.commit()
        uid = user.id
    return console_bearer(TestingSessionLocal, uid)


def _signup(client, phone, name="Kossi"):
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        assert _request(client, phone).status_code == 200
    body = _verify(client, phone, sms.code).json()
    client.cookies.clear()
    if name:
        with TestingSessionLocal() as db:
            db.query(User).filter(User.id == body["user"]["id"]).update(
                {User.full_name: name, User.terms_accepted_at: datetime.utcnow()})
            db.commit()
    return body["user"]["id"]


# ── Une ligne par demande, quel que soit le canal ─────────────────────────

def test_une_ligne_par_demande_code_pokou_par_sms(client):
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        assert _request(client, "+22890800001").status_code == 200
    [row] = _logs("+22890800001")
    assert row.channel_used == "pokou-sms" and row.requested_channel == "both"
    assert row.provider_sid.startswith("SM") and row.send_ok is True
    assert row.outcome == "pending" and row.purpose == "login" and row.country == "TG"
    assert row.phone_otp_id is not None and row.expires_at is not None


def test_une_ligne_par_demande_par_verify_sms_appel_et_whatsapp(client, monkeypatch):
    monkeypatch.setattr(twilio_verify, "configured", lambda: True)
    monkeypatch.setattr(twilio_verify, "service_sid", lambda db: "VA_test")
    fake = FakeVerify()
    with patch.object(twilio_verify.httpx, "post", side_effect=fake.post):
        assert _request(client, "+22990800001", channel="sms").status_code == 200
        assert _request(client, "+22990800002", channel="call").status_code == 200
        assert _request(client, "+22990800003", channel="whatsapp").status_code == 200
    used = {r.phone: r for r in _logs()}
    assert used["+22990800001"].channel_used == "verify-sms"
    assert used["+22990800002"].channel_used == "verify-call"
    assert used["+22990800003"].channel_used == "verify-whatsapp"
    assert all(r.provider_sid.startswith("VE") and r.send_ok for r in used.values())
    assert used["+22990800002"].requested_channel == "call"


def test_verify_refuse_le_code_pokou_part_et_le_refus_est_note(client, monkeypatch):
    monkeypatch.setattr(twilio_verify, "configured", lambda: True)
    monkeypatch.setattr(twilio_verify, "service_sid", lambda db: "VA_test")
    sms = FakeSms()
    with patch.object(twilio_verify.httpx, "post", side_effect=FakeVerify(fail=True).post), \
         patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        assert _request(client, "+22990800004", channel="sms").status_code == 200
    [row] = _logs("+22990800004")
    assert row.channel_used == "pokou-sms" and "Verify" in row.error


def test_sms_refuse_par_twilio_est_note_sans_changer_la_reponse(client):
    with patch.object(otp_service.sms_service, "send_sms", side_effect=FakeSms(ok=False)):
        assert _request(client, "+22890800002").status_code == 200
    [row] = _logs("+22890800002")
    assert row.send_ok is False and "21408" in row.error and row.provider_sid is None


# ── L'issue suit la vérification ─────────────────────────────────────────

def test_l_issue_passe_a_verifie_et_compte_les_codes_faux(client):
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        _request(client, "+22890800003")
    assert _verify(client, "+22890800003", "000000").status_code == 400
    [row] = _logs("+22890800003")
    assert row.outcome == "wrong_code" and row.wrong_attempts == 1
    ok = _verify(client, "+22890800003", sms.code)
    assert ok.status_code == 200
    [row] = _logs("+22890800003")
    assert row.outcome == "verified" and row.verified_at is not None and row.wrong_attempts == 1
    # Le compte, né à la vérification, est rattaché à la demande.
    assert row.user_id == ok.json()["user"]["id"]


def test_un_code_reste_en_attente_puis_expire(client):
    with patch.object(otp_service.sms_service, "send_sms", side_effect=FakeSms()):
        _request(client, "+22890800004")
    [row] = _logs("+22890800004")
    assert otp_journal.effective_outcome(row, datetime.utcnow()) == "pending"
    assert otp_journal.effective_outcome(row, datetime.utcnow() + timedelta(hours=1)) == "expired"


# ── Les refus sont journalisés avec leur motif ───────────────────────────

def test_une_demande_refusee_est_journalisee_avec_son_motif(client):
    phone = "+22890800005"
    with patch.object(otp_service.sms_service, "send_sms", side_effect=FakeSms()):
        assert _request(client, phone).status_code == 200
        assert _request(client, phone).status_code == 429  # renvoi trop tôt
    assert [(r.channel_used, r.refusal_reason, r.outcome) for r in _logs(phone)][-1] == \
        ("refused", "resend_too_soon", "refused")

    # Limite de demandes : trois codes dans le quart d'heure.
    phone = "+22890800006"
    with TestingSessionLocal() as db:
        for _ in range(3):
            db.add(PhoneOTP(phone=phone, code_hash="x", attempts=0, created_at=datetime.utcnow() - timedelta(minutes=5),
                            expires_at=datetime.utcnow(), consumed_at=datetime.utcnow()))
        db.commit()
    assert _request(client, phone).status_code == 429
    assert _logs(phone)[-1].refusal_reason == "rate_limit"

    # Verrouillage : cinq codes faux.
    phone = "+22890800007"
    with TestingSessionLocal() as db:
        db.add(PhoneOTP(phone=phone, code_hash="x", attempts=5, created_at=datetime.utcnow() - timedelta(minutes=2),
                        expires_at=datetime.utcnow() + timedelta(minutes=8)))
        db.commit()
    assert _request(client, phone).status_code == 429
    assert _logs(phone)[-1].refusal_reason == "locked"

    # Appel sans Verify : indisponible.
    assert _request(client, "+22890800008", channel="call").status_code == 400
    assert _logs("+22890800008")[-1].refusal_reason == "call_unavailable"


# ── Jamais le code ────────────────────────────────────────────────────────

def test_le_code_n_est_jamais_dans_le_journal(client):
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        _request(client, "+22890800009")
    code = sms.code
    _verify(client, "+22890800009", "111111")
    for row in _logs():
        for column in OtpRequestLog.__table__.columns:
            value = getattr(row, column.name)
            assert value is None or code not in str(value), column.name
    assert not any("hash" in c.name or c.name == "code" for c in OtpRequestLog.__table__.columns)
    support = _staff("+22890800010", UserRole.SUPPORT)
    detail = client.get("/api/v1/admin/otp/numbers/+22890800009", headers=support)
    assert detail.status_code == 200 and code not in detail.text
    export = client.get("/api/v1/admin/otp/export.csv", headers=support)
    assert code not in export.text


# ── Un journal en panne ne casse pas la connexion ────────────────────────

def test_un_journal_en_panne_ne_casse_pas_la_connexion(client):
    OtpRequestLog.__table__.drop(engine)
    try:
        sms = FakeSms()
        with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
            assert _request(client, "+22890800011").status_code == 200
        assert _verify(client, "+22890800011", "000000").status_code == 400
        ok = _verify(client, "+22890800011", sms.code)
        assert ok.status_code == 200 and ok.json()["access_token"]
        with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
            assert _request(client, "+22890800011").status_code == 200
            assert _request(client, "+22890800011").status_code == 429  # le refus aussi
    finally:
        OtpRequestLog.__table__.create(engine)


def test_une_erreur_d_ecriture_est_avalee(client):
    sms = FakeSms()
    with patch.object(otp_journal, "_user_id", side_effect=RuntimeError("base saturée")), \
         patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        assert _request(client, "+22890800012").status_code == 200
    assert _verify(client, "+22890800012", sms.code).status_code == 200
    assert _logs("+22890800012") == []


# ── Statut du compte ─────────────────────────────────────────────────────

def test_le_statut_du_compte_selon_les_cas():
    now = datetime.utcnow()
    status = otp_journal.account_status
    assert status(None, now) == "never_registered"
    assert status(User(phone="+2289", is_active=True, full_name=None, terms_accepted_at=now), now) == "registered"
    assert status(User(phone="+2289", is_active=True, full_name="Ama", terms_accepted_at=None), now) == "registered"
    assert status(User(phone="+2289", is_active=True, full_name="  ", terms_accepted_at=now), now) == "registered"
    assert status(User(phone="+2289", is_active=True, full_name="Ama", terms_accepted_at=now,
                       last_seen_at=now - timedelta(days=30)), now) == "activated"
    assert status(User(phone="+2289", is_active=True, full_name="Ama", terms_accepted_at=now,
                       last_seen_at=now - timedelta(hours=2)), now) == "active"
    assert status(User(phone="+2289", is_active=False, full_name="Ama", terms_accepted_at=now), now) == "disabled"
    assert status(User(phone=None, is_active=False, full_name=None), now) == "deleted"


def test_le_statut_suit_le_parcours_d_inscription(client):
    support = _staff("+22890800020", UserRole.SUPPORT)
    with patch.object(otp_service.sms_service, "send_sms", side_effect=FakeSms()):
        _request(client, "+22890800021")
    assert client.get("/api/v1/admin/otp/numbers/+22890800021", headers=support).json()["status"] == "never_registered"
    _signup(client, "+22890800022", name=None)
    assert client.get("/api/v1/admin/otp/numbers/+22890800022", headers=support).json()["status"] == "registered"
    uid = _signup(client, "+22890800023")
    detail = client.get("/api/v1/admin/otp/numbers/+22890800023", headers=support).json()
    assert detail["status"] == "activated" and detail["account"]["id"] == uid
    # Compte supprimé (anonymisé) : retrouvé par le journal.
    with TestingSessionLocal() as db:
        db.query(User).filter(User.id == uid).update({User.phone: None, User.is_active: False, User.full_name: None})
        db.commit()
    rows = client.get("/api/v1/admin/otp/numbers?q=90800023", headers=support).json()["items"]
    assert rows[0]["status"] == "deleted"


# ── Compteurs, filtres, tri, tuiles ──────────────────────────────────────

def _seed_log(phone, count, *, days_ago=0.0, outcome="pending", channel="pokou-sms", country="TG", wrong=0):
    with TestingSessionLocal() as db:
        for _ in range(count):
            db.add(OtpRequestLog(
                phone=phone, country=country, purpose="login", channel_used=channel, outcome=outcome,
                wrong_attempts=wrong, created_at=datetime.utcnow() - timedelta(days=days_ago),
                expires_at=datetime.utcnow() - timedelta(days=days_ago) + timedelta(minutes=10),
                refusal_reason="rate_limit" if outcome == "refused" else None,
            ))
        db.commit()


def test_les_compteurs_et_les_filtres(client):
    support = _staff("+22890800030", UserRole.SUPPORT)
    _seed_log("+22890800031", 2, days_ago=0.1)                 # 24 h
    _seed_log("+22890800031", 1, days_ago=3, wrong=2)          # 7 jours
    _seed_log("+22890800031", 2, days_ago=30)                  # 90 jours
    _seed_log("+22890800031", 1, days_ago=0.05, outcome="refused", channel="refused")
    _seed_log("+2250700000032", 1, days_ago=1, country="CI", outcome="verified", channel="verify-sms")
    _signup(client, "+22890800033")  # activé
    _seed_log("+22890800033", 3, days_ago=2)

    items = {r["phone"]: r for r in client.get("/api/v1/admin/otp/numbers", headers=support).json()["items"]}
    row = items["+22890800031"]
    assert (row["requests_24h"], row["requests_7d"], row["requests_total"]) == (3, 4, 6)
    assert row["wrong_codes"] == 2 and row["refused"] == 1
    assert row["status"] == "never_registered" and row["last_channel"] == "refused"
    assert row["last_outcome"] == "refused"

    def phones(query):
        r = client.get(f"/api/v1/admin/otp/numbers?{query}", headers=support)
        assert r.status_code == 200, r.text
        return [i["phone"] for i in r.json()["items"]]

    assert phones("country=CI") == ["+2250700000032"]
    assert phones("status=not_activated&min_requests=3") == ["+22890800031"]
    assert set(phones("status=activated")) == {"+22890800033"}
    assert phones("q=0800031") == ["+22890800031"]
    assert phones("q=kossi") == ["+22890800033"]
    assert phones("sort=requests_total&dir=desc")[0] == "+22890800031"
    assert phones("sort=requests_total&dir=asc")[0] == "+2250700000032"
    since = (datetime.utcnow() - timedelta(days=2)).date().isoformat()
    assert "+22890800031" in phones(f"date_from={since}")
    page = client.get("/api/v1/admin/otp/numbers?size=1&page=2", headers=support).json()
    assert page["total"] == 3 and len(page["items"]) == 1

    tiles = client.get("/api/v1/admin/otp/summary", headers=support).json()
    assert tiles["blocked_at_signup"] == 1  # +22890800031 : ≥ 3 demandes, aucun compte
    assert tiles["channels_7d"]["refused"] == 1 and tiles["channels_7d"]["verify-sms"] == 1
    assert tiles["refusals_7d"] == {"rate_limit": 1}
    assert tiles["today"] >= 3 and tiles["last_7d"] >= 8
    assert set(tiles["countries"]) == {"TG", "CI"}
    assert tiles["retention_days"] == 90


def test_la_fiche_donne_la_chronologie(client):
    support = _staff("+22890800040", UserRole.SUPPORT)
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        _request(client, "+22890800041")
        _request(client, "+22890800041")  # refusée : trop tôt
    _verify(client, "+22890800041", sms.code)
    detail = client.get("/api/v1/admin/otp/numbers/%2B22890800041", headers=support).json()
    assert [(e["channel_used"], e["outcome"]) for e in detail["events"]] == [
        ("refused", "refused"), ("pokou-sms", "verified")]
    assert detail["account"]["devices"] == 0 and detail["journal_started_at"]
    assert client.get("/api/v1/admin/otp/numbers/+22890899999", headers=support).status_code == 404
    assert client.get("/api/v1/admin/otp/numbers/abc", headers=support).status_code == 422


# ── Droits ───────────────────────────────────────────────────────────────

def test_les_droits(client):
    from app.core.permissions import ROLE_PERMISSIONS

    assert {"otp.view", "otp.manage"} <= ROLE_PERMISSIONS[UserRole.SUPPORT]
    assert {"otp.view", "otp.manage"} <= ROLE_PERMISSIONS[UserRole.ADMIN]
    _seed_log("+22890800051", 1)
    # Un utilisateur de l'appli n'entre pas.
    uid = _signup(client, "+22890800050")
    with TestingSessionLocal() as db:
        from app.api.v1.auth.auth import _issue_session
        from fastapi import Response
        token, _, _ = _issue_session(db, Response(), db.get(User, uid))
    app_user = {"Authorization": f"Bearer {token}"}
    assert client.get("/api/v1/admin/otp/numbers", headers=app_user).status_code == 403
    # Lecture seule par défaut : pas de codes de connexion.
    viewer = _staff("+22890800052", UserRole.VIEWER)
    assert client.get("/api/v1/admin/otp/numbers", headers=viewer).status_code == 403
    assert client.get("/api/v1/admin/otp/summary", headers=viewer).status_code == 403
    # Un rôle qui voit sans pouvoir débloquer.
    with TestingSessionLocal() as db:
        db.add(AdminRole(key="VIEWER", label="Lecture seule", permissions=["dashboard.view", "otp.view"], is_system=True))
        db.commit()
    assert client.get("/api/v1/admin/otp/numbers", headers=viewer).status_code == 200
    assert client.get("/api/v1/admin/otp/numbers/+22890800051/twilio", headers=viewer).status_code in (200, 409)
    refused = client.post("/api/v1/admin/otp/numbers/+22890800051/unblock", json={"reason": "support"}, headers=viewer)
    assert refused.status_code == 403
    assert client.get("/api/v1/admin/otp/export.csv", headers=viewer).status_code == 200


# ── Déblocage ────────────────────────────────────────────────────────────

def test_debloquer_permet_de_redemander_tout_de_suite_et_laisse_une_trace(client):
    phone = "+22890800060"
    support = _staff("+22890800061", UserRole.SUPPORT)
    with TestingSessionLocal() as db:
        for minutes in (12, 8, 4):
            db.add(PhoneOTP(phone=phone, code_hash="x", attempts=2, created_at=datetime.utcnow() - timedelta(minutes=minutes),
                            expires_at=datetime.utcnow() + timedelta(minutes=10 - minutes)))
        db.commit()
    _seed_log(phone, 3, days_ago=0.005)
    assert _request(client, phone).status_code == 429
    detail = client.get(f"/api/v1/admin/otp/numbers/{phone}", headers=support).json()
    assert detail["lock"]["locked"] and detail["lock"]["rate_limited"] and detail["lock"]["locked_until"]
    before = len(_logs(phone))

    assert client.post(f"/api/v1/admin/otp/numbers/{phone}/unblock", json={}, headers=support).status_code == 422
    done = client.post(f"/api/v1/admin/otp/numbers/{phone}/unblock", json={"reason": "SMS Moov jamais reçus"},
                       headers=support)
    assert done.status_code == 200, done.text
    assert done.json()["neutralized_codes"] == 3
    assert done.json()["lock"]["locked"] is False and done.json()["lock"]["rate_limited"] is False

    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        assert _request(client, phone).status_code == 200
    assert _verify(client, phone, sms.code).status_code == 200
    logs = _logs(phone)
    assert len(logs) == before + 1  # rien d'effacé, une demande de plus
    with TestingSessionLocal() as db:
        audit = db.query(AuditLog).filter(AuditLog.action == "otp_unblock").one()
        assert audit.changes["reason"] == "SMS Moov jamais reçus" and audit.changes["phone"] == phone


def test_un_code_neutralise_ne_sert_plus(client):
    phone = "+22890800062"
    support = _staff("+22890800063", UserRole.SUPPORT)
    sms = FakeSms()
    with patch.object(otp_service.sms_service, "send_sms", side_effect=sms):
        _request(client, phone)
    client.post(f"/api/v1/admin/otp/numbers/{phone}/unblock", json={"reason": "test"}, headers=support)
    assert _verify(client, phone, sms.code).status_code == 400
    assert _logs(phone)[0].outcome == "cancelled"


# ── Relecture Twilio (simulée) ───────────────────────────────────────────

def test_voir_chez_twilio(client, monkeypatch):
    phone = "+22890800070"
    support = _staff("+22890800071", UserRole.SUPPORT)
    assert client.get(f"/api/v1/admin/otp/numbers/{phone}/twilio", headers=support).status_code == 409
    settings = get_settings()
    monkeypatch.setattr(settings, "twilio_account_sid", "AC_test")
    monkeypatch.setattr(settings, "twilio_auth_token", "secret")
    monkeypatch.setattr(twilio_verify, "service_sid", lambda db: "VA_test")
    with TestingSessionLocal() as db:
        db.add(OtpRequestLog(phone=phone, channel_used="pokou-sms", provider_sid="SM" + "a" * 32, outcome="pending",
                             purpose="login", created_at=datetime.utcnow()))
        db.add(OtpRequestLog(phone=phone, channel_used="verify-sms", provider_sid="VE" + "b" * 32, outcome="pending",
                             purpose="login", created_at=datetime.utcnow()))
        db.commit()
    calls = []

    def fake_get(url, params=None, auth=None, timeout=None):
        calls.append((url, params))
        r = MagicMock()
        r.raise_for_status.side_effect = None
        if "/Messages/" in url:
            r.json.return_value = {"sid": "SM" + "a" * 32, "status": "undelivered", "error_code": 30008,
                                   "error_message": "Unknown error", "body": "Votre code Pokou est 123456"}
        else:
            r.json.return_value = {"attempts": [{
                "sid": "VL1", "verification_sid": "VE" + "b" * 32, "channel": "sms", "conversion_status": "unconverted",
                "date_created": "2026-12-27T10:00:00Z",
                "channel_data": {"to": phone, "message_status": "delivered", "carrier": "Moov Togo", "error_code": None},
            }]}
        return r

    with patch("httpx.get", side_effect=fake_get):
        r = client.get(f"/api/v1/admin/otp/numbers/{phone}/twilio", headers=support)
    assert r.status_code == 200, r.text
    body = r.json()
    assert body["messages"][0]["status"] == "undelivered" and body["messages"][0]["error_code"] == 30008
    assert "123456" not in r.text  # le corps du message (le code) n'est jamais relayé
    assert body["verify_attempts"][0]["carrier"] == "Moov Togo"
    assert body["verify_attempts"][0]["status"] == "delivered"
    verify_call = [c for c in calls if "Attempts" in c[0]][0]
    assert verify_call[1]["ChannelData.To"] == phone
    assert len(calls) == 2  # un appel par sid, un pour Verify : rien en masse


# ── Export CSV ───────────────────────────────────────────────────────────

def test_l_export_csv(client):
    support = _staff("+22890800080", UserRole.SUPPORT)
    _seed_log("+22890800081", 4)
    _seed_log("+2250700000082", 1, country="CI")
    r = client.get("/api/v1/admin/otp/export.csv?country=TG", headers=support)
    assert r.status_code == 200 and r.headers["content-type"].startswith("text/csv")
    assert "attachment" in r.headers["content-disposition"]
    lines = r.content.decode("utf-8-sig").strip().splitlines()
    assert lines[0].startswith("Numéro;Nom;Statut du compte")
    assert len(lines) == 2 and lines[1].startswith("+22890800081;;Jamais inscrit;TG;4;4;4")
    with TestingSessionLocal() as db:
        assert db.query(AuditLog).filter(AuditLog.action == "otp_export").count() == 1


# ── Purge à 90 jours ─────────────────────────────────────────────────────

def test_la_purge_a_90_jours(client):
    _seed_log("+22890800090", 2, days_ago=91)
    _seed_log("+22890800090", 1, days_ago=89)
    with TestingSessionLocal() as db:
        assert otp_journal.purge_old(db) == 2
        assert db.query(OtpRequestLog).count() == 1
        assert otp_journal.purge_old(db) == 0


def test_la_purge_est_planifiee():
    from app.core.scheduler import Scheduler

    assert hasattr(Scheduler, "_otp_journal_purge_loop")
    with patch("app.services.auth.otp_journal.purge_old", return_value=7) as purge, \
         patch("app.core.scheduler.SessionLocal"):
        assert Scheduler()._purge_otp_journal() == 7
    purge.assert_called_once()
