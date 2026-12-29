"""Chantier 28E : Djembé (billetterie) et Grocery (courses livrées), et
l'interrupteur de l'espace pharmacie sur tablette.

Interrupteurs fermés → invisibles et 404 ; règles d'argent de la CGV (F1,
F2, F3, D5) ; séquestre (retenu → libéré / remboursé) et versements tracés
depuis la console ; code de billet tournant ; contrôle des entrées en ligne
et hors ligne ; course Grocery d'un coursier Win Pokou.
"""
import re
from datetime import date, datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import (
    AppModule,
    AuditLog,
    CertifiedProApplication,
    Contact,
    CourierLedgerEntry,
    CourierProfile,
    DjembeCharge,
    DjembeOrder,
    DjembeShow,
    DjembeTicket,
    GroceryOrder,
    GroceryStore,
    MarketplacePayment,
    MediaAsset,
    SystemSetting,
    User,
    UserRole,
)
from app.services.auth import otp_service
from app.services.djembe import rules as djembe_rules
from app.services.grocery import rules as grocery_rules
from app.services.honam import rules as honam_rules
from app.services.marketplace.marketplace_monetization_service import confirm_payment
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_djembe_grocery.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def _override():
    db = Session()
    try:
        yield db
    finally:
        db.close()


SERVICE_SLUGS = ("djembe", "grocery", "pharmacie_tablette")


@pytest.fixture()
def client():
    Base.metadata.create_all(bind=engine)
    with Session() as db:
        for position, slug in enumerate(SERVICE_SLUGS):
            db.add(AppModule(slug=slug, name=slug, tagline="t", description="d", icon="extension",
                             category="SERVICE", is_enabled=False, position=900 + position))
        db.commit()
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _override
    with patch("app.services.notifications.inbox.send_push"):
        yield TestClient(app)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


@pytest.fixture(autouse=True)
def stub_mobile_money():
    from tests.paydunya_stub import simulated_paydunya

    with simulated_paydunya() as gateway:
        yield gateway


_PHONE = iter(range(100, 999))


def _signup(client):
    phone = f"+22890400{next(_PHONE)}"
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as mock_send:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", mock_send.call_args.args[2]).group(1)
    body = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code}).json()
    client.cookies.clear()
    return {"Authorization": f"Bearer {body['access_token']}"}, body["user"]["id"]


def _phone(user_id):
    with Session() as db:
        return db.get(User, user_id).phone


def _open(*slugs, enabled=True):
    with Session() as db:
        db.query(AppModule).filter(AppModule.slug.in_(slugs)).update({AppModule.is_enabled: enabled},
                                                                     synchronize_session=False)
        db.commit()


def _admin(role=UserRole.ADMIN):
    with Session() as db:
        u = User(phone=f"+2289079{next(_PHONE):04d}", full_name="Commercial", role=role, is_active=True)
        db.add(u)
        db.commit()
        return console_bearer(Session, u.id), u.id


def _contact(owner_id, other_id):
    with Session() as db:
        db.add(Contact(owner_user_id=owner_id, phone=db.get(User, other_id).phone, display_name="Proche",
                       contact_user_id=other_id))
        db.commit()


def _confirm(payment_id):
    with Session() as db:
        payment = db.get(MarketplacePayment, payment_id)
        confirm_payment(db, payment.provider_reference)


# ── Interrupteurs ────────────────────────────────────────────────────────


def test_services_fermes_par_defaut_invisibles_et_404(client):
    headers, _ = _signup(client)
    config = client.get("/api/v1/config/country", headers=headers).json()
    assert not {"djembe", "grocery", "pharmacie_tablette"} & set(config["modules"])
    for path in ("/api/v1/djembe/shows", "/api/v1/djembe/tickets", "/api/v1/djembe/organizer/me",
                 "/api/v1/grocery/stores", "/api/v1/grocery/store/me", "/api/v1/grocery/courier/rides"):
        assert client.get(path, headers=headers).status_code == 404, path

    # Ouverts par l'équipe : visibles au Togo (module du pays par défaut)…
    _open(*SERVICE_SLUGS)
    config = client.get("/api/v1/config/country", headers=headers).json()
    assert {"djembe", "grocery", "pharmacie_tablette"} <= set(config["modules"])
    assert client.get("/api/v1/djembe/shows", headers=headers).status_code == 200
    # … mais jamais dans la galerie des modules, ni activables un par un.
    gallery = client.get("/api/v1/modules", headers=headers).json()
    slugs = {m["slug"] for rayon in gallery.values() for m in rayon}
    assert not slugs & set(SERVICE_SLUGS)
    assert client.post("/api/v1/modules/djembe/activate", headers=headers).status_code == 404

    # Fermé dans le pays (console, Pays) : 404 malgré l'interrupteur.
    with Session() as db:
        db.add(SystemSetting(key="country.TG", value='{"modules": ["discussions", "honam"]}'))
        db.commit()
    assert client.get("/api/v1/djembe/shows", headers=headers).status_code == 404
    assert client.get("/api/v1/grocery/stores", headers=headers).status_code == 404
    config = client.get("/api/v1/config/country", headers=headers).json()
    assert "pharmacie_tablette" in config["modules"] and "djembe" not in config["modules"]


def test_console_pays_garde_un_service_ferme_par_l_equipe(client):
    admin, _ = _admin()
    country = client.get("/api/v1/admin/countries/TG", headers=admin).json()
    # La fiche du pays montre le choix du pays, pas l'interrupteur d'équipe.
    assert "djembe" in country["config"]["modules"] and "grocery" in country["modules_known"]


def test_mineur_refuse(client):
    _open("djembe", "grocery")
    headers, uid = _signup(client)
    with Session() as db:
        db.get(User, uid).birth_date = date.today().replace(year=date.today().year - 15)
        db.commit()
    assert client.get("/api/v1/djembe/shows", headers=headers).status_code == 403
    assert client.get("/api/v1/grocery/stores", headers=headers).status_code == 403


def test_console_permissions(client):
    viewer, _ = _admin(UserRole.VIEWER)
    assert client.get("/api/v1/admin/djembe/overview", headers=viewer).status_code == 403
    assert client.get("/api/v1/admin/grocery/overview", headers=viewer).status_code == 403
    admin, _ = _admin()
    overview = client.get("/api/v1/admin/djembe/overview", headers=admin).json()
    assert overview["module_enabled"] is False and overview["commission_rate"] == 0.08
    # Une session de l'application n'ouvre pas la console.
    headers, _ = _signup(client)
    assert client.get("/api/v1/admin/grocery/overview", headers=headers).status_code == 403


# ── Djembé ───────────────────────────────────────────────────────────────


def _organizer(client, admin):
    headers, uid = _signup(client)
    phone = _phone(uid)
    # Sans Pokou certifié Pro validé : refusé.
    assert client.post("/api/v1/admin/djembe/organizers", json={"phone": phone}, headers=admin).status_code == 422
    with Session() as db:
        db.add(CertifiedProApplication(user_id=uid, business_name="Lomé Live Démo", activity="Spectacles",
                                       city="Lomé", status="APPROVED", review_due_at=datetime.utcnow()))
        db.commit()
    opened = client.post("/api/v1/admin/djembe/organizers", json={"phone": phone, "payout_account": "Banque Démo •• 2207"},
                         headers=admin)
    assert opened.status_code == 201, opened.text
    assert opened.json()["name"] == "Lomé Live Démo"
    assert client.post("/api/v1/admin/djembe/organizers", json={"phone": phone}, headers=admin).status_code == 409
    return headers, uid


def _show(client, organizer, *, starts_in=timedelta(days=10), standard=5000, vip=15000):
    starts = datetime.utcnow() + starts_in
    response = client.post("/api/v1/djembe/organizer/shows", json={
        "title": "Nuit Afrobeat", "artist": "Collectif Agbadja", "category": "CONCERT", "city": "Lomé",
        "venue": "Esplanade de Bè", "starts_at": starts.isoformat(), "ends_at": (starts + timedelta(hours=6)).isoformat(),
        "categories": [{"name": "Standard", "price": standard, "capacity": 500},
                       {"name": "VIP", "price": vip, "capacity": 50}],
    }, headers=organizer)
    assert response.status_code == 201, response.text
    return response.json()


def _buy(client, buyer, show, quantity=2, **extra):
    category = show["categories"][0]["id"]
    response = client.post(f"/api/v1/djembe/shows/{show['id']}/orders",
                           json={"category_id": category, "quantity": quantity, **extra}, headers=buyer)
    assert response.status_code == 201, response.text
    body = response.json()
    if body["payment"]:
        assert body["order"]["status"] == "PENDING"
        _confirm(body["payment"]["payment_id"])
    return body


def test_djembe_achat_sequestre_code_tournant_et_versement(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer)
    buyer, buyer_id = _signup(client)
    listed = client.get("/api/v1/djembe/shows", headers=buyer).json()
    assert listed["items"][0]["min_price"] == 5000 and listed["items"][0]["organizer"]["certified_pro"]

    body = _buy(client, buyer, show)
    # Prix affiché = prix payé (DJB-01) : 2 × 5 000, sans frais en plus.
    assert body["payment"]["amount"] == 10000
    with Session() as db:
        order = db.get(DjembeOrder, body["order"]["id"])
        assert (order.status, order.escrow, order.commission, order.payment_fee) == ("PAID", "HELD", 800, 200)
    tickets = client.get("/api/v1/djembe/tickets", headers=buyer).json()["items"]
    assert [t["seq"] for t in tickets] == [1, 2] and all(t["secret"] for t in tickets)
    assert tickets[0]["count"] == 2 and tickets[0]["window_seconds"] == 30

    # Contrôle en ligne : le code de la fenêtre en cours passe, une fois.
    now = datetime.utcnow()
    code = djembe_rules.ticket_code(tickets[0]["secret"], tickets[0]["id"], now)
    check = client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/check", json={"code": code, "gate": "Porte 1"},
                        headers=organizer).json()
    assert check["result"] == "VALID" and check["category"] == "Standard"
    again = client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/check", json={"code": code, "gate": "Porte 2"},
                        headers=organizer).json()
    assert again["result"] == "ALREADY_USED" and again["used_gate"] == "Porte 1"
    # Une capture d'il y a deux minutes ne passe pas.
    stale = djembe_rules.ticket_code(tickets[1]["secret"], tickets[1]["id"], now - timedelta(minutes=2))
    assert client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/check", json={"code": stale},
                       headers=organizer).json()["result"] == "INVALID"
    # Un autre organisateur ne contrôle pas ce spectacle.
    other, _ = _organizer(client, admin)
    assert client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/check", json={"code": code},
                       headers=other).status_code == 404

    # Ventes vues par l'organisateur (DJE-5).
    sales = client.get(f"/api/v1/djembe/organizer/shows/{show['id']}", headers=organizer).json()["sales"]
    assert (sales["sold"], sales["gross"], sales["commission"], sales["payment_fees"], sales["net"]) == (2, 10000, 800, 200, 9000)

    # Versement : pas avant 48 h après la fin.
    assert client.post(f"/api/v1/admin/djembe/shows/{show['id']}/payout", json={"reference": "VIR-1"},
                       headers=admin).status_code == 409
    with Session() as db:
        s = db.get(DjembeShow, show["id"])
        s.starts_at = datetime.utcnow() - timedelta(days=3)
        s.ends_at = datetime.utcnow() - timedelta(days=3) + timedelta(hours=6)
        db.commit()
    due = client.get("/api/v1/admin/djembe/payouts/due", headers=admin).json()["items"]
    assert due[0]["net"] == 9000
    paid = client.post(f"/api/v1/admin/djembe/shows/{show['id']}/payout", json={"reference": "VIR-1"}, headers=admin).json()
    assert paid["net"] == 9000
    with Session() as db:
        assert db.get(DjembeOrder, body["order"]["id"]).escrow == "RELEASED"
        assert db.query(AuditLog).filter(AuditLog.action == "djembe_payout").count() == 1
    assert client.post(f"/api/v1/admin/djembe/shows/{show['id']}/payout", json={"reference": "VIR-2"},
                       headers=admin).status_code == 409


def test_djembe_offrir_et_donner_un_billet(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer)
    buyer, buyer_id = _signup(client)
    friend, friend_id = _signup(client)
    stranger, stranger_id = _signup(client)
    # Offrir à quelqu'un qui n'est pas un contact : refusé.
    category = show["categories"][0]["id"]
    assert client.post(f"/api/v1/djembe/shows/{show['id']}/orders", json={
        "category_id": category, "quantity": 1, "beneficiary_user_id": friend_id}, headers=buyer).status_code == 422
    _contact(buyer_id, friend_id)
    _buy(client, buyer, show, quantity=1, beneficiary_user_id=friend_id)
    assert client.get("/api/v1/djembe/tickets", headers=buyer).json()["items"] == []
    assert len(client.get("/api/v1/djembe/tickets", headers=friend).json()["items"]) == 1

    # Le 2e billet donné à un contact : le secret change.
    _buy(client, buyer, show, quantity=2)
    second = client.get("/api/v1/djembe/tickets", headers=buyer).json()["items"][1]
    assert client.post(f"/api/v1/djembe/tickets/{second['id']}/give", json={"user_id": stranger_id},
                       headers=buyer).status_code == 422
    given = client.post(f"/api/v1/djembe/tickets/{second['id']}/give", json={"user_id": friend_id}, headers=buyer)
    assert given.status_code == 200 and "secret" not in given.json()
    friend_tickets = client.get("/api/v1/djembe/tickets", headers=friend).json()["items"]
    moved = next(t for t in friend_tickets if t["id"] == second["id"])
    assert moved["secret"] != second["secret"] and moved["given"]
    # L'ancien code (ancien secret) ne passe plus.
    old = djembe_rules.ticket_code(second["secret"], second["id"], datetime.utcnow())
    assert client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/check", json={"code": old},
                       headers=organizer).json()["result"] == "INVALID"


def test_djembe_gratuit_sur_reservation_sans_commission(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer, standard=0, vip=0)
    assert show["free"] is True
    buyer, _ = _signup(client)
    body = _buy(client, buyer, show, quantity=2)
    assert body["payment"] is None and body["order"]["status"] == "PAID" and body["order"]["escrow"] == "NONE"
    with Session() as db:
        assert db.get(DjembeOrder, body["order"]["id"]).commission == 0


def test_djembe_annulation_dette_et_autorites(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer)
    buyer, _ = _signup(client)
    body = _buy(client, buyer, show, quantity=2)
    cancelled = client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/cancel", json={"reason": "Artiste malade"},
                            headers=organizer).json()
    # 8 % de 10 000 + 2 % de frais de remboursement.
    assert cancelled["status"] == "CANCELLED" and cancelled["amount_owed"] == 1000
    with Session() as db:
        order = db.get(DjembeOrder, body["order"]["id"])
        assert (order.status, order.escrow) == ("REFUNDED", "REFUND_PENDING")
        assert {t.status for t in db.query(DjembeTicket)} == {"CANCELLED"}
    # Pas de nouvelle billetterie tant que c'est dû (F2).
    starts = (datetime.utcnow() + timedelta(days=20)).isoformat()
    blocked = client.post("/api/v1/djembe/organizer/shows", json={
        "title": "Autre", "city": "Lomé", "venue": "Salle", "starts_at": starts,
        "categories": [{"name": "Standard", "price": 1000, "capacity": 10}]}, headers=organizer)
    assert blocked.status_code == 403

    # Remboursement tracé depuis la console.
    refunds = client.get("/api/v1/admin/djembe/refunds", headers=admin).json()["items"]
    assert refunds[0]["amount"] == 10000
    done = client.post(f"/api/v1/admin/djembe/orders/{body['order']['id']}/refund", json={"reference": "RB-1"}, headers=admin)
    assert done.status_code == 200 and done.json()["status"] == "REFUNDED"

    # Annulation imposée par les autorités : la commission tombe.
    client.post(f"/api/v1/admin/djembe/shows/{show['id']}/authorities", json={"note": "Arrêté préfectoral"}, headers=admin)
    with Session() as db:
        charges = {c.kind: c.status for c in db.query(DjembeCharge)}
    assert charges == {"COMMISSION": "WAIVED", "REFUND_FEES": "OPEN"}
    me = client.get("/api/v1/djembe/organizer/me", headers=organizer).json()["organizer"]
    assert me["amount_owed"] == 200 and not me["can_open_box_office"]
    charge_id = next(c["id"] for c in client.get("/api/v1/admin/djembe/charges", headers=admin).json()["items"]
                     if c["status"] == "OPEN")
    client.post(f"/api/v1/admin/djembe/charges/{charge_id}/settle", json={"note": "Facture réglée"}, headers=admin)
    assert client.get("/api/v1/djembe/organizer/me", headers=organizer).json()["organizer"]["can_open_box_office"]


def test_djembe_dette_retiree_du_versement_suivant(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    first = _show(client, organizer)
    second = _show(client, organizer, starts_in=timedelta(days=12))
    buyer, _ = _signup(client)
    _buy(client, buyer, first, quantity=2)
    _buy(client, buyer, second, quantity=2)
    client.post(f"/api/v1/djembe/organizer/shows/{first['id']}/cancel", json={"reason": "Salle indisponible"}, headers=organizer)
    with Session() as db:
        s = db.get(DjembeShow, second["id"])
        s.starts_at = datetime.utcnow() - timedelta(days=3)
        s.ends_at = s.starts_at + timedelta(hours=4)
        db.commit()
    paid = client.post(f"/api/v1/admin/djembe/shows/{second['id']}/payout", json={"reference": "VIR-9"}, headers=admin).json()
    assert paid["deductions"] == 1000 and paid["net"] == 9000 - 1000
    assert client.get("/api/v1/djembe/organizer/me", headers=organizer).json()["organizer"]["amount_owed"] == 0


def test_djembe_report_et_remboursement_jusqua_7_jours(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer)
    buyer, _ = _signup(client)
    a = _buy(client, buyer, show, quantity=1)["order"]["id"]
    b = _buy(client, buyer, show, quantity=1)["order"]["id"]
    # Pas de remboursement à la demande sans report.
    assert client.post(f"/api/v1/djembe/orders/{a}/refund", headers=buyer).status_code == 409
    new_date = datetime.utcnow() + timedelta(days=30)
    postponed = client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/postpone",
                            json={"starts_at": new_date.isoformat()}, headers=organizer).json()
    assert postponed["status"] == "POSTPONED" and postponed["postponed_from"]
    refunded = client.post(f"/api/v1/djembe/orders/{a}/refund", headers=buyer)
    assert refunded.status_code == 200 and refunded.json()["escrow"] == "REFUND_PENDING"
    # À moins de 7 jours de la nouvelle date : trop tard.
    with Session() as db:
        db.get(DjembeShow, show["id"]).starts_at = datetime.utcnow() + timedelta(days=5)
        db.commit()
    assert client.post(f"/api/v1/djembe/orders/{b}/refund", headers=buyer).status_code == 409


def test_djembe_controle_hors_ligne(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    show = _show(client, organizer, starts_in=timedelta(hours=3))
    buyer, _ = _signup(client)
    _buy(client, buyer, show, quantity=1)
    control = client.get(f"/api/v1/djembe/organizer/shows/{show['id']}/control-list", headers=organizer).json()
    ticket = control["items"][0]
    assert ticket["secret"] and control["window_seconds"] == 30
    # Le même billet visé à deux portes hors ligne : la première entrée gagne.
    t0 = datetime.utcnow()
    synced = client.post(f"/api/v1/djembe/organizer/shows/{show['id']}/entries/sync", json={"entries": [
        {"ticket_id": ticket["ticket_id"], "scanned_at": (t0 + timedelta(seconds=40)).isoformat(), "gate": "Porte 2"},
        {"ticket_id": ticket["ticket_id"], "scanned_at": t0.isoformat(), "gate": "Porte 1"},
    ]}, headers=organizer).json()["items"]
    assert [r["result"] for r in synced] == ["VALID", "ALREADY_USED"] and synced[1]["used_gate"] == "Porte 1"
    entries = client.get(f"/api/v1/djembe/organizer/shows/{show['id']}/entries", headers=organizer).json()
    assert (entries["entered"], entries["sold"]) == (1, 1)
    # La liste ne se charge pas une semaine avant.
    later = _show(client, organizer, starts_in=timedelta(days=7))
    assert client.get(f"/api/v1/djembe/organizer/shows/{later['id']}/control-list", headers=organizer).status_code == 409


def test_djembe_regles_code():
    secret = djembe_rules.new_secret()
    now = datetime.utcnow()
    code = djembe_rules.ticket_code(secret, 42, now)
    parsed = djembe_rules.parse_code(code)
    assert parsed.ticket_id == 42
    assert djembe_rules.code_matches(secret, parsed, now + timedelta(seconds=30))
    assert not djembe_rules.code_matches(secret, parsed, now + timedelta(seconds=95))
    assert not djembe_rules.code_matches(djembe_rules.new_secret(), parsed, now)
    assert djembe_rules.parse_code("pas un code") is None
    assert djembe_rules.commission_for(2_080_000) == 166_400
    # Le même vecteur que le test de l'application (djembe_code_test.dart) :
    # le téléphone et le serveur calculent le même code, en UTC.
    assert djembe_rules.otp("ab" * 32, 42, 1000) == "d25bb8be68b9"
    assert djembe_rules.window_at(datetime(1970, 1, 1, 8, 20)) == 1000


def test_djembe_places_limitees(client):
    _open("djembe")
    admin, _ = _admin()
    organizer, _ = _organizer(client, admin)
    starts = datetime.utcnow() + timedelta(days=3)
    show = client.post("/api/v1/djembe/organizer/shows", json={
        "title": "Petit comité", "city": "Lomé", "venue": "Salle", "starts_at": starts.isoformat(),
        "categories": [{"name": "Standard", "price": 1000, "capacity": 2}]}, headers=organizer).json()
    buyer, _ = _signup(client)
    _buy(client, buyer, show, quantity=2)
    assert client.post(f"/api/v1/djembe/shows/{show['id']}/orders",
                       json={"category_id": show["categories"][0]["id"], "quantity": 1}, headers=buyer).status_code == 409


# ── Grocery ──────────────────────────────────────────────────────────────


def _store(client, admin, **extra):
    owner, owner_id = _signup(client)
    response = client.post("/api/v1/admin/grocery/stores", json={
        "phone": _phone(owner_id), "name": "Supermarché Démo", "city": "Lomé", "area": "Tokoin",
        "address": "Tokoin, Lomé", "latitude": 6.14, "longitude": 1.21, "payout_account": "Banque Démo •• 2207", **extra,
    }, headers=admin)
    assert response.status_code == 201, response.text
    return owner, owner_id, response.json()["id"]


def _moto_courier(client, transport="MOTO"):
    headers, uid = _signup(client)
    with Session() as db:
        courier = CourierProfile(user_id=uid, country="TG", status="PENDING", transport=transport,
                                 wallet_phone="+22890777777", available=True)
        db.add(courier)
        db.flush()
        honam_rules.start_trial(db, courier)
        db.commit()
    return headers, uid


ITEMS = [
    {"name": "Riz parfumé", "detail": "5 kg", "price": 6500},
    {"name": "Huile végétale", "detail": "1 L × 2", "price": 3200},
    {"name": "Lait en poudre Démo", "detail": "400 g", "price": 3100, "status": "EQUIVALENT"},
    {"name": "Sucre en morceaux", "detail": "1 kg", "price": 1100},
    {"name": "Spaghetti", "detail": "500 g × 4", "price": 1800},
    {"name": "Tomate concentrée", "price": 0, "status": "MISSING"},
]


def _answered(client, admin):
    owner, owner_id, store_id = _store(client, admin)
    buyer, buyer_id = _signup(client)
    mom, mom_id = _signup(client)
    _contact(buyer_id, mom_id)
    sent = client.post("/api/v1/grocery/orders", json={
        "store_id": store_id, "list_text": "Riz parfumé 5 kg\nHuile végétale 1 L × 2", "deliver_to": "CONTACT",
        "recipient_user_id": mom_id, "delivery_address": "Tokoin, près du marché", "delivery_latitude": 6.15,
        "delivery_longitude": 1.215, "slot_label": "Aujourd'hui, 17 h à 18 h",
    }, headers=buyer)
    assert sent.status_code == 201, sent.text
    oid = sent.json()["id"]
    assert client.get("/api/v1/grocery/store/orders", headers=owner).json()["new"][0]["id"] == oid
    answer = client.post(f"/api/v1/grocery/store/orders/{oid}/answer", json={"items": ITEMS, "weight_kg": 10.5},
                         headers=owner)
    assert answer.status_code == 200, answer.text
    return owner, store_id, buyer, mom, oid


def test_grocery_parcours_complet_sequestre_et_versement(client):
    _open("grocery")
    admin, _ = _admin()
    owner, store_id, buyer, mom, oid = _answered(client, admin)
    order = client.get(f"/api/v1/grocery/orders/{oid}", headers=buyer).json()
    # Maquette Grocery 3 et 4 : 15 700 + course 1 000 + panier > 10 kg 500 + frais 200.
    assert (order["groceries_total"], order["delivery_price"], order["heavy_supplement"], order["service_fee"],
            order["total"]) == (15700, 1000, 500, 200, 17400)
    assert order["vehicle"] == "MOTO_BOX" and order["status"] == "ANSWERED"
    paid = client.post(f"/api/v1/grocery/orders/{oid}/pay", json={"method": "mobile_money"}, headers=buyer).json()
    assert paid["payment"]["amount"] == 17400
    _confirm(paid["payment"]["payment_id"])
    order = client.get(f"/api/v1/grocery/orders/{oid}", headers=buyer).json()
    assert order["status"] == "PAID" and order["escrow"] == "HELD" and len(order["delivery_code"]) == 6
    # Le destinataire a le code ; le magasin, non.
    assert client.get(f"/api/v1/grocery/orders/{oid}", headers=mom).json()["delivery_code"] == order["delivery_code"]
    assert "delivery_code" not in client.get("/api/v1/grocery/store/orders", headers=owner).json()["to_deliver"][0]

    # Un coursier à vélo ne voit pas un panier de plus de 10 kg ; à moto, oui.
    bike, _ = _moto_courier(client, "VELO")
    moto, moto_id = _moto_courier(client, "MOTO")
    client.post(f"/api/v1/grocery/store/orders/{oid}/ready", headers=owner)
    assert client.get("/api/v1/grocery/courier/rides", headers=bike).json()["available"] == []
    ride = client.get("/api/v1/grocery/courier/rides", headers=moto).json()["available"][0]
    assert ride["courier_amount"] == 1500 and ride["answer_items"] == [] and "delivery_code" not in ride
    assert client.post(f"/api/v1/grocery/courier/rides/{oid}/accept", headers=bike).status_code == 409
    assert client.post(f"/api/v1/grocery/courier/rides/{oid}/accept", headers=moto).status_code == 200
    client.post(f"/api/v1/grocery/courier/rides/{oid}/pickup", headers=moto)
    wrong = "111111" if order["delivery_code"] != "111111" else "222222"
    assert client.post(f"/api/v1/grocery/courier/rides/{oid}/deliver", json={"code": wrong}, headers=moto).status_code == 422
    done = client.post(f"/api/v1/grocery/courier/rides/{oid}/deliver", json={"code": order["delivery_code"]}, headers=moto)
    assert done.status_code == 200 and done.json()["status"] == "DELIVERED"
    with Session() as db:
        o = db.get(GroceryOrder, oid)
        assert (o.courier_payout_status, o.store_fee, o.payment_fee) == ("DUE", 0, 314)
        ride_line = db.query(CourierLedgerEntry).filter(CourierLedgerEntry.grocery_order_id == oid).one()
        assert ride_line.rides == -1 and ride_line.kind == "RIDE"

    # Course due au coursier, tracée depuis la console.
    due = client.get("/api/v1/admin/grocery/courier-payouts", headers=admin).json()["items"]
    assert due[0]["amount"] == 1500
    client.post(f"/api/v1/admin/grocery/orders/{oid}/courier-paid", json={"reference": "MM-1"}, headers=admin)

    # Versement du soir du magasin : ventes − forfait (2 mois offerts) − frais.
    today = date.today().isoformat()
    statement = client.get(f"/api/v1/grocery/store/payouts/{today}", headers=owner).json()
    assert (statement["sales_total"], statement["pokou_fees"], statement["payment_fees"], statement["net"]) == (15700, 0, 314, 15386)
    csv = client.get(f"/api/v1/grocery/store/payouts/{today}/statement.csv", headers=owner)
    assert csv.status_code == 200 and "GRC-" in csv.text
    proposals = client.get("/api/v1/admin/grocery/payouts/due", headers=admin).json()["items"]
    assert proposals[0]["net"] == 15386
    payout = client.post("/api/v1/admin/grocery/payouts", json={"store_id": store_id, "day": today, "reference": "VIR-S1"},
                         headers=admin).json()
    assert payout["net"] == 15386
    with Session() as db:
        assert db.get(GroceryOrder, oid).escrow == "RELEASED"
    assert client.post("/api/v1/admin/grocery/payouts", json={"store_id": store_id, "day": today, "reference": "x2"},
                       headers=admin).status_code == 409


def test_grocery_forfait_apres_deux_mois(client):
    _open("grocery")
    admin, _ = _admin()
    owner, store_id, buyer, _, oid = _answered(client, admin)
    with Session() as db:
        db.get(GroceryStore, store_id).free_until = datetime.utcnow() - timedelta(days=1)
        db.commit()
    paid = client.post(f"/api/v1/grocery/orders/{oid}/pay", json={"method": "mobile_money"}, headers=buyer).json()
    _confirm(paid["payment"]["payment_id"])
    code = client.get(f"/api/v1/grocery/orders/{oid}", headers=buyer).json()["delivery_code"]
    client.post(f"/api/v1/grocery/store/orders/{oid}/ready", headers=owner)
    moto, _ = _moto_courier(client)
    client.post(f"/api/v1/grocery/courier/rides/{oid}/accept", headers=moto)
    client.post(f"/api/v1/grocery/courier/rides/{oid}/pickup", headers=moto)
    client.post(f"/api/v1/grocery/courier/rides/{oid}/deliver", json={"code": code}, headers=moto)
    statement = client.get(f"/api/v1/grocery/store/payouts/{date.today().isoformat()}", headers=owner).json()
    assert statement["pokou_fees"] == 200 and statement["net"] == 15700 - 200 - 314


def test_grocery_reponse_expiree_et_livraison_ratee(client):
    _open("grocery")
    admin, _ = _admin()
    owner, _, buyer, _, oid = _answered(client, admin)
    with Session() as db:
        db.get(GroceryOrder, oid).answer_expires_at = datetime.utcnow() - timedelta(minutes=1)
        db.commit()
    assert client.post(f"/api/v1/grocery/orders/{oid}/pay", json={}, headers=buyer).status_code == 409
    assert client.get(f"/api/v1/grocery/orders/{oid}", headers=buyer).json()["status"] == "EXPIRED"
    # Le magasin peut répondre à nouveau, pour une nouvelle heure.
    client.post(f"/api/v1/grocery/store/orders/{oid}/answer", json={"items": ITEMS, "weight_kg": 8}, headers=owner)
    order = client.get(f"/api/v1/grocery/orders/{oid}", headers=buyer).json()
    assert order["heavy_supplement"] == 0 and order["total"] == 15700 + 1000 + 200
    paid = client.post(f"/api/v1/grocery/orders/{oid}/pay", json={}, headers=buyer).json()
    _confirm(paid["payment"]["payment_id"])
    client.post(f"/api/v1/grocery/store/orders/{oid}/ready", headers=owner)
    moto, _ = _moto_courier(client)
    client.post(f"/api/v1/grocery/courier/rides/{oid}/accept", headers=moto)
    failed = client.post(f"/api/v1/grocery/courier/rides/{oid}/fail", json={"reason": "Destinataire absent"}, headers=moto)
    assert failed.json()["status"] == "FAILED" and failed.json()["escrow"] == "REFUND_PENDING"
    with Session() as db:
        assert db.query(CourierLedgerEntry).filter(CourierLedgerEntry.grocery_order_id == oid).count() == 0
    refund = client.post(f"/api/v1/admin/grocery/orders/{oid}/refund", json={"reference": "RB-G1"}, headers=admin)
    assert refund.json()["escrow"] == "REFUNDED"


def test_grocery_liste_photo_visible_du_seul_magasin(client):
    _open("grocery")
    admin, _ = _admin()
    owner, _, store_id = _store(client, admin)
    other_owner, _, _ = _store(client, admin)
    buyer, buyer_id = _signup(client)
    with Session() as db:
        media = MediaAsset(uploader_id=buyer_id, storage_path="liste.jpg", mime_type="image/jpeg", size_bytes=10)
        db.add(media)
        db.commit()
        media_id = media.id
    sent = client.post("/api/v1/grocery/orders", json={"store_id": store_id, "list_photo_media_id": media_id,
                                                       "delivery_address": "Bè, Lomé"}, headers=buyer)
    assert sent.status_code == 201, sent.text
    from app.api.v1.media.media import _can_access
    with Session() as db:
        asset = db.get(MediaAsset, media_id)
        owner_id = db.query(GroceryStore).filter(GroceryStore.id == store_id).one().owner_id
        others = [s.owner_id for s in db.query(GroceryStore).filter(GroceryStore.id != store_id)]
        assert _can_access(db, asset, owner_id) and not _can_access(db, asset, others[0])
    # Une liste vide est refusée ; la pièce d'un autre aussi.
    assert client.post("/api/v1/grocery/orders", json={"store_id": store_id, "delivery_address": "Bè, Lomé"},
                       headers=buyer).status_code == 422
    assert client.post("/api/v1/grocery/orders", json={"store_id": store_id, "list_photo_media_id": media_id,
                                                       "delivery_address": "Bè, Lomé"}, headers=owner).status_code == 422


def test_grocery_regles_prix():
    assert grocery_rules.delivery_price("TG", 3) == (1000, 1)
    assert grocery_rules.delivery_price("TG", 7) == (1500, 1)
    assert grocery_rules.delivery_price("TG", 12) == (2000, 2)
    assert grocery_rules.delivery_price("CI", 4) == (1500, 1)
    assert grocery_rules.heavy_supplement("TG", 10) == 0
    assert grocery_rules.heavy_supplement("TG", 10.5) == 500
    assert grocery_rules.heavy_supplement("TG", 26) == 1000
    assert grocery_rules.heavy_supplement("CI", 12) == 750
    assert grocery_rules.heavy_supplement("CI", 30) == 1500
    assert grocery_rules.vehicle_for(30) == "CAR"
    assert not grocery_rules.courier_fits("CAR", "MOTO") and grocery_rules.courier_fits("CAR", "AUTO")
    assert grocery_rules.courier_fits("MOTO_BOX", "MOTO") and not grocery_rules.courier_fits("MOTO_BOX", "VELO")
    assert grocery_rules.add_months(datetime(2026, 12, 31), 2) == datetime(2027, 2, 28)
