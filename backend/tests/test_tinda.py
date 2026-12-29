"""Tinda (lot 2, section 13 du cahier, maquette 39) : interrupteur fermé,
badge Voyageur, kilos entre voyageurs, transporteurs Tinda Pro, séquestre,
versements, douane, voyage annulé, Assimé K7 et console."""
from datetime import date, datetime, timedelta

import pytest

from app.models import (
    AppModule, CertifiedIdentity, CertifiedSubscription, MediaAsset, TindaBooking, TindaPayout, User, UserRole,
)
from app.services.tinda import rules
from tests.helpers import console_bearer
from tests.test_assime_maquette import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _signup,
    client,
    stub_mobile_money,
)

T = "/api/v1/tinda"
A = "/api/v1/admin/tinda"


# ── Règles pures ────────────────────────────────────────────────────────


def test_decompte_de_l_ecran_k6():
    """19,6 kg × 8 € = 156,80 € ; commission 18,82 ; TVA 3,76 ; carte 2,60 ;
    versé 131,62 € (CGV E2, écran K6)."""
    amount = rules.transport_amount(19_600, 800)
    assert amount == 15_680
    s = rules.settle(amount, "EUR", kind=rules.TRAVELER, method="card", owner_country="FR")
    assert (s.commission, s.commission_vat, s.payment_fee, s.net) == (1882, 376, 260, 13_162)


def test_minimum_voyageur_et_transporteur_sans_tva():
    assert rules.commission(1000, "EUR", kind=rules.TRAVELER) == 210
    assert rules.commission(5000, "XOF", kind=rules.TRAVELER) == 1378
    assert rules.commission(14_760, "EUR", kind=rules.CARRIER) == 1181
    s = rules.settle(14_760, "EUR", kind=rules.CARRIER, method="card", owner_country="FR")
    assert s.commission_vat == 0
    # Voyageur hors UE : pas de TVA sur la commission.
    assert rules.settle(10_000, "XOF", kind=rules.TRAVELER, method="mobile_money", owner_country="TG").commission_vat == 0


def test_plafond_poids_et_douane():
    assert rules.traveler_value_cap("EUR") == 50_000
    assert rules.traveler_value_cap("XOF") == 327_979
    assert rules.within_traveler_cap(50_000, "EUR") and not rules.within_traveler_cap(50_001, "EUR")
    assert rules.chargeable(16_400, 14_800) == 16_400 and rules.chargeable(10_000, 12_000) == 12_000
    assert rules.transport_amount(16_400, 900) == 14_760
    assert rules.transport_amount(500_000, 20_000, "M3") == 10_000  # 0,5 m³ × 200 €
    assert rules.customs_provision(40_000, "CLOTHING") == 14_000  # 400 € → 140 € (K2)
    c = rules.settle_customs(14_000, 12_000)
    assert (c.to_traveler, c.refund_sender, c.due_from_sender) == (12_000, 2000, 0)
    c = rules.settle_customs(14_000, 15_000)
    assert (c.to_traveler, c.refund_sender, c.due_from_sender) == (14_000, 0, 1000)
    assert rules.to_fcfa(14_760, "EUR") == 96_819 and rules.to_fcfa(5000, "XOF") == 5000


# ── Outils ──────────────────────────────────────────────────────────────


def _set_module(slug: str, enabled: bool) -> None:
    db = TestingSessionLocal()
    module = db.query(AppModule).filter(AppModule.slug == slug).first()
    if module is None:
        module = AppModule(slug=slug, name=slug, tagline=slug, description=slug, category="SERVICE")
        db.add(module)
    module.is_enabled = enabled
    db.commit()
    db.close()


def _open(pro: bool = True) -> None:
    _set_module("tinda", True)
    _set_module("tinda_pro", pro)


def _admin() -> dict:
    db = TestingSessionLocal()
    user = User(phone="+22890799001", full_name="Admin Tinda", role=UserRole.ADMIN, is_active=True,
                email="admin.tinda@pokou.test")
    db.add(user)
    db.commit()
    uid = user.id
    db.close()
    return console_bearer(TestingSessionLocal, uid)


def _certify(user_id: int, *, identity: bool = True, subscription: bool = True, test_account: bool = False) -> None:
    db = TestingSessionLocal()
    now = datetime.utcnow()
    if identity:
        db.add(CertifiedIdentity(user_id=user_id, document_type="CNI", name_read="Nom Vérifié", consent_at=now,
                                 status="APPROVED", review_due_at=now))
    if subscription:
        db.add(CertifiedSubscription(user_id=user_id, status="TRIAL", trial_ends_at=now + timedelta(days=30)))
    if test_account:
        db.get(User, user_id).is_test_account = True
    db.commit()
    db.close()


def _media(user_id: int) -> int:
    db = TestingSessionLocal()
    media = MediaAsset(uploader_id=user_id, storage_path="x/y.jpg", mime_type="image/jpeg", size_bytes=10)
    db.add(media)
    db.commit()
    mid = media.id
    db.close()
    return mid


ALL_COMMITMENTS = list(rules.TRAVELER_COMMITMENTS)
ALL_CHECKS = list(rules.TRAVELER_OFFER_CHECKS)


def _traveler_with_badge(client, admin, phone="+33612345601"):
    headers, uid = _signup(client, phone)
    _certify(uid)
    flight = date.today() + timedelta(days=1)
    if flight.month != date.today().month:
        flight = date.today()
    badge = client.post(f"{T}/badge", headers=headers, json={
        "ticket_media_id": _media(uid), "passenger_name": "Edem Koffi", "flight_number": "af 820",
        "origin": "Paris", "destination": "Lomé", "flight_date": flight.isoformat(),
    })
    assert badge.status_code == 200, badge.text
    assert badge.json()["status"] == "PENDING" and badge.json()["active"] is False
    reviewed = client.post(f"{A}/badges/{badge.json()['id']}/review", headers=admin, json={"decision": "APPROVE"})
    assert reviewed.status_code == 200, reviewed.text
    assert reviewed.json()["paid_via"] == "LAUNCH_OFFER" and reviewed.json()["active"] is True
    return headers, uid


def _publish_kilos(client, headers, **extra):
    body = {"capacity_kg": 64, "unit_price": 800, "deposit_point": "Massy (91)",
            "deposit_deadline": (datetime.utcnow() + timedelta(hours=20)).isoformat(),
            "arrival_point": "Lomé, Bè", "customs_provision": True,
            "checks": ALL_CHECKS, "commitments": ALL_COMMITMENTS}
    body.update(extra)
    return client.post(f"{T}/traveler/offers", headers=headers, json=body)


# ── Interrupteur ────────────────────────────────────────────────────────


def test_tinda_ferme_par_defaut_404_partout(client):
    headers, _ = _signup(client, "+22890711001")
    for path in ("/status", "/offers", "/bookings", "/badge", "/traveler/offers", "/pro/me"):
        assert client.get(f"{T}{path}", headers=headers).status_code == 404, path
    assert client.post(f"{T}/bookings", headers=headers, json={}).status_code == 404
    _set_module("tinda", False)
    assert client.get(f"{T}/status", headers=headers).status_code == 404
    _set_module("tinda", True)
    assert client.get(f"{T}/status", headers=headers).status_code == 200
    # Tinda Pro a son propre interrupteur.
    assert client.get(f"{T}/pro/me", headers=headers).status_code == 404


def test_service_absent_du_catalogue_des_modules(client):
    headers, _ = _signup(client, "+22890711002")
    _open()
    body = client.get("/api/v1/modules", headers=headers).json()
    slugs = {m["slug"] for rayon in body.values() for m in rayon}
    assert "tinda" not in slugs and "tinda_pro" not in slugs
    assert client.post("/api/v1/modules/tinda/activate", headers=headers).status_code == 404


def test_mineur_refuse_quand_ouvert(client):
    headers, uid = _signup(client, "+22890711003")
    _open()
    db = TestingSessionLocal()
    db.get(User, uid).birth_date = date.today().replace(year=date.today().year - 15)
    db.commit()
    db.close()
    assert client.get(f"{T}/status", headers=headers).status_code == 403


# ── Voyageurs ───────────────────────────────────────────────────────────


def test_parcours_voyageur_complet_avec_sequestre_et_douane(client):
    _open(pro=False)
    admin = _admin()
    traveler, traveler_id = _traveler_with_badge(client, admin)
    # Engagements exigés avant de publier (TDA-06).
    refused = _publish_kilos(client, traveler, commitments=ALL_COMMITMENTS[:-1])
    assert refused.status_code == 422 and refused.json()["detail"]["code"] == "commitments_required"
    offer = _publish_kilos(client, traveler)
    assert offer.status_code == 200, offer.text
    offer = offer.json()
    assert offer["kind"] == "TRAVELER" and offer["customs_provision"] is True

    # Acheteur sans Pokou certifié : refusé (K1).
    buyer, buyer_id = _signup(client, "+33612345602")
    payload = {"offer_id": offer["id"], "estimated_weight_kg": 20, "content": "Vêtements d'une collection",
               "declared_value": 40_000, "goods_for_sale": True, "goods_category": "CLOTHING",
               "recipient_name": "Atelier Délali", "recipient_phone": "+22890711099", "accept_commitments": True}
    assert client.post(f"{T}/bookings", headers=buyer, json=payload).status_code == 403
    _certify(buyer_id, test_account=True)
    # AC-TDA-01 : plus de 500 € déclarés chez un voyageur → refusé.
    over = client.post(f"{T}/bookings", headers=buyer, json={**payload, "declared_value": 330_000})
    assert over.status_code == 422 and over.json()["detail"]["code"] == "value_cap"
    booking = client.post(f"{T}/bookings", headers=buyer, json=payload)
    assert booking.status_code == 200, booking.text
    booking = booking.json()
    assert booking["code"].startswith("TNK-") and booking["customs_provision"] > 0

    # K5 : le voyageur scanne le code, pèse et accepte.
    scanned = client.get(f"{T}/traveler/bookings/by-code/pokou-tinda:{booking['code']}", headers=traveler)
    assert scanned.status_code == 200
    assert client.get(f"{T}/traveler/bookings/by-code/{booking['code']}", headers=buyer).status_code == 404
    missing = client.post(f"{T}/traveler/bookings/{booking['id']}/accept", headers=traveler, json={
        "weight_kg": 19.6, "photo_media_id": _media(traveler_id), "seen_all": True, "no_forbidden": True,
    })
    assert missing.status_code == 422  # marchandise à vendre non déclarée
    accepted = client.post(f"{T}/traveler/bookings/{booking['id']}/accept", headers=traveler, json={
        "weight_kg": 19.6, "photo_media_id": _media(traveler_id), "seen_all": True, "no_forbidden": True,
        "goods_declared": True,
    }).json()
    assert accepted["status"] == "WEIGHED" and accepted["amount"] == rules.transport_amount(19_600, 800)

    # Paiement (compte de test : simulé, confirmé par le chemin du webhook).
    paid = client.post(f"{T}/bookings/{booking['id']}/pay", headers=buyer, json={"method": "card"})
    assert paid.status_code == 200, paid.text
    detail = client.get(f"{T}/bookings/{booking['id']}", headers=buyer).json()
    assert detail["status"] == "PAID" and detail["escrow_status"] == "HELD"
    code = detail["recipient_code"]
    assert code and len(code) == 6
    # Le voyageur ne voit pas le code ; un mauvais code ne libère rien.
    assert client.get(f"{T}/bookings/{booking['id']}", headers=traveler).json()["recipient_code"] is None
    wrong = "000000" if code != "000000" else "111111"
    assert client.post(f"{T}/traveler/bookings/{booking['id']}/deliver", headers=traveler,
                       json={"code": wrong}).status_code == 422
    delivered = client.post(f"{T}/traveler/bookings/{booking['id']}/deliver", headers=traveler, json={"code": code})
    assert delivered.status_code == 200, delivered.text
    delivered = delivered.json()
    assert delivered["status"] == "DELIVERED" and delivered["escrow_status"] == "RELEASED"
    settlement = delivered["settlement"]
    assert settlement["final"] is True
    assert settlement["net"] == delivered["amount"] - settlement["commission"] - settlement["commission_vat"] \
        - settlement["payment_fee"]

    # Console : le versement au voyageur est DÛ, puis exécuté et tracé.
    due = client.get(f"{A}/payouts?status=DUE&kind=TRAVELER", headers=admin).json()["items"]
    assert len(due) == 1 and due[0]["amount"] == settlement["net"]
    done = client.post(f"{A}/payouts/{due[0]['id']}/done", headers=admin, json={"reference": "VIR-001"})
    assert done.status_code == 200 and done.json()["status"] == "DONE"
    assert client.get(f"{A}/bookings/{booking['id']}", headers=admin).json()["escrow_status"] == "PAID_OUT"

    # Douane : quittance, puis régularisation depuis la console.
    receipt = client.post(f"{T}/traveler/bookings/{booking['id']}/customs-receipt", headers=traveler,
                          json={"media_id": _media(traveler_id), "amount": 12_000})
    assert receipt.status_code == 200 and receipt.json()["customs_status"] == "RECEIPT"
    settled = client.post(f"{A}/bookings/{booking['id']}/customs/settle", headers=admin, json={}).json()
    kinds = {p["kind"]: p["amount"] for p in settled["payouts"]}
    assert kinds["CUSTOMS"] == 12_000 and kinds["CUSTOMS_REFUND"] == 14_000 - 12_000


def test_badge_exige_la_piece_et_voyageur_sans_badge_ne_publie_pas(client):
    _open(pro=False)
    headers, uid = _signup(client, "+33612345611")
    refused = client.post(f"{T}/badge", headers=headers, json={
        "ticket_media_id": _media(uid), "passenger_name": "X Y", "origin": "Paris", "destination": "Lomé",
        "flight_date": date.today().isoformat(),
    })
    assert refused.status_code == 409 and refused.json()["detail"]["code"] == "identity_required"
    no_badge = _publish_kilos(client, headers)
    assert no_badge.status_code == 403 and no_badge.json()["detail"]["code"] == "badge_required"


def test_second_badge_non_offert_attend_le_reglement_sur_pokou_app(client):
    _open(pro=False)
    admin = _admin()
    headers, uid = _traveler_with_badge(client, admin, phone="+33612345612")
    second = client.post(f"{T}/badge", headers=headers, json={
        "ticket_media_id": _media(uid), "passenger_name": "Edem Koffi", "origin": "Lomé", "destination": "Paris",
        "flight_date": (date.today() + timedelta(days=40)).isoformat(),
    }).json()
    reviewed = client.post(f"{A}/badges/{second['id']}/review", headers=admin, json={"decision": "APPROVE"}).json()
    assert reviewed["paid_via"] is None and reviewed["awaiting_payment"] is True
    from app.models import MarketplacePayment
    db = TestingSessionLocal()
    pending = db.query(MarketplacePayment).filter(MarketplacePayment.kind == "TINDA_TRAVELER_BADGE").one()
    assert pending.status == "PENDING" and pending.provider == "web"
    db.close()


def test_voyage_annule_rembourse_avertit_puis_suspend(client):
    _open(pro=False)
    admin = _admin()
    traveler, traveler_id = _traveler_with_badge(client, admin, phone="+33612345621")
    buyer, buyer_id = _signup(client, "+33612345622")
    _certify(buyer_id, test_account=True)
    offer = _publish_kilos(client, traveler, customs_provision=False).json()
    booking = client.post(f"{T}/bookings", headers=buyer, json={
        "offer_id": offer["id"], "estimated_weight_kg": 5, "content": "Habits", "declared_value": 10_000,
        "recipient_name": "Kossi", "accept_commitments": True,
    }).json()
    client.post(f"{T}/traveler/bookings/{booking['id']}/accept", headers=traveler, json={
        "weight_kg": 5, "photo_media_id": _media(traveler_id), "seen_all": True, "no_forbidden": True})
    client.post(f"{T}/bookings/{booking['id']}/pay", headers=buyer, json={"method": "card"})
    cancelled = client.post(f"{T}/traveler/offers/{offer['id']}/cancel", headers=traveler, json={}).json()
    assert cancelled["refunded"] == 1 and cancelled["warned"] is True and cancelled["suspended"] is False
    db = TestingSessionLocal()
    b = db.get(TindaBooking, booking["id"])
    assert b.status == "REFUNDED" and b.escrow_status == "REFUNDED" and b.commission == 0
    kinds = {p.kind: p for p in db.query(TindaPayout).all()}
    assert kinds["REFUND"].amount == b.amount and kinds["FEES_DUE"].user_id == traveler_id
    db.close()
    # Frais dus : pas de nouveau badge avant de les régler.
    blocked = client.post(f"{T}/badge", headers=traveler, json={
        "ticket_media_id": _media(traveler_id), "passenger_name": "Edem", "origin": "Paris", "destination": "Lomé",
        "flight_date": (date.today() + timedelta(days=3)).isoformat()})
    assert blocked.status_code == 409 and blocked.json()["detail"]["code"] == "fees_due"
    assert client.get(f"{A}/incidents", headers=admin).json()["items"][0]["kind"] == "TRIP_CANCELLED"


# ── Transporteurs Tinda Pro ─────────────────────────────────────────────


def test_tinda_pro_ouvert_par_la_console_et_depart_libere_la_sequestre(client):
    _open()
    admin = _admin()
    carrier, carrier_id = _signup(client, "+33612345631")
    # Sans compte activé : l'espace n'existe pas.
    assert client.get(f"{T}/pro/me", headers=carrier).status_code == 404
    assert client.get(f"{T}/status", headers=carrier).json()["carrier"] is None
    created = client.post(f"{A}/carriers", headers=admin, json={
        "phone": "+33612345631", "company_name": "Fret Démo", "documents_note": "Kbis et assurance vus par Yao",
        "sales_rep_name": "Yao"})
    assert created.status_code == 200, created.text
    assert client.post(f"{T}/pro/departures", headers=carrier, json={}).status_code in (409, 422)
    opened = client.post(f"{T}/pro/open", headers=carrier, json={
        "lines": ["Paris → Lomé"], "deposit_point": "Saint-Denis (93)", "arrival_agency": "Bè, Lomé"})
    assert opened.status_code == 200 and opened.json()["status"] == "ACTIVE"
    dep = client.post(f"{T}/pro/departures", headers=carrier, json={
        "mode": "PLANE", "origin": "Paris", "destination": "Lomé",
        "deposit_deadline": (datetime.utcnow() + timedelta(days=2)).isoformat(),
        "departure_date": (date.today() + timedelta(days=3)).isoformat(),
        "arrival_date": (date.today() + timedelta(days=12)).isoformat(), "capacity": 800, "unit_price": 900})
    assert dep.status_code == 200, dep.text
    dep = dep.json()

    # Client d'un transporteur : sans badge ni Pokou certifié.
    client_h, client_id = _signup(client, "+33612345632")
    _certify(client_id, identity=False, subscription=False, test_account=True)
    found = client.get(f"{T}/offers?kind=CARRIER&destination=Lomé", headers=client_h).json()["items"]
    assert [o["id"] for o in found] == [dep["id"]]
    booking = client.post(f"{T}/bookings", headers=client_h, json={
        "offer_id": dep["id"], "estimated_weight_kg": 15, "content": "Vêtements, chaussures", "declared_value": 25_000,
        "recipient_name": "Kossi M.", "arrival_option": "AGENCY", "accept_commitments": True}).json()
    assert booking["code"].startswith("TND-")
    weighed = client.post(f"{T}/pro/bookings/{booking['id']}/weigh", headers=carrier, json={
        "weight_kg": 16.4, "volumetric_kg": 14.8, "photo_media_id": _media(carrier_id),
        "opened_verified": True, "no_forbidden": True}).json()
    assert weighed["amount"] == 14_760  # 16,4 kg × 9 €
    client.post(f"{T}/bookings/{booking['id']}/pay", headers=client_h, json={"method": "card"})
    # Un autre transporteur ne voit pas ce colis.
    assert client.get(f"{T}/pro/bookings/by-code/{booking['code']}", headers=client_h).status_code == 404
    # Les étapes se suivent ; « Parti » libère le paiement au transporteur.
    assert client.post(f"{T}/pro/departures/{dep['id']}/status", headers=carrier,
                       json={"stage": "ARRIVED"}).status_code == 409
    gone = client.post(f"{T}/pro/departures/{dep['id']}/status", headers=carrier,
                       json={"stage": "DEPARTED", "message": "Vol parti à 23 h 40"})
    assert gone.status_code == 200 and gone.json()["notified"] == 1
    db = TestingSessionLocal()
    b = db.get(TindaBooking, booking["id"])
    assert b.escrow_status == "RELEASED" and b.commission == 1181 and b.commission_vat == 0
    payout = db.query(TindaPayout).filter(TindaPayout.kind == "CARRIER").one()
    assert payout.amount == b.net_amount
    db.close()
    for stage in ("ARRIVED", "CLEARED", "READY"):
        assert client.post(f"{T}/pro/departures/{dep['id']}/status", headers=carrier,
                           json={"stage": stage}).status_code == 200
    code = client.get(f"{T}/bookings/{booking['id']}", headers=client_h).json()["recipient_code"]
    assert code
    done = client.post(f"{T}/pro/bookings/{booking['id']}/deliver", headers=carrier, json={"code": code})
    assert done.status_code == 200 and done.json()["status"] == "DELIVERED"
    # Suspendu par la console : l'espace disparaît.
    client.post(f"{A}/carriers/{created.json()['id']}/suspend", headers=admin, json={"reason": "Assurance échue"})
    assert client.get(f"{T}/pro/me", headers=carrier).status_code == 404


def test_pesee_contestee_puis_tranchee(client):
    _open()
    admin = _admin()
    carrier, carrier_id = _signup(client, "+33612345641")
    client.post(f"{A}/carriers", headers=admin, json={"phone": "+33612345641", "company_name": "Fret", "documents_note": "Kbis vu"})
    client.post(f"{T}/pro/open", headers=carrier, json={"lines": ["Paris → Lomé"], "deposit_point": "Saint-Denis", "arrival_agency": "Bè"})
    dep = client.post(f"{T}/pro/departures", headers=carrier, json={
        "origin": "Paris", "destination": "Lomé", "deposit_deadline": (datetime.utcnow() + timedelta(days=1)).isoformat(),
        "departure_date": (date.today() + timedelta(days=2)).isoformat(), "capacity": 100, "unit_price": 1000}).json()
    sender, _ = _signup(client, "+33612345642")
    booking = client.post(f"{T}/bookings", headers=sender, json={
        "offer_id": dep["id"], "estimated_weight_kg": 5, "content": "Livres", "declared_value": 100,
        "recipient_name": "Ama", "accept_commitments": True}).json()
    client.post(f"{T}/pro/bookings/{booking['id']}/weigh", headers=carrier, json={
        "weight_kg": 9, "photo_media_id": _media(carrier_id), "opened_verified": True, "no_forbidden": True})
    contested = client.post(f"{T}/bookings/{booking['id']}/contest", headers=sender, json={"reason": "5 kg chez moi"})
    assert contested.json()["status"] == "CONTESTED"
    assert client.post(f"{T}/bookings/{booking['id']}/pay", headers=sender, json={}).status_code == 409
    fixed = client.post(f"{A}/bookings/{booking['id']}/contest", headers=admin,
                        json={"decision": "REWEIGH", "weight_kg": 5.2, "note": "Photo : 5,2 kg"})
    assert fixed.status_code == 200 and fixed.json()["status"] == "WEIGHED" and fixed.json()["amount"] == 5200


def test_console_exige_les_permissions_tinda(client):
    headers, _ = _signup(client, "+22890711051")
    assert client.get(f"{A}/overview", headers=headers).status_code in (401, 403)
    admin = _admin()
    body = client.get(f"{A}/overview", headers=admin).json()
    assert body["modules"] == {"tinda": False, "tinda_pro": False}


# ── Assimé K7 ──────────────────────────────────────────────────────────


def test_assime_renvoie_vers_tinda_seulement_quand_ouvert(client):
    seller, _ = _signup(client, "+22890711061")
    k7 = {"name": "2 × 32 kg dispo Paris → Lomé, 19 déc.", "price": "5000", "currency": "XOF"}
    # Fermé : le comportement du lot 1 ne change pas (ce titre passait).
    assert client.post("/api/v1/marketplace", json=k7, headers=seller).status_code == 200
    lot1 = client.post("/api/v1/marketplace", headers=seller,
                       json={"name": "10 kilos de bagage disponibles", "price": "5000", "currency": "XOF"})
    assert lot1.status_code == 422 and "redirect" not in lot1.json()["detail"]
    _set_module("tinda", True)
    refused = client.post("/api/v1/marketplace", json=k7, headers=seller)
    assert refused.status_code == 422
    assert refused.json()["detail"]["code"] == "kilos_refused" and refused.json()["detail"]["redirect"] == "tinda"


@pytest.mark.parametrize("perm", ["tinda.view", "tinda.manage"])
def test_permissions_declarees(perm):
    from app.core.permissions import ALL, ROLE_PERMISSIONS

    assert perm in ALL and perm in ROLE_PERMISSIONS[UserRole.ADMIN]
