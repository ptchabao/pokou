"""Honam Livraison (chantier 28C, migration 0066) : colis entre deux
personnes, achat Assimé livré, Win Pokou pour trois services.

Couvre : l'interrupteur (module de l'équipe ET pays, 404 et invisible
quand c'est fermé), les tranches et les frais (cahier 11.14, CGV A2, B5,
D5), le séquestre (retenu → libéré au code / remboursé), les versements à
déclencher depuis la console, les refus et l'absence du destinataire
(WIN-03, WIN-04), les défauts comptés toutes courses confondues (WIN-05),
la proposition au plus proche d'abord, et la non-régression d'Honam
Pharmacie.
"""
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from fastapi import Response
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.api.v1.auth.auth import _issue_session
from app.core.database import Base, get_db
from app.main import app
from app.models import (
    AppModule,
    AssimeMessage,
    AssimeThread,
    AuditLog,
    CourierDefault,
    CourierLedgerEntry,
    CourierProfile,
    LivraisonIncident,
    LivraisonPayout,
    LivraisonShipment,
    MarketplacePayment,
    MarketplaceProduct,
    SystemSetting,
    User,
    UserRole,
)
from app.services.honam import rules as honam_rules
from app.services.livraison import rules
from app.services.marketplace.marketplace_monetization_service import confirm_payment
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_livraison.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)
API = "/api/v1/honam/livraison"
TG_MODULES = '{"modules": ["discussions", "kory", "honam", "assime", "honam_livraison"]}'

# Bè (retrait) et Hédzranawoé (≈ 3,4 km) à Lomé.
BE = (6.1300, 1.2200)
NEAR = (6.1580, 1.2340)
MID = (6.2000, 1.2400)      # ≈ 8 km
FAR = (6.2300, 1.2600)      # ≈ 12 km


def _db():
    db = Session()
    try:
        yield db
    finally:
        db.close()


def _make_client(*, module_on=True, country_modules=TG_MODULES):
    Base.metadata.create_all(bind=engine)
    with Session() as db:
        db.add(AppModule(slug="honam_livraison", name="Honam Livraison", tagline="t", description="d",
                         category="SERVICE", is_enabled=module_on))
        db.add(SystemSetting(key="country.TG", value=country_modules))
        db.commit()
    app.dependency_overrides[get_db] = _db
    return TestClient(app)


@pytest.fixture
def client():
    previous = app.dependency_overrides.get(get_db)
    with patch("app.services.notifications.inbox.send_push"):
        yield _make_client()
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


@pytest.fixture
def closed_client():
    previous = app.dependency_overrides.get(get_db)
    with patch("app.services.notifications.inbox.send_push"):
        yield _make_client(module_on=False)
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


_n = [0]


def _user(name="Afi Koffi", phone=None, role=UserRole.USER):
    _n[0] += 1
    with Session() as db:
        u = User(phone=phone or f"+2289071{_n[0]:04d}", full_name=f"{name}", role=role, is_active=True,
                 email=f"u{_n[0]}@test.pokou")
        db.add(u)
        db.commit()
        if role != UserRole.USER:
            return console_bearer(Session, u.id), u.id
        access, _, _ = _issue_session(db, Response(), u)
        return {"Authorization": f"Bearer {access}"}, u.id


def _courier(name="Kodjo Amegah", at=BE, transport="MOTO", rides=None):
    headers, uid = _user(name)
    with Session() as db:
        courier = CourierProfile(user_id=uid, country="TG", status="PENDING", transport=transport,
                                 wallet_phone="+22890777777", available=True, validated_at=datetime.utcnow(),
                                 latitude=at[0] if at else None, longitude=at[1] if at else None,
                                 located_at=datetime.utcnow() if at else None)
        db.add(courier)
        db.flush()
        honam_rules.start_trial(db, courier)
        if rides is not None:
            db.add(CourierLedgerEntry(courier_id=courier.id, kind="RIDE", rides=rides - honam_rules.COURIER_TRIAL_RIDES,
                                      period_end=courier.trial_ends_at))
        db.commit()
    return headers, uid


def _colis(client, sender, recipient_id=None, *, dropoff=None, size="MEDIUM", content="Vêtements pour Kossi",
           payer="SENDER", phone=None):
    body = {
        "pickup_address": "Bè-Kpota", "pickup_landmark": "Portail bleu face au kiosque",
        "pickup_latitude": BE[0], "pickup_longitude": BE[1], "size": size, "content": content,
        "no_forbidden_ack": True, "payer": payer,
    }
    if recipient_id is not None:
        body["recipient_user_id"] = recipient_id
    if phone is not None:
        body["recipient_phone"] = phone
    if dropoff is not None:
        body.update({"dropoff_address": "Hédzranawoé", "dropoff_latitude": dropoff[0],
                     "dropoff_longitude": dropoff[1]})
    return client.post(f"{API}/shipments", json=body, headers=sender)


def _pay(client, payer, sid):
    paid = client.post(f"{API}/shipments/{sid}/pay", json={"method": "mobile_money"}, headers=payer)
    assert paid.status_code == 200, paid.text
    with Session() as db:
        reference = db.get(MarketplacePayment, paid.json()["payment_id"]).provider_reference
    confirm_payment(Session(), reference)
    return client.get(f"{API}/shipments/{sid}", headers=payer).json()


def _paid_colis(client, *, dropoff=NEAR, size="MEDIUM"):
    sender, sender_id = _user("Afi Koffi")
    recipient, recipient_id = _user("Kossi Mensah")
    created = _colis(client, sender, recipient_id, size=size).json()
    assert created["status"] == "AWAITING_RECIPIENT"
    confirmed = client.post(f"{API}/shipments/{created['id']}/recipient/confirm",
                            json={"latitude": dropoff[0], "longitude": dropoff[1], "landmark": "Pharmacie à côté"},
                            headers=recipient)
    assert confirmed.status_code == 200, confirmed.text
    shipment = _pay(client, sender, created["id"])
    return sender, recipient, shipment


def _available(client, courier):
    return client.get(f"{API}/courier/rides", headers=courier).json()["available"]


# ── Interrupteur ─────────────────────────────────────────────────────────


def test_ferme_par_defaut_404_et_invisible(closed_client):
    client = closed_client
    sender, _ = _user()
    _, recipient_id = _user("Kossi")
    assert client.get(f"{API}/config", headers=sender).status_code == 404
    assert _colis(client, sender, recipient_id).status_code == 404
    assert client.get(f"{API}/shipments", headers=sender).status_code == 404
    courier, _ = _courier()
    assert client.get(f"{API}/courier/rides", headers=courier).status_code == 404
    assert client.get("/colis/inexistant").status_code == 404
    # L'application ne voit pas le service, même dans un pays qui le prévoit.
    assert "honam_livraison" not in client.get("/api/v1/config/country", headers=sender).json()["modules"]
    # Jamais dans la galerie des extensions, ni activable.
    gallery = client.get("/api/v1/modules", headers=sender).json()
    assert all(m["slug"] != "honam_livraison" for part in gallery.values() for m in part)
    assert client.post("/api/v1/modules/honam_livraison/activate", headers=sender).status_code == 404


def test_ouvert_par_lequipe_mais_ferme_dans_le_pays(client):
    with Session() as db:
        db.query(SystemSetting).filter(SystemSetting.key == "country.TG").update(
            {"value": '{"modules": ["discussions", "honam"]}'})
        db.commit()
    sender, _ = _user()
    assert client.get(f"{API}/config", headers=sender).status_code == 404
    assert "honam_livraison" not in client.get("/api/v1/config/country", headers=sender).json()["modules"]


def test_ouvert_visible_et_galerie_inchangee(client):
    sender, _ = _user()
    config = client.get(f"{API}/config", headers=sender).json()
    assert config["tiers"] == [{"to_km": 5, "price": 1000}, {"to_km": 10, "price": 1500}, {"to_km": 15, "price": 2000}]
    assert config["service_fee"] == 200 and config["large_fee"] == 500 and config["max_km"] == 15
    assert "MEDICINES" in config["forbidden"]
    assert "honam_livraison" in client.get("/api/v1/config/country", headers=sender).json()["modules"]
    gallery = client.get("/api/v1/modules", headers=sender).json()
    assert all(m["slug"] != "honam_livraison" for part in gallery.values() for m in part)


# ── Règles de prix ──────────────────────────────────────────────────────


def test_tranches_credits_et_frais():
    assert [rules.course_price_for("TG", d) for d in (3, 5, 7, 10, 12, 15)] == [1000, 1000, 1500, 1500, 2000, 2000]
    assert [rules.course_price_for("CI", d) for d in (3, 7, 12)] == [1500, 2000, 3000]
    # Au-delà de 10 km : deux fois le tarif de base, et deux crédits (WIN-01).
    assert rules.course_price_for("TG", 12) == 2 * rules.course_price_for("TG", 1)
    assert rules.course_price_for("CI", 12) == 2 * rules.course_price_for("CI", 1)
    assert [rules.credits_for(d) for d in (3, 10, 10.1, 15)] == [1, 1, 2, 2]
    # CGV B5 : 10 % retenus au vendeur, hors frais de paiement (LIV-13).
    assert rules.seller_split(11500) == {"commission": 1150, "payment_fee": 322, "seller_due": 10028}
    assert rules.SERVICE_FEE == {"TG": 200, "CI": 300}
    assert rules.to_display(1200, "EUR") == 1.83


def test_frais_de_service_depuis_leurope():
    with Session() as db:
        Base.metadata.create_all(bind=engine)
        payer = User(phone="+33612345678", full_name="Ama Paris", is_active=True)
        try:
            with patch("app.services.livraison.rules.country_config",
                       return_value={"currency": "EUR", "vat_rate": 0.20, "modules": []}):
                assert rules.payer_currency(db, payer) == "EUR"
                # 0,49 € HT + 20 % = 0,588 € → 386 FCFA (arrondi supérieur).
                assert rules.service_fee_for(db, "TG", payer) == 386
        finally:
            Base.metadata.drop_all(bind=engine)


# ── Colis : parcours complet ────────────────────────────────────────────


def test_colis_de_bout_en_bout_sequestre_et_code(client):
    sender, recipient, shipment = _paid_colis(client)
    sid = shipment["id"]
    assert shipment["status"] == "SEARCHING" and shipment["escrow_status"] == "HELD"
    assert shipment["total"] == 1200 and shipment["course_price"] == 1000 and shipment["service_fee"] == 200
    assert shipment["tier"] == {"from_km": 0, "to_km": 5} and shipment["credits"] == 1
    # Le code de livraison : au destinataire seul (LIV-8).
    assert "delivery_code" not in shipment
    code = client.get(f"{API}/shipments/{sid}", headers=recipient).json()["delivery_code"]
    assert len(code) == 4
    # Le repère du destinataire n'est pas montré à l'expéditeur.
    assert "dropoff_landmark" not in shipment

    courier, courier_id = _courier()
    offers = _available(client, courier)
    assert [o["id"] for o in offers] == [sid]
    assert offers[0]["earns"] == 1000 and offers[0]["credits"] == 1
    assert "dropoff_latitude" not in offers[0]
    accepted = client.post(f"{API}/courier/rides/{sid}/accept", headers=courier)
    assert accepted.status_code == 200 and accepted.json()["status"] == "ASSIGNED"
    assert accepted.json()["dropoff_landmark"] == "Pharmacie à côté"
    # Plus d'annulation libre une fois le coursier en route.
    assert client.post(f"{API}/shipments/{sid}/cancel", headers=sender).status_code == 409
    # Au retrait, la taille et le contenu se vérifient (LIV-17).
    assert client.post(f"{API}/courier/rides/{sid}/pickup", json={"size_ok": True},
                       headers=courier).status_code == 422
    assert client.post(f"{API}/courier/rides/{sid}/pickup", json={"size_ok": True, "nothing_forbidden": True},
                       headers=courier).json()["status"] == "PICKED_UP"
    wrong = "0000" if code != "0000" else "1111"
    assert client.post(f"{API}/courier/rides/{sid}/deliver", json={"code": wrong}, headers=courier).status_code == 422
    with Session() as db:
        assert db.query(LivraisonPayout).count() == 0  # rien n'est dû avant le code
    done = client.post(f"{API}/courier/rides/{sid}/deliver", json={"code": code}, headers=courier).json()
    assert done["status"] == "DELIVERED" and done["escrow_status"] == "RELEASED"
    with Session() as db:
        payouts = db.query(LivraisonPayout).all()
        assert [(p.role, p.amount, p.status, p.wallet_phone) for p in payouts] == [
            ("COURIER", 1000, "DUE", "+22890777777")]
        ride = db.query(CourierLedgerEntry).filter(CourierLedgerEntry.shipment_id == sid).one()
        assert ride.kind == "RIDE" and ride.rides == -1
    # Note anonyme, une seule fois (LIV-9).
    assert client.post(f"{API}/shipments/{sid}/rate", json={"stars": 4}, headers=sender).json()["rating"] == 4
    assert client.post(f"{API}/shipments/{sid}/rate", json={"stars": 5}, headers=sender).status_code == 409
    assert client.post(f"{API}/shipments/{sid}/rate", json={"stars": 5}, headers=recipient).status_code == 403


def test_au_dela_de_10_km_double_prix_et_credits(client):
    sender, _, shipment = _paid_colis(client, dropoff=FAR, size="LARGE")
    assert shipment["credits"] == 2 and shipment["course_price"] == 2000 and shipment["large_fee"] == 500
    assert shipment["total"] == 2700
    # Un coursier à qui il ne reste qu'un crédit ne peut pas la prendre.
    poor, _ = _courier("Yao", rides=1)
    assert _available(client, poor) == []
    assert client.post(f"{API}/courier/rides/{shipment['id']}/accept", headers=poor).status_code == 402
    rich, _ = _courier("Kodjo")
    assert client.post(f"{API}/courier/rides/{shipment['id']}/accept", headers=rich).status_code == 200


def test_trop_loin_refuse(client):
    sender, _ = _user()
    _, recipient_id = _user("Kossi")
    far = _colis(client, sender, recipient_id, dropoff=(6.32, 1.30))
    assert far.status_code == 422


def test_medicaments_renvoyes_vers_honam_pharmacie(client):
    """AC-HLV-02."""
    sender, _ = _user()
    _, recipient_id = _user("Kossi")
    refused = _colis(client, sender, recipient_id, content="Sirop et comprimés de paracétamol")
    assert refused.status_code == 422
    assert refused.json()["detail"]["code"] == "use_honam"
    no_ack = client.post(f"{API}/shipments", json={
        "pickup_address": "Bè", "pickup_latitude": BE[0], "pickup_longitude": BE[1],
        "recipient_user_id": recipient_id, "content": "Livres", "no_forbidden_ack": False}, headers=sender)
    assert no_ack.status_code == 422


def test_annulation_avant_coursier_rembourse_tout(client):
    """AC-HLV-01 : sans remise, l'expéditeur est remboursé."""
    sender, _, shipment = _paid_colis(client)
    cancelled = client.post(f"{API}/shipments/{shipment['id']}/cancel", headers=sender).json()
    assert cancelled["status"] == "CANCELLED" and cancelled["escrow_status"] == "REFUNDED"
    with Session() as db:
        assert [(p.role, p.amount) for p in db.query(LivraisonPayout).all()] == [("REFUND", 1200)]


def test_refus_motive_au_retrait_sans_defaut(client):
    sender, _, shipment = _paid_colis(client)
    courier, courier_id = _courier()
    client.post(f"{API}/courier/rides/{shipment['id']}/accept", headers=courier)
    refused = client.post(f"{API}/courier/rides/{shipment['id']}/refuse",
                          json={"reason": "FORBIDDEN", "note": "Bouteille de gaz"}, headers=courier).json()
    assert refused["status"] == "REFUSED_PICKUP" and refused["escrow_status"] == "REFUNDED"
    with Session() as db:
        profile = db.query(CourierProfile).filter(CourierProfile.user_id == courier_id).one()
        assert profile.defaults_count == 0
        assert db.query(LivraisonIncident).filter(LivraisonIncident.kind == "FORBIDDEN").count() == 1


def test_destinataire_absent_dix_minutes_et_deux_appels(client):
    sender, _, shipment = _paid_colis(client)
    sid = shipment["id"]
    courier, _ = _courier()
    client.post(f"{API}/courier/rides/{sid}/accept", headers=courier)
    client.post(f"{API}/courier/rides/{sid}/pickup", json={"size_ok": True, "nothing_forbidden": True}, headers=courier)
    started = client.post(f"{API}/courier/rides/{sid}/absent", json={"latitude": NEAR[0], "longitude": NEAR[1]},
                          headers=courier).json()
    assert started["absent_started_at"] and not started["absent_can_declare"]
    client.post(f"{API}/courier/rides/{sid}/call", headers=courier)
    client.post(f"{API}/courier/rides/{sid}/call", headers=courier)
    assert client.post(f"{API}/courier/rides/{sid}/absent/declare", headers=courier).status_code == 409
    with Session() as db:
        db.query(LivraisonShipment).filter(LivraisonShipment.id == sid).update(
            {"absent_started_at": datetime.utcnow() - timedelta(minutes=11)})
        db.commit()
    assert client.post(f"{API}/courier/rides/{sid}/absent/declare", headers=courier).json()["status"] == "RETURNING"
    back = client.post(f"{API}/courier/rides/{sid}/returned", headers=courier).json()
    assert back["status"] == "RETURNED"
    with Session() as db:
        s = db.get(LivraisonShipment, sid)
        # Colis : la course retenue (1 000) va au coursier, les frais restent.
        assert (s.courier_due, s.refund_due, s.escrow_status) == (1000, 0, "RELEASED")
        assert s.absent_latitude is None  # aucune position gardée


def test_lien_sms_destinataire_sans_pokou(client):
    sender, _ = _user()
    with patch("app.services.notifications.sms_service.send_sms", return_value=True) as sms:
        created = _colis(client, sender, phone="+22891112233").json()
    assert created["status"] == "AWAITING_RECIPIENT" and not created["recipient_on_pokou"]
    text = sms.call_args.args[2]
    token = text.rsplit("/colis/", 1)[1]
    assert client.get(f"/colis/{token}").status_code == 200
    assert client.post(f"/colis/{token}/position", json={"latitude": NEAR[0], "longitude": NEAR[1]}).json()[
        "status"] == "AWAITING_PAYMENT"
    # Sans Pokou, le destinataire ne peut pas être le payeur (HLV-04).
    refused = _colis(client, sender, phone="+22891112244", payer="RECIPIENT")
    assert refused.status_code == 422
    # À la confirmation du paiement, le code part par SMS.
    with patch("app.services.notifications.sms_service.send_sms", return_value=True) as sms:
        _pay(client, sender, created["id"])
    assert any("code de livraison" in c.args[2] for c in sms.call_args_list)


def test_le_destinataire_paie_avant_le_depart(client):
    sender, _ = _user()
    recipient, recipient_id = _user("Kossi")
    created = _colis(client, sender, recipient_id, dropoff=NEAR, payer="RECIPIENT").json()
    assert created["status"] == "AWAITING_PAYMENT" and not created["i_pay"]
    assert client.post(f"{API}/shipments/{created['id']}/pay", json={}, headers=sender).status_code == 403
    paid = _pay(client, recipient, created["id"])
    assert paid["status"] == "SEARCHING"


# ── Coursiers : proposition, types de courses, défauts ──────────────────


def test_proposee_dabord_au_plus_proche(client):
    _, _, shipment = _paid_colis(client)
    sid = shipment["id"]
    near, _ = _courier("Près", at=(6.1305, 1.2205))
    far, _ = _courier("Loin", at=(6.1500, 1.2300))
    assert [o["id"] for o in _available(client, near)] == [sid]
    assert _available(client, far) == []
    assert client.post(f"{API}/courier/rides/{sid}/accept", headers=far).status_code == 409
    # Le plus proche passe : la course va au suivant.
    client.post(f"{API}/courier/rides/{sid}/decline", headers=near)
    assert [o["id"] for o in _available(client, far)] == [sid]
    # Ou, sans réponse, au bout de 30 secondes.
    with Session() as db:
        db.query(LivraisonShipment).filter(LivraisonShipment.id == sid).update(
            {"declined_courier_ids": [], "dispatch_started_at": datetime.utcnow() - timedelta(seconds=31)})
        db.commit()
    assert [o["id"] for o in _available(client, far)] == [sid]


def test_types_de_courses_et_non_regression_pharmacie(client):
    _, _, shipment = _paid_colis(client)
    courier, _ = _courier()
    prefs = client.get(f"{API}/courier/prefs", headers=courier).json()
    assert prefs["types"] == ["PHARMACIE", "COLIS", "ASSIME"]
    client.put(f"{API}/courier/prefs", json={"types": ["PHARMACIE", "ASSIME"]}, headers=courier)
    assert _available(client, courier) == []
    client.put(f"{API}/courier/prefs", json={"types": ["COLIS"]}, headers=courier)
    assert [o["id"] for o in _available(client, courier)] == [shipment["id"]]


def test_defauts_toutes_courses_confondues(client):
    """WIN-05 : deux défauts Honam Pharmacie et un défaut colis suspendent."""
    admin, _ = _user("Admin", role=UserRole.ADMIN)
    sender, _, shipment = _paid_colis(client)
    courier, courier_id = _courier()
    client.post(f"{API}/courier/rides/{shipment['id']}/accept", headers=courier)
    with Session() as db:
        profile = db.query(CourierProfile).filter(CourierProfile.user_id == courier_id).one()
        profile.defaults_count = 2
        db.commit()
    incident = client.post(f"{API}/shipments/{shipment['id']}/incident",
                           json={"kind": "NOT_DELIVERED", "note": "Jamais arrivé"}, headers=sender).json()
    resolved = client.post(f"/api/v1/admin/livraison/incidents/{incident['id']}/resolve",
                           json={"resolution": "Colis non remis", "count_default": True}, headers=admin).json()
    assert resolved["counted_as_default"] and resolved["courier_suspended"]
    with Session() as db:
        profile = db.query(CourierProfile).filter(CourierProfile.user_id == courier_id).one()
        assert profile.status == "SUSPENDED" and profile.defaults_count == 3
        assert db.query(CourierDefault).filter(CourierDefault.shipment_id == shipment["id"]).count() == 1


# ── Achat Assimé livré ──────────────────────────────────────────────────


def _assime(client, *, delivery=True):
    seller, seller_id = _user("Boutique Mensah")
    buyer, buyer_id = _user("Afi Koffi")
    with Session() as db:
        product = MarketplaceProduct(seller_id=seller_id, name="Pagne wax 6 yards", price=12000,
                                     location="Marché d'Adidogomé", latitude=BE[0], longitude=BE[1])
        db.add(product)
        db.flush()
        thread = AssimeThread(product_id=product.id, seller_id=seller_id, buyer_id=buyer_id)
        db.add(thread)
        db.commit()
        pid, tid = product.id, thread.id
    if delivery:
        assert client.put(f"{API}/assime/products/{pid}/delivery", json={
            "delivery_allowed": True, "pickup_landmark": "Repère donné au coursier"}, headers=seller).status_code == 200
    return seller, seller_id, buyer, buyer_id, pid, tid


def _order(client, buyer, tid, at=MID):
    return client.post(f"{API}/assime/threads/{tid}/order", json={
        "dropoff_address": "Bè-Kpota", "dropoff_latitude": at[0], "dropoff_longitude": at[1]}, headers=buyer)


def test_achat_assime_livre_de_bout_en_bout(client):
    seller, seller_id, buyer, buyer_id, pid, tid = _assime(client)
    # Seule la vendeuse pose le prix convenu, une seule fois (LIV-11).
    assert client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 11500},
                       headers=buyer).status_code == 403
    assert _order(client, buyer, tid).status_code == 409
    assert client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 11500},
                       headers=seller).status_code == 201
    assert client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 9000},
                       headers=seller).status_code == 409
    messages = client.get(f"/api/v1/assime/threads/{tid}", headers=buyer).json()
    items = messages["items"] if isinstance(messages, dict) else messages
    assert any(m["kind"] == "agreed" and m["agreed_price"] == 11500 for m in items)

    order = _order(client, buyer, tid).json()
    assert order["kind"] == "ASSIME" and order["status"] == "AWAITING_PAYMENT"
    assert (order["item_price"], order["course_price"], order["service_fee"], order["total"]) == (11500, 1500, 200, 13200)
    assert order["seller_receives"] == 10028 and order["courier_receives"] == 1500
    paid = _pay(client, buyer, order["id"])
    sid = paid["id"]
    assert paid["escrow_status"] == "HELD" and "delivery_code" in paid  # l'acheteuse a son code
    seller_view = client.get(f"{API}/shipments/{sid}", headers=seller).json()
    assert len(seller_view["pickup_code"]) == 3 and "delivery_code" not in seller_view
    assert client.post(f"{API}/shipments/{sid}/ready", headers=seller).json()["item_ready"]
    with Session() as db:
        assert db.query(AssimeMessage).filter(AssimeMessage.thread_id == tid, AssimeMessage.kind == "livraison").count() == 1

    courier, _ = _courier()
    assert client.post(f"{API}/courier/rides/{sid}/accept", headers=courier).status_code == 200
    # Le code de retrait de la vendeuse prouve la remise au coursier.
    assert client.post(f"{API}/courier/rides/{sid}/pickup",
                       json={"size_ok": True, "nothing_forbidden": True, "pickup_code": "999"
                             if seller_view["pickup_code"] != "999" else "998"}, headers=courier).status_code == 422
    assert client.post(f"{API}/courier/rides/{sid}/pickup", json={
        "size_ok": True, "nothing_forbidden": True, "pickup_code": seller_view["pickup_code"]},
        headers=courier).status_code == 200
    done = client.post(f"{API}/courier/rides/{sid}/deliver", json={"code": paid["delivery_code"]},
                       headers=courier).json()
    assert done["status"] == "DELIVERED"
    with Session() as db:
        payouts = sorted((p.role, p.amount) for p in db.query(LivraisonPayout).all())
        assert payouts == [("COURIER", 1500), ("SELLER", 10028)]
        s = db.get(LivraisonShipment, sid)
        assert (s.commission, s.payment_fee) == (1150, 322)
        product = db.get(MarketplaceProduct, pid)
        assert product.sold_at is not None and product.buyer_id == buyer_id and product.final_price == 11500


def test_assime_non_conforme_refuse_et_rembourse(client):
    seller, _, buyer, _, _, tid = _assime(client)
    client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 11500}, headers=seller)
    paid = _pay(client, buyer, _order(client, buyer, tid).json()["id"])
    sid = paid["id"]
    code = client.get(f"{API}/shipments/{sid}", headers=seller).json()["pickup_code"]
    courier, _ = _courier()
    client.post(f"{API}/courier/rides/{sid}/accept", headers=courier)
    client.post(f"{API}/courier/rides/{sid}/pickup",
                json={"size_ok": True, "nothing_forbidden": True, "pickup_code": code}, headers=courier)
    refused = client.post(f"{API}/shipments/{sid}/refuse-item", headers=buyer).json()
    assert refused["status"] == "REFUSED_DELIVERY"
    with Session() as db:
        s = db.get(LivraisonShipment, sid)
        assert (s.courier_due, s.refund_due, s.seller_debt) == (3000, 10200, 3000)
        assert sorted((p.role, p.amount) for p in db.query(LivraisonPayout).all()) == [("COURIER", 3000), ("REFUND", 10200)]


def test_assime_main_propre_seulement(client):
    seller, _, buyer, _, _, tid = _assime(client, delivery=False)
    client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 11500}, headers=seller)
    assert _order(client, buyer, tid).status_code == 409


def test_assime_absente_aller_retour_au_coursier(client):
    seller, _, buyer, _, _, tid = _assime(client)
    client.post(f"{API}/assime/threads/{tid}/agreed-price", json={"price": 11500}, headers=seller)
    paid = _pay(client, buyer, _order(client, buyer, tid).json()["id"])
    sid = paid["id"]
    code = client.get(f"{API}/shipments/{sid}", headers=seller).json()["pickup_code"]
    courier, _ = _courier()
    client.post(f"{API}/courier/rides/{sid}/accept", headers=courier)
    client.post(f"{API}/courier/rides/{sid}/pickup",
                json={"size_ok": True, "nothing_forbidden": True, "pickup_code": code}, headers=courier)
    client.post(f"{API}/courier/rides/{sid}/absent", json={"latitude": MID[0], "longitude": MID[1]}, headers=courier)
    with Session() as db:
        db.query(LivraisonShipment).filter(LivraisonShipment.id == sid).update(
            {"absent_started_at": datetime.utcnow() - timedelta(minutes=10), "absent_calls": 2})
        db.commit()
    client.post(f"{API}/courier/rides/{sid}/absent/declare", headers=courier)
    client.post(f"{API}/courier/rides/{sid}/returned", headers=courier)
    with Session() as db:
        s = db.get(LivraisonShipment, sid)
        # LIV-18 : aller et retour (2 × 1 500) au coursier, l'acheteuse
        # remboursée du reste, les frais de service restent dus.
        assert (s.courier_due, s.refund_due, s.escrow_status) == (3000, 10000, "SPLIT")


# ── Console ─────────────────────────────────────────────────────────────


def test_console_versements_traces_et_permissions(client):
    admin, admin_id = _user("Admin", role=UserRole.ADMIN)
    viewer, _ = _user("Lecteur", role=UserRole.VIEWER)
    support, _ = _user("Support", role=UserRole.SUPPORT)
    _, _, shipment = _paid_colis(client)
    summary = client.get("/api/v1/admin/livraison/summary", headers=viewer).json()
    assert summary["module_enabled"] and summary["escrow"]["HELD"] == {"count": 1, "amount": 1200}
    refunded = client.post(f"/api/v1/admin/livraison/shipments/{shipment['id']}/refund",
                           json={"reason": "Litige expéditeur"}, headers=support).json()
    assert refunded["escrow_status"] == "REFUNDED"
    payouts = client.get("/api/v1/admin/livraison/payouts?status=DUE", headers=viewer).json()["items"]
    assert [(p["role"], p["amount"]) for p in payouts] == [("REFUND", 1200)]
    pid = payouts[0]["id"]
    # Lecture seule et support ne déclenchent pas de versement.
    assert client.post(f"/api/v1/admin/livraison/payouts/{pid}/sent", json={"reference": "PD-123"},
                       headers=viewer).status_code == 403
    assert client.post(f"/api/v1/admin/livraison/payouts/{pid}/sent", json={"reference": "PD-123"},
                       headers=support).status_code == 403
    sent = client.post(f"/api/v1/admin/livraison/payouts/{pid}/sent", json={"reference": "PD-123"},
                       headers=admin).json()
    assert sent["status"] == "SENT" and sent["reference"] == "PD-123"
    assert client.post(f"/api/v1/admin/livraison/payouts/{pid}/sent", json={"reference": "PD-124"},
                       headers=admin).status_code == 409
    with Session() as db:
        assert db.query(AuditLog).filter(AuditLog.action == "livraison_payout_sent").count() == 1
        assert db.query(AuditLog).filter(AuditLog.action == "livraison_refund").count() == 1
    # Une session de l'app n'ouvre pas la console.
    user, _ = _user()
    assert client.get("/api/v1/admin/livraison/summary", headers=user).status_code == 403


def test_autorisations_entre_parties(client):
    sender, _, shipment = _paid_colis(client)
    stranger, _ = _user("Inconnu")
    sid = shipment["id"]
    assert client.get(f"{API}/shipments/{sid}", headers=stranger).status_code == 404
    assert client.post(f"{API}/shipments/{sid}/cancel", headers=stranger).status_code == 404
    courier, _ = _courier()
    assert client.post(f"{API}/courier/rides/{sid}/deliver", json={"code": "1234"}, headers=courier).status_code == 404


def test_qui_paie_se_choisit_avant_le_paiement(client):
    sender, _ = _user()
    recipient, recipient_id = _user("Kossi")
    created = _colis(client, sender, recipient_id, dropoff=NEAR).json()
    changed = client.post(f"{API}/shipments/{created['id']}/payer", json={"payer": "RECIPIENT"}, headers=sender)
    assert changed.status_code == 200 and not changed.json()["i_pay"]
    assert client.post(f"{API}/shipments/{created['id']}/payer", json={"payer": "SENDER"},
                       headers=recipient).status_code == 403
    assert _pay(client, recipient, created["id"])["status"] == "SEARCHING"
    assert client.post(f"{API}/shipments/{created['id']}/payer", json={"payer": "SENDER"},
                       headers=sender).status_code == 409
