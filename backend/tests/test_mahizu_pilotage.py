"""Pilotage Mahizu : indicateurs agrégés envoyés, alertes reçues par webhook.

Mahizu et Twilio sont TOUJOURS simulés. Couvert : le calcul des agrégats
(dont un robot d'inscription web), l'absence de toute donnée personnelle
dans ce qui part, les identifiants de ligne stables et le rattrapage sans
doublon, la création des sources une seule fois, la source pleine (413),
le 429, la désactivation sans clé, le webhook (bonne, mauvaise, absente,
rejouée), la prévenance de l'équipe pour HIGH, la console (clé masquée,
champ vide conservé, audit sans valeur, droits, « Tester la connexion »),
et la planification."""
import csv
import io
import json
import logging
from datetime import datetime, timedelta

import httpx
import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import (
    AuditLog, CallLog, DirectMessage, Group, MahizuPilotageRow, MahizuSignal, MarketplacePayment,
    OtpRequestLog, ServiceNotification, SystemSetting, Token, User, UserRole,
)
from app.services.mahizu_pilotage import client as mahizu
from app.services.mahizu_pilotage import metrics, push, signals, sources, twilio_usage
from app.services.settings_service import set_setting
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_mahizu_pilotage.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

API_KEY = "mz_live_9f8e7d6c5b4a3210SECRETKEY"
WEBHOOK_SECRET = "whsec_0123456789abcdefSECRET"
#: Le 28 déc. 2026 à 2 h 30 UTC : la veille (27 déc.) est due partout,
#: Twilio compris.
NOW = datetime(2026, 12, 28, 2, 30)
D27 = datetime(2026, 12, 27)
D26 = datetime(2026, 12, 26)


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


@pytest.fixture
def db(client):
    session = TestingSessionLocal()
    yield session
    session.close()


@pytest.fixture(autouse=True)
def _no_twilio(monkeypatch):
    """Twilio simulé : jamais de réseau."""
    monkeypatch.setattr(twilio_usage, "configured", lambda: False)


# ── Données de test ─────────────────────────────────────────────────────

_counter = {"n": 0}


def _user(db, created_at, *, client_kind="app", activated=True, name="Kossi Mensah", **kw):
    _counter["n"] += 1
    n = _counter["n"]
    user = User(
        phone=f"+22890{n:06d}", full_name=name if activated else None, is_active=True,
        terms_accepted_at=created_at if activated else None, created_at=created_at, **kw,
    )
    db.add(user)
    db.flush()
    if client_kind:
        db.add(Token(user_id=user.id, access_token=f"a{n}", refresh_token=f"r{n}", jti=f"j{n}",
                     client=client_kind, expires_at=created_at + timedelta(days=7), created_at=created_at))
    db.commit()
    return user


def _otp(db, created_at, *, outcome="verified", channel="verify-sms", refusal=None, ip="102.64.1.1",
         send_ok=True, phone="+22890999999"):
    db.add(OtpRequestLog(
        phone=phone, purpose="login", channel_used=channel, refusal_reason=refusal, outcome=outcome,
        ip=ip, user_agent="Mozilla/5.0 robot", client_kind="web", send_ok=send_ok, created_at=created_at,
    ))
    db.commit()


def _robot_night(db):
    """Le 27 déc. entre 1 h et 2 h : 12 comptes créés par le web, jamais
    activés, chacun avec son code SMS ; des refus web et plafond IP."""
    for i in range(12):
        at = D27 + timedelta(hours=1, minutes=i * 4)
        _user(db, at, client_kind="web", activated=False)
        _otp(db, at, phone=f"+2289800{i:04d}", ip="41.207.1.9")
    for i in range(4):
        _otp(db, D27 + timedelta(hours=1, minutes=50), outcome="refused", channel="refused",
             refusal="web_signup", ip=f"41.207.2.{i}", send_ok=None)
    for i in range(3):
        _otp(db, D27 + timedelta(hours=1, minutes=55), outcome="refused", channel="refused",
             refusal="ip_limit", ip="41.207.1.9", send_ok=None)


def _normal_day(db, day):
    """Deux inscriptions par l'appli, activées, et leurs codes."""
    for hour in (9, 18):
        _user(db, day + timedelta(hours=hour))
        _otp(db, day + timedelta(hours=hour))


# ── Mahizu simulé ───────────────────────────────────────────────────────

class FakeMahizu:
    """L'API Mahizu en mémoire : sources, déduplication par `id`, plafond."""

    def __init__(self, capacity=10000):
        self.sources: dict[str, dict] = {}
        self.uploads: list[tuple[str, str]] = []
        self.appends: list[tuple[str, list]] = []
        self.capacity = capacity
        self.next_id = 41
        self.fail = None
        self.signals = []
        self.calls = 0

    def _check(self):
        self.calls += 1
        if self.fail is not None:
            raise self.fail

    def all_datasources(self):
        self._check()
        return [{"id": int(k), "name": v["name"]} for k, v in self.sources.items()]

    def list_datasources(self, skip=0, limit=100):
        items = self.all_datasources()
        return {"items": items[skip:skip + limit], "total": len(items)}

    def upload_datasource(self, name, csv_text, filename="pokou.csv"):
        self._check()
        self.uploads.append((name, csv_text))
        rows = list(csv.DictReader(io.StringIO(csv_text)))
        ds = str(self.next_id)
        self.next_id += 1
        self.sources[ds] = {"name": name, "rows": {r["id"]: r for r in rows}, "columns": rows[0].keys()}
        return {"id": int(ds), "name": name, "source_type": "CSV"}

    def append_rows(self, ds_id, rows):
        self._check()
        if ds_id not in self.sources:
            raise mahizu.MahizuNotFound("HTTP 404 : Source introuvable", 404)
        store = self.sources[ds_id]["rows"]
        new = [r for r in rows if r["id"] not in store]
        if len(store) + len(new) > self.capacity:
            raise mahizu.MahizuSourceFull("Source pleine (10 000 lignes) — HTTP 413", 413)
        self.appends.append((ds_id, rows))
        for r in new:
            store[r["id"]] = r
        return {"status": "accepted", "received": len(rows), "inserted": len(new),
                "duplicate": len(rows) - len(new), "run_id": 318}

    def list_signals(self, status=None, monitor_id=None, skip=0, limit=100):
        self._check()
        return {"items": self.signals[:limit], "total": len(self.signals), "skip": skip, "limit": limit}

    def rows_of(self, name):
        for ds in self.sources.values():
            if ds["name"] == name:
                return ds["rows"]
        return {}


def _configure(db, key=API_KEY):
    set_setting(db, "mahizu_pilotage_api_key", key)


# ── Agrégats ────────────────────────────────────────────────────────────

def test_agregats_du_jour_avec_un_robot_web(db):
    _normal_day(db, D26)
    _normal_day(db, D27)
    _robot_night(db)
    _otp(db, D27 + timedelta(hours=10), outcome="pending", channel="pokou-sms", send_ok=False)
    _otp(db, D27 + timedelta(hours=11), outcome="pending", channel="verify-call")
    # Hors périmètre : compte de test, robot Business, membre de l'équipe.
    _user(db, D27 + timedelta(hours=3), is_test_account=True)
    _user(db, D27 + timedelta(hours=3), is_bot=True)
    _user(db, D27 + timedelta(hours=3), role=UserRole.SUPPORT)

    [row] = metrics.inscriptions_jour(db, [D27], NOW)
    assert row["date"] == "2026-12-27"
    assert row["inscriptions_web"] == 12
    assert row["inscriptions_app"] == 2
    assert row["comptes_actives"] == 2
    assert row["codes_demandes"] == 2 + 12 + 2
    assert row["codes_verifies"] == 14
    assert row["taux_verification"] == 87.5
    assert row["refus_web_sans_compte"] == 4
    assert row["refus_plafond_ip"] == 3
    # 4 adresses des refus web + l'adresse du plafond : 5 distinctes.
    assert row["ips_distinctes_refusees"] == 5
    assert row["sms_envoyes"] == 14 and row["sms_echoues"] == 1
    assert row["appels_code"] == 1
    # La cohorte 24 h est la veille (26 déc.) : 2 comptes, tous activés.
    assert row["cohorte_24h_date"] == "2026-12-26"
    assert row["cohorte_24h_inscriptions"] == 2 and row["comptes_non_actives_24h"] == 0
    assert row["alerte_non_actives"] == 0

    # Le lendemain, la cohorte du 27 déc. porte les 12 comptes du robot.
    [row28] = metrics.inscriptions_jour(db, [D27 + timedelta(days=1)], NOW + timedelta(days=1))
    assert row28["cohorte_24h_inscriptions"] == 14
    assert row28["comptes_non_actives_24h"] == 12
    assert row28["taux_non_actives_24h"] == round(1200 / 14, 1)
    assert row28["alerte_non_actives"] == 1


def test_agregats_par_heure_le_pic_du_robot(db):
    _normal_day(db, D26)
    _robot_night(db)
    hours = [D27 + timedelta(hours=h) for h in range(24)]
    rows = {r["datetime_heure"]: r for r in metrics.inscriptions_heure(db, hours, NOW)}
    robot = rows["2026-12-27 01:00:00"]
    assert robot["inscriptions_web"] == 12 and robot["inscriptions_app"] == 0
    assert robot["codes_demandes"] == 12
    assert robot["refus"] == 7 and robot["refus_plafond_ip"] == 3 and robot["refus_web_sans_compte"] == 4
    assert robot["inscriptions_moyenne_7j"] == 0.0
    assert robot["alerte_pic_inscriptions"] == 1
    calm = rows["2026-12-27 09:00:00"]
    assert calm["inscriptions_web"] == 0 and calm["alerte_pic_inscriptions"] == 0


def test_pic_exige_un_minimum_de_volume(db):
    # 3 inscriptions à 9 h contre 0,29 de moyenne : 10 fois plus, mais pas
    # plus de 5 — aucune alerte.
    for k in (1, 2):
        _user(db, D27 - timedelta(days=k) + timedelta(hours=9))
    for m in range(3):
        _user(db, D27 + timedelta(hours=9, minutes=m))
    [row] = metrics.inscriptions_heure(db, [D27 + timedelta(hours=9)], NOW)
    assert row["inscriptions_app"] == 3
    assert row["inscriptions_moyenne_7j"] == round(2 / 7, 2)
    assert row["alerte_pic_inscriptions"] == 0


def test_agregats_paiements(db):
    buyer = _user(db, D26)
    for provider, status, amount in [
        ("paygate", "CONFIRMED", 500), ("paygate", "FAILED", 500), ("paygate", "FAILED", 500),
        ("paydunya", "CONFIRMED", 5000), ("paydunya", "FAILED", 500), ("stripe", "PENDING", 1000),
        ("test", "CONFIRMED", 999),
    ]:
        db.add(MarketplacePayment(user_id=buyer.id, kind="VERIFICATION", amount=amount, currency="XOF",
                                  provider=provider, status=status, created_at=D27 + timedelta(hours=12)))
    db.commit()
    [row] = metrics.paiements_jour(db, [D27], NOW)
    assert row["paygate_crees"] == 3 and row["paygate_confirmes"] == 1 and row["paygate_echoues"] == 2
    assert row["paygate_montant_fcfa"] == 500
    assert row["paydunya_montant_fcfa"] == 5000
    assert row["stripe_crees"] == 1 and row["stripe_confirmes"] == 0
    assert row["total_crees"] == 6 and row["total_confirmes"] == 2 and row["total_echoues"] == 3
    assert row["montant_confirme_fcfa"] == 5500
    assert row["taux_echec"] == 60.0
    assert row["alerte_echec_paiements"] == 1  # 5 paiements terminés, 60 % d'échecs


def test_agregats_activite_et_twilio(db):
    alice, bob = _user(db, D26), _user(db, D26)
    alice.last_seen_at = D27 + timedelta(hours=20)
    db.add(DirectMessage(sender_id=alice.id, recipient_id=bob.id, content="chiffré",
                         created_at=D27 + timedelta(hours=8)))
    db.add(CallLog(caller_id=alice.id, room="r1", call_type="1:1", created_at=D27 + timedelta(hours=9)))
    db.add(Group(name="Famille", created_by=alice.id, created_at=D27 + timedelta(hours=10)))
    db.commit()
    history = {(D27 - timedelta(days=k)).strftime("%Y-%m-%d"): 40 for k in range(1, 8)}
    [row] = metrics.activite_jour(db, [D27], NOW, history=history)
    assert row["utilisateurs_actifs_jour"] == 1
    assert row["messages_envoyes"] == 1 and row["appels"] == 1 and row["nouveaux_groupes"] == 1
    assert row["statuts_publies"] == 0
    assert row["actifs_moyenne_7j"] == 40.0 and row["alerte_baisse_activite"] == 1
    # Un jour rattrapé : actifs et statuts inconnus, jamais d'alerte.
    [old] = metrics.activite_jour(db, [D27 - timedelta(days=5)], NOW, history=history)
    assert old["utilisateurs_actifs_jour"] is None and old["alerte_baisse_activite"] == 0

    costs = {(D27 - timedelta(days=k)).date(): {"sms": 0.5, "verify": 0.05, "total": 0.55} for k in range(1, 8)}
    costs[D27.date()] = {"sms": 42.59, "verify": 0.05, "total": 42.67}
    [tw] = metrics.twilio_jour(costs, [D27], NOW, balance=12.4)
    assert tw["cout_total_usd"] == 42.67 and tw["cout_moyenne_7j_usd"] == 0.55
    assert tw["solde_usd"] == 12.4
    assert tw["alerte_cout"] == 1 and tw["alerte_solde_bas"] == 1 and tw["alerte_solde_critique"] == 0
    # 2,50 $ contre 0,55 de moyenne : plus du double, mais sous 3 $ — rien.
    costs[D27.date()] = {"sms": 2.45, "verify": 0.05, "total": 2.5}
    [calm] = metrics.twilio_jour(costs, [D27], NOW, balance=30.89)
    assert calm["alerte_cout"] == 0 and calm["alerte_solde_bas"] == 0


# ── Envoi ───────────────────────────────────────────────────────────────

def test_aucune_donnee_personnelle_ne_part(db, monkeypatch):
    _normal_day(db, D26)
    _robot_night(db)
    _configure(db)
    monkeypatch.setattr(twilio_usage, "configured", lambda: True)
    monkeypatch.setattr(twilio_usage, "daily_costs", lambda start, end: {D27.date(): {"sms": 1, "verify": 0, "total": 1}})
    monkeypatch.setattr(twilio_usage, "balance_usd", lambda: 30.89)
    fake = FakeMahizu()
    result = push.push_due(db, NOW, api=fake)
    assert result["errors"] == []
    sent = json.dumps([csv_text for _, csv_text in fake.uploads]) + json.dumps([rows for _, rows in fake.appends])
    users = db.query(User).all()
    assert users
    for u in users:
        assert u.phone not in sent
        assert u.phone.lstrip("+") not in sent
    for forbidden in ("Kossi", "Mensah", "41.207", "102.64", "Mozilla", "robot", "+228"):
        assert forbidden not in sent, forbidden
    # Rien d'autre que l'identifiant de ligne et les colonnes déclarées.
    for ds_id, rows in fake.appends:
        name = fake.sources[ds_id]["name"]
        source = next(s for s in sources.SOURCES if name.startswith(s.name))
        for row in rows:
            assert set(row) == {"id", *source.columns}


def test_identifiants_stables_et_rattrapage_sans_doublon(db):
    _normal_day(db, D27)
    _configure(db)
    fake = FakeMahizu()
    first = push.push_due(db, NOW, api=fake)
    assert first["errors"] == []
    day = fake.rows_of("Pokou · Inscriptions et codes (jour)")
    assert "inscriptions-2026-12-27" in day and "inscriptions-2026-11-28" in day
    assert len(day) == 30  # rattrapage : les 30 derniers jours terminés
    hourly = fake.rows_of("Pokou · Inscriptions (heure) · 2027")
    assert "inscriptions-h-2026-12-28T01" in hourly
    assert len(hourly) == 24 * 30  # 28 nov. 2 h → 28 déc. 1 h (heure terminée + 2 min)
    assert set(fake.rows_of("Pokou · Paiements (jour)")) >= {"paiements-2026-12-27"}
    assert set(fake.rows_of("Pokou · Activité (jour)")) >= {"activite-2026-12-27"}
    calls = len(fake.appends)

    # Même instant : tout est déjà remis, rien ne repart.
    again = push.push_due(db, NOW, api=fake)
    assert again["rows"] == 0 and len(fake.appends) == calls

    # Registre perdu : tout repart, Mahizu reconnaît chaque identifiant.
    db.query(MahizuPilotageRow).delete()
    db.commit()
    before = {ds: len(v["rows"]) for ds, v in fake.sources.items()}
    lost = push.push_due(db, NOW, api=fake)
    assert lost["rows"] > 0
    assert all(s.get("inserted", 0) == 0 for s in lost["sources"].values() if isinstance(s, dict))
    assert {ds: len(v["rows"]) for ds, v in fake.sources.items()} == before

    # Une heure plus tard : une seule nouvelle ligne horaire.
    later = push.push_due(db, NOW + timedelta(hours=1), api=fake)
    assert later["sources"]["inscriptions_heure"]["rows"] == 1
    assert "inscriptions-h-2026-12-28T02" in fake.rows_of("Pokou · Inscriptions (heure) · 2027")


def test_sources_creees_une_seule_fois(db):
    _configure(db)
    fake = FakeMahizu()
    push.push_due(db, NOW, api=fake)
    names = sorted(name for name, _ in fake.uploads)
    assert names == sorted([
        "Pokou · Activité (jour)", "Pokou · Inscriptions (heure) · 2027", "Pokou · Inscriptions et codes (jour)",
        "Pokou · Paiements (jour)",
    ])
    # Le CSV de création : l'en-tête et une première ligne réelle (la plus récente).
    name, text = next(u for u in fake.uploads if u[0] == "Pokou · Inscriptions et codes (jour)")
    lines = text.strip().split("\n")
    assert lines[0].startswith("id,date,inscriptions_app,inscriptions_web,comptes_actives")
    assert len(lines) == 2 and lines[1].startswith("inscriptions-2026-12-27,2026-12-27,")
    ids = {s.key: db.query(SystemSetting.value).filter(SystemSetting.key == s.setting_key(s.slot(NOW))).scalar()
           for s in sources.SOURCES if s.key != "twilio_jour"}
    assert all(ids.values())

    push.push_due(db, NOW + timedelta(days=1), api=fake)
    assert len(fake.uploads) == 4

    # Identifiants mémorisés perdus : les sources sont retrouvées par leur nom.
    db.query(SystemSetting).filter(SystemSetting.key.like("mahizu_pilotage_ds_%")).delete(synchronize_session=False)
    db.commit()
    push.push_due(db, NOW + timedelta(days=2), api=fake)
    assert len(fake.uploads) == 4

    # Rotation annuelle de la source par heure : une nouvelle source datée.
    push.push_due(db, datetime(2028, 1, 1, 1, 30), api=fake)
    assert any(name == "Pokou · Inscriptions (heure) · 2028" for name, _ in fake.uploads)


def test_source_supprimee_chez_mahizu_est_recreee(db):
    _configure(db)
    fake = FakeMahizu()
    push.push_due(db, NOW, api=fake)
    ds_id = next(k for k, v in fake.sources.items() if v["name"] == "Pokou · Paiements (jour)")
    del fake.sources[ds_id]
    result = push.push_due(db, NOW + timedelta(days=1), api=fake)
    assert result["errors"] == []
    assert len(fake.rows_of("Pokou · Paiements (jour)")) == 30


def test_source_pleine_413(db):
    _configure(db)
    fake = FakeMahizu(capacity=100)
    result = push.push_due(db, NOW, api=fake)
    full = [e for e in result["errors"] if "pleine" in e["message"]]
    assert full and full[0]["source"] == "inscriptions_heure"
    state = push.read_state(db)
    assert "inscriptions_heure" in state["full"]
    assert any("pleine" in e["message"] for e in state["errors"])
    # Les autres sources sont parties quand même ; pas de « dernier succès ».
    assert len(fake.rows_of("Pokou · Paiements (jour)")) == 30
    assert state.get("last_success_at") is None


def test_429_attente_puis_nouvel_essai(monkeypatch):
    waits = []
    monkeypatch.setattr(mahizu, "sleep", waits.append)
    answers = iter([
        httpx.Response(429, headers={"Retry-After": "7"}, json={"detail": "Too many requests"}),
        httpx.Response(200, json={"items": [{"id": 1, "name": "x"}], "total": 1}),
    ])
    seen = []

    def handler(request):
        seen.append(request.headers.get("x-api-key"))
        return next(answers)

    api = mahizu.MahizuClient(API_KEY, transport=httpx.MockTransport(handler))
    assert api.list_datasources()["total"] == 1
    assert waits == [7.0] and seen == [API_KEY, API_KEY]

    waits.clear()
    always = mahizu.MahizuClient(API_KEY, transport=httpx.MockTransport(
        lambda r: httpx.Response(429, json={"detail": "slow down"})))
    with pytest.raises(mahizu.MahizuRateLimited):
        always.list_datasources()
    assert waits == [10.0, 10.0]


def test_la_cle_napparait_jamais_dans_les_journaux(monkeypatch, caplog):
    monkeypatch.setattr(mahizu, "sleep", lambda s: None)
    caplog.set_level(logging.DEBUG)
    statuses = iter([429, 401])
    api = mahizu.MahizuClient(API_KEY, transport=httpx.MockTransport(
        lambda r: httpx.Response(next(statuses), json={"detail": "Clé invalide"})))
    with pytest.raises(mahizu.MahizuUnauthorized) as err:
        api.list_datasources()
    assert API_KEY not in str(err.value)
    assert API_KEY not in caplog.text
    assert API_KEY not in repr(api)

    def boom(request):
        raise httpx.ConnectError("connexion refusée")

    with pytest.raises(mahizu.MahizuError) as down:
        mahizu.MahizuClient(API_KEY, transport=httpx.MockTransport(boom)).list_signals()
    assert API_KEY not in str(down.value)


def test_desactive_sans_cle(db, monkeypatch):
    fake = FakeMahizu()
    assert push.push_due(db, NOW, api=fake) == {"enabled": False, "sources": {}}
    assert fake.calls == 0
    from app.core.scheduler import Scheduler

    called = []
    monkeypatch.setattr(push, "run_locked", lambda *a, **k: called.append(1) or {})
    monkeypatch.setattr("app.services.mahizu_pilotage.config._console_values", lambda db: {})
    assert Scheduler()._push_mahizu_pilotage() == {"enabled": False}
    assert called == []


def test_panne_de_mahizu_journalisee_jamais_levee(db):
    _configure(db)
    fake = FakeMahizu()
    fake.fail = mahizu.MahizuError("Mahizu injoignable (ConnectTimeout)")
    result = push.push_due(db, NOW, api=fake)
    assert len(result["errors"]) == 4  # 4 sources (Twilio non configuré)
    state = push.read_state(db)
    assert state["last_attempt_at"] and not state.get("last_success_at")
    fake.fail = None
    assert push.push_due(db, NOW, api=fake)["errors"] == []
    assert push.read_state(db)["last_success_at"]


def test_cle_refusee_pause_dune_heure(db):
    _configure(db)
    fake = FakeMahizu()
    fake.fail = mahizu.MahizuUnauthorized("Clé Mahizu refusée (HTTP 401 : Invalid API key)", 401)
    push.push_due(db, NOW, api=fake)
    assert fake.calls == 1  # arrêt dès la première source
    assert "skipped" in push.push_due(db, NOW + timedelta(minutes=5), api=fake)
    assert fake.calls == 1
    fake.fail = None
    # « Envoyer maintenant » passe outre ; une nouvelle clé aussi.
    assert push.push_due(db, NOW + timedelta(minutes=6), api=fake, force=True)["errors"] == []
    assert API_KEY not in json.dumps(push.read_state(db))


# ── Planification ───────────────────────────────────────────────────────

def test_planification_des_envois():
    hourly, daily, tw = (sources.BY_KEY[k] for k in ("inscriptions_heure", "inscriptions_jour", "twilio_jour"))
    assert push.due_periods(hourly, datetime(2026, 12, 28, 14, 1))[-1] == datetime(2026, 12, 28, 12)
    assert push.due_periods(hourly, datetime(2026, 12, 28, 14, 2))[-1] == datetime(2026, 12, 28, 13)
    assert push.due_periods(daily, datetime(2026, 12, 28, 0, 14))[-1] == datetime(2026, 12, 26)
    assert push.due_periods(daily, datetime(2026, 12, 28, 0, 15))[-1] == datetime(2026, 12, 27)
    assert push.due_periods(tw, datetime(2026, 12, 28, 1, 59))[-1] == datetime(2026, 12, 26)
    assert push.due_periods(tw, datetime(2026, 12, 28, 2, 0))[-1] == datetime(2026, 12, 27)
    assert len(push.due_periods(daily, datetime(2026, 12, 28, 0, 15))) == 30
    # Rotation : décembre 2026 va dans la source 2027 (rattrapage compris).
    assert hourly.slot(datetime(2026, 12, 1)) == 2027
    assert hourly.slot(datetime(2027, 12, 31, 23)) == 2027
    assert hourly.slot(datetime(2028, 1, 1)) == 2028
    assert hourly.row_id(datetime(2026, 12, 27, 14)) == "inscriptions-h-2026-12-27T14"
    assert daily.row_id(datetime(2026, 12, 27)) == "inscriptions-2026-12-27"


def test_ordonnanceur_un_seul_envoi_a_la_fois(db, monkeypatch):
    from app.core import distributed_lock
    from app.core.scheduler import Scheduler

    _configure(db)
    assert "_mahizu_pilotage_loop" in Scheduler.start.__code__.co_names
    calls = []
    monkeypatch.setattr(push, "push_due", lambda session, now=None, force=False: calls.append(force) or {"rows": 0})
    monkeypatch.setattr("app.services.mahizu_pilotage.config._console_values",
                        lambda _db: {"mahizu_pilotage_api_key": API_KEY})
    monkeypatch.setattr("app.core.database.SessionLocal", TestingSessionLocal)
    assert Scheduler()._push_mahizu_pilotage() == {"rows": 0}
    assert calls == [False]
    # Verrou déjà tenu ailleurs : rien ne part.
    monkeypatch.setattr(distributed_lock, "acquire", lambda *a: False)
    assert push.run_locked("autre", db=db)["busy"] is True
    assert calls == [False]


# ── Webhook ─────────────────────────────────────────────────────────────

def _event(severity="HIGH", signal_id=912, title="Pic d'inscriptions web"):
    return {
        "event": "signal.created",
        "created_at": "2026-12-28T01:42:55.012345Z",
        "data": {
            "id": signal_id, "user_id": 7, "monitor_id": 14, "datasource_id": 42, "signal_type": "THRESHOLD",
            "severity": severity, "status": "NOTIFIED", "confidence": 0.93, "title": title,
            "description": "inscriptions_web = 12 (seuil : 0)", "created_at": "2026-12-28T01:42:55Z",
        },
    }


def _post(client, payload, signature="auto", secret=WEBHOOK_SECRET):
    body = json.dumps(payload, ensure_ascii=False, indent=2)  # pas la forme signée
    headers = {"Content-Type": "application/json"}
    if signature == "auto":
        headers["X-MAHIZU-Signature"] = signals.sign(payload, secret)
    elif signature is not None:
        headers["X-MAHIZU-Signature"] = signature
    return client.post("/api/v1/webhooks/mahizu", content=body.encode(), headers=headers)


def _admin(db, role=UserRole.ADMIN, email=None):
    _counter["n"] += 1
    user = User(phone=f"+22891{_counter['n']:06d}", email=email or f"equipe{_counter['n']}@pokou.app",
                full_name=f"Équipe {role.value}", is_active=True, role=role, terms_accepted_at=NOW)
    db.add(user)
    db.commit()
    return user


def test_webhook_signature_bonne_mauvaise_absente_et_rejeu(client, db):
    set_setting(db, "mahizu_pilotage_webhook_secret", WEBHOOK_SECRET)
    admin = _admin(db)
    plain = _user(db, D27)

    ok = _post(client, _event())
    assert ok.status_code == 200, ok.text
    assert ok.json()["status"] == "stored" and ok.json()["notified"] == 1
    row = db.query(MahizuSignal).one()
    assert (row.mahizu_id, row.severity, row.monitor_id, row.datasource_id) == ("912", "HIGH", "14", "42")
    assert row.title == "Pic d'inscriptions web" and row.mahizu_status == "NOTIFIED"
    assert row.received_via == "webhook" and row.notified_at is not None

    # L'équipe est prévenue (centre de notifications + push), pas les utilisateurs.
    notes = db.query(ServiceNotification).all()
    assert [n.user_id for n in notes] == [admin.id]
    assert notes[0].service == "pilotage" and "Haute" in notes[0].title
    assert db.query(ServiceNotification).filter(ServiceNotification.user_id == plain.id).count() == 0

    # Rejoué : rien de plus, personne n'est prévenu deux fois.
    again = _post(client, _event())
    assert again.status_code == 200 and again.json()["status"] == "duplicate"
    assert db.query(MahizuSignal).count() == 1
    assert db.query(ServiceNotification).count() == 1

    assert _post(client, _event(signal_id=913), signature="0" * 64).status_code == 401
    assert _post(client, _event(signal_id=914), signature=None).status_code == 401
    assert _post(client, _event(signal_id=915), secret="un-autre-secret").status_code == 401
    tampered = _event(signal_id=916)
    sig = signals.sign(tampered, WEBHOOK_SECRET)
    tampered["data"]["severity"] = "LOW"
    assert _post(client, tampered, signature=sig).status_code == 401
    assert db.query(MahizuSignal).count() == 1

    # Gravité basse : enregistrée, personne n'est dérangé.
    low = _post(client, _event(severity="LOW", signal_id=920))
    assert low.json()["status"] == "stored" and low.json()["notified"] == 0
    # Autre évènement : accusé, ignoré.
    fin = _post(client, {"event": "financial_entry.created", "created_at": "x", "data": {"id": 5}})
    assert fin.status_code == 200 and fin.json()["status"] == "ignored"


def test_webhook_sans_secret_configure_refuse(client):
    assert _post(client, _event()).status_code == 401


# ── Console ─────────────────────────────────────────────────────────────

def test_console_cle_masquee_champ_vide_conserve_audit_sans_valeur(client, db):
    admin = _admin(db)
    headers = console_bearer(TestingSessionLocal, admin.id)
    r = client.put("/api/v1/admin/pilotage/settings", headers=headers,
                   json={"api_key": API_KEY, "webhook_secret": WEBHOOK_SECRET})
    assert r.status_code == 200, r.text
    assert r.json()["fields"]["api_key"]["last4"] == "••••TKEY"
    assert r.json()["fields"]["api_key"]["source"] == "console"
    status = client.get("/api/v1/admin/pilotage/status", headers=headers)
    assert status.status_code == 200
    text = status.text
    assert API_KEY not in text and WEBHOOK_SECRET not in text
    assert status.json()["fields"]["webhook_secret"]["last4"] == "••••CRET"
    assert status.json()["webhook_url"] == "https://api.pokou.app/api/v1/webhooks/mahizu"
    assert len(status.json()["sources"]) >= 5

    # Champs vides : les valeurs restent.
    r = client.put("/api/v1/admin/pilotage/settings", headers=headers, json={"api_key": "", "webhook_secret": None})
    assert r.status_code == 200
    db.expire_all()
    assert db.query(SystemSetting.value).filter(SystemSetting.key == "mahizu_pilotage_api_key").scalar() == API_KEY
    assert db.query(SystemSetting.value).filter(
        SystemSetting.key == "mahizu_pilotage_webhook_secret").scalar() == WEBHOOK_SECRET

    audits = db.query(AuditLog).filter(AuditLog.action == "mahizu_pilotage_settings_update").all()
    assert len(audits) == 2
    dump = json.dumps([a.changes for a in audits])
    assert API_KEY not in dump and WEBHOOK_SECRET not in dump
    assert audits[0].changes == {"replaced": ["api_key", "webhook_secret"]}

    # Effacer la valeur de la console : retour à l'environnement (vide ici).
    r = client.put("/api/v1/admin/pilotage/settings", headers=headers, json={"clear": ["api_key"]})
    assert r.json()["fields"]["api_key"]["configured"] is False and r.json()["enabled"] is False


def test_console_droits(client, db):
    support = console_bearer(TestingSessionLocal, _admin(db, UserRole.SUPPORT).id)
    viewer = console_bearer(TestingSessionLocal, _admin(db, UserRole.VIEWER).id)
    admin = console_bearer(TestingSessionLocal, _admin(db, UserRole.ADMIN).id)
    for headers in (support, viewer):
        assert client.get("/api/v1/admin/pilotage/status", headers=headers).status_code == 403
        assert client.put("/api/v1/admin/pilotage/settings", headers=headers, json={}).status_code == 403
        assert client.post("/api/v1/admin/pilotage/test", headers=headers).status_code == 403
    assert client.get("/api/v1/admin/pilotage/status", headers=admin).json()["can_manage"] is True
    assert client.get("/api/v1/admin/pilotage/rules", headers=admin).status_code == 200
    # Une session de l'appli n'ouvre rien.
    assert client.get("/api/v1/admin/pilotage/status").status_code in (401, 403)


def test_console_tester_la_connexion(client, db, monkeypatch):
    admin = _admin(db)
    headers = console_bearer(TestingSessionLocal, admin.id)
    r = client.post("/api/v1/admin/pilotage/test", headers=headers)
    assert r.status_code == 200 and r.json()["ok"] is False  # pas de clé

    _configure(db)
    fake = FakeMahizu()
    fake.sources["41"] = {"name": "Pokou · Paiements (jour)", "rows": {}}
    fake.sources["42"] = {"name": "Ventes boutique", "rows": {}}
    monkeypatch.setattr(push.mahizu, "MahizuClient", lambda key, base: fake)
    import app.api.v1.admin.admin_pilotage as admin_pilotage
    monkeypatch.setattr(admin_pilotage.mahizu, "MahizuClient", lambda key, base: fake)
    r = client.post("/api/v1/admin/pilotage/test", headers=headers)
    assert r.status_code == 200 and r.json()["ok"] is True
    assert r.json()["total"] == 2 and r.json()["pokou_sources"] == 1

    # Clé refusée : 200 « ok: false » — jamais 401, qui déconnecterait la console.
    fake.fail = mahizu.MahizuUnauthorized("Clé Mahizu refusée (HTTP 401)", 401)
    r = client.post("/api/v1/admin/pilotage/test", headers=headers)
    assert r.status_code == 200 and r.json()["ok"] is False and "refusée" in r.json()["message"]
    assert db.query(AuditLog).filter(AuditLog.action == "mahizu_pilotage_connection_test").count() == 3


def test_console_envoyer_maintenant_alertes_et_relecture(client, db, monkeypatch):
    admin = _admin(db)
    headers = console_bearer(TestingSessionLocal, admin.id)
    assert client.post("/api/v1/admin/pilotage/push", headers=headers).status_code == 409  # pas de clé
    _configure(db)
    fake = FakeMahizu()
    monkeypatch.setattr(push.mahizu, "MahizuClient", lambda key, base: fake)
    import app.api.v1.admin.admin_pilotage as admin_pilotage
    monkeypatch.setattr(admin_pilotage.mahizu, "MahizuClient", lambda key, base: fake)

    r = client.post("/api/v1/admin/pilotage/push", headers=headers)
    assert r.status_code == 200, r.text
    assert r.json()["rows"] > 0 and r.json()["errors"] == []
    status = client.get("/api/v1/admin/pilotage/status", headers=headers).json()
    assert status["last_success_at"]
    hourly = next(s for s in status["sources"] if s["key"] == "inscriptions_heure" and s["current"])
    assert hourly["datasource_id"] and hourly["rows"] > 0 and hourly["remaining"] == 10000 - hourly["rows"]

    # Relecture : deux alertes manquées, dont une HAUTE récente.
    recent = (datetime.utcnow() - timedelta(minutes=10)).isoformat() + "Z"
    fake.signals = [_event("CRITICAL", 1001, "Solde Twilio critique")["data"] | {"created_at": recent},
                    _event("MEDIUM", 1002, "Échecs de paiement")["data"]]
    r = client.post("/api/v1/admin/pilotage/signals/replay", headers=headers)
    assert r.json() == {"ok": True, "fetched": 2, "new": 2, "notified": 1, "total": 2}
    assert client.post("/api/v1/admin/pilotage/signals/replay", headers=headers).json()["new"] == 0

    listing = client.get("/api/v1/admin/pilotage/signals?handled=false", headers=headers).json()
    assert listing["total"] == 2
    crit = client.get("/api/v1/admin/pilotage/signals?severity=CRITICAL", headers=headers).json()["items"]
    assert [s["title"] for s in crit] == ["Solde Twilio critique"]
    done = client.post(f"/api/v1/admin/pilotage/signals/{crit[0]['id']}/handle", headers=headers,
                       json={"note": "Compte rechargé"})
    assert done.status_code == 200 and done.json()["handled_at"] and done.json()["handled_by"]
    assert client.get("/api/v1/admin/pilotage/signals?handled=false", headers=headers).json()["total"] == 1
    assert client.get("/api/v1/admin/pilotage/signals?handled=true", headers=headers).json()["total"] == 1
