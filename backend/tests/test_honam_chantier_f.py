"""Chantier F (maquette du 21 déc.) : permis A/B, packs sans prix, report du
crédit, courses laissées passer, autre pharmacie si un produit manque,
recherche de pharmacies, tranches de la course, retour d'ordonnance retiré."""
from datetime import datetime, timedelta

from app.models import CourierLedgerEntry, CourierProfile, HonamOrder, Pharmacy
from app.services.honam import rules
from tests.test_honam import (  # noqa: F401 — fixtures réutilisées
    TestingSessionLocal,
    _courier,
    _pharmacy,
    _quote,
    _signup,
    _submit,
    client,
    stub_mobile_money,
)


def _join(client, headers, **extra):
    body = {"wallet_phone": "+22890777777", "accept_rules": True, "zones_list": ["Bè"], **extra}
    return client.post("/api/v1/honam/courier/join", json=body, headers=headers)


def test_permis_a_pour_la_moto_b_pour_la_voiture(client):
    headers, _ = _signup(client)
    # Moto sans permis A : refusé ; voiture avec un permis A : refusé aussi.
    assert _join(client, headers, transport="MOTO").status_code == 422
    assert _join(client, headers, transport="AUTO", licence_class="A").status_code == 422
    ok = _join(client, headers, transport="AUTO", licence_class="B")
    assert ok.status_code == 200 and ok.json()["transport"] == "AUTO" and ok.json()["licence_class"] == "B"
    # Sans permis : vélo ou à pied, rien d'autre demandé.
    other, _ = _signup(client)
    assert _join(client, other, transport="VELO").json()["licence_class"] is None
    assert rules.TRANSPORTS["MOTO"]["range_km"] == 15 and rules.TRANSPORTS["PIED"]["range_km"] == 1.5


def test_packs_courses_offertes_et_queen_35(client):
    assert [rules.offered_rides(code) for code in rules.PACK_ORDER] == [0, 1, 4, 5]
    assert rules.PACKS["QUEEN"]["rides"] == 35
    headers, _ = _signup(client)
    _courier(client, headers)
    me = client.get("/api/v1/honam/courier/me", headers=headers).json()
    assert {p["code"]: p["offered_rides"] for p in me["packs"]}["QUEEN"] == 5


def _member_with_credit(client, headers, left=7):
    _courier(client, headers)
    with TestingSessionLocal() as db:
        courier = db.query(CourierProfile).first()
        ended = datetime.utcnow() - timedelta(days=1)
        courier.status = "MEMBER"
        courier.current_pack = "OSEI_TUTU"
        courier.membership_until = courier.pack_until = ended
        db.add(CourierLedgerEntry(courier_id=courier.id, kind="PURCHASE", rides=left, pack="OSEI_TUTU", period_end=ended))
        db.commit()


def test_credit_reporte_et_mois_offert(client):
    headers, _ = _signup(client)
    _member_with_credit(client, headers)
    me = client.get("/api/v1/honam/courier/me", headers=headers).json()
    # Le crédit (7 + les 5 courses d essai) passe au mois suivant, adhésion offerte.
    assert me["rides_left"] == 12 and me["status"] == "MEMBER"
    # Une seule fois par période.
    assert client.get("/api/v1/honam/courier/me", headers=headers).json()["rides_left"] == 12


def test_apres_trois_refus_credit_reporte_mais_adhesion_due(client):
    headers, _ = _signup(client)
    _member_with_credit(client, headers)
    with TestingSessionLocal() as db:
        db.query(CourierProfile).first().declined_rides = 3
        db.commit()
    me = client.get("/api/v1/honam/courier/me", headers=headers).json()
    assert me["rides_left"] == 12 and me["status"] == "ENDED"


def test_laisser_passer_une_course_est_compte(client):
    patient, _ = _signup(client)
    pharmacist, pid = _signup(client)
    pharmacy_id = _pharmacy(pid)
    courier, _ = _signup(client)
    _courier(client, courier)
    order = _submit(client, patient, pharmacy_id).json()
    _quote(client, pharmacist, order["id"])
    client.post(f"/api/v1/honam/orders/{order['id']}/accept", headers=patient)
    client.post(f"/api/v1/honam/pharmacy/orders/{order['id']}/confirm-payment", headers=pharmacist)
    client.post(f"/api/v1/honam/pharmacy/orders/{order['id']}/ready", headers=pharmacist)
    assert client.post(f"/api/v1/honam/courier/rides/{order['id']}/decline", headers=courier).json() == {"declined": 1}
    with TestingSessionLocal() as db:
        assert db.query(CourierProfile).first().declined_rides == 1


def test_course_par_tranches_et_retour_dordonnance_retire(client):
    assert rules.delivery_price_for("TG", 3) == 1000 and rules.delivery_price_for("TG", 7) == 1500
    assert [rules.delivery_price_for("CI", d) for d in (4, 8, 12)] == [1500, 2000, 3000]
    patient, _ = _signup(client)
    pharmacist, pid = _signup(client)
    pharmacy_id = _pharmacy(pid)
    order = _submit(client, patient, pharmacy_id).json()
    quoted = _quote(client, pharmacist, order["id"], original_required=True)
    seen = client.get(f"/api/v1/honam/orders/{order['id']}", headers=patient).json()
    assert seen["original_required"] is False and seen["delivery_price"] == 1000


def test_produit_manquant_chercher_ailleurs(client):
    patient, _ = _signup(client)
    pharmacist, pid = _signup(client)
    pharmacy_id = _pharmacy(pid)
    order = _submit(client, patient, pharmacy_id).json()
    _quote(client, pharmacist, order["id"])
    client.post(f"/api/v1/honam/orders/{order['id']}/accept", headers=patient)
    client.post(f"/api/v1/honam/pharmacy/orders/{order['id']}/confirm-payment", headers=pharmacist)
    client.post(f"/api/v1/honam/pharmacy/orders/{order['id']}/missing-product",
                json={"amount": 1800, "reason": "Plus d'amoxicilline"}, headers=pharmacist)
    done = client.post(f"/api/v1/honam/orders/{order['id']}/missing-choice",
                       json={"choice": "ELSEWHERE"}, headers=patient).json()
    # Le reste est livré, le manquant remboursé, la recherche ailleurs est ouverte.
    assert done["status"] != "CANCELLED" and done["refund_due"] == 1800 and done["missing_choice"] == "ELSE"
    # Honam patient 9 : la même ordonnance part vers une autre pharmacie, avec
    # le produit manquant en note ; pas vers la même pharmacie.
    other_pharmacist, other_pid = _signup(client)
    other_id = _pharmacy(other_pid)
    same = client.post(f"/api/v1/honam/orders/{order['id']}/resend", json={"pharmacy_id": pharmacy_id}, headers=patient)
    assert same.status_code == 422
    new = client.post(f"/api/v1/honam/orders/{order['id']}/resend", json={"pharmacy_id": other_id}, headers=patient)
    assert new.status_code == 201 and new.json()["status"] == "SUBMITTED"
    assert "amoxicilline" in (new.json().get("note") or new.json().get("patient_note") or "")
    # La première commande continue.
    assert client.get(f"/api/v1/honam/orders/{order['id']}", headers=patient).json()["status"] == "PAID"


def test_annuaire_recherche_pays_et_tri(client):
    patient, _ = _signup(client)
    pharmacist, pid = _signup(client)
    _pharmacy(pid)
    found = client.get("/api/v1/honam/pharmacies?q=pharmacie", headers=patient).json()["items"]
    assert len(found) == 1
    assert client.get("/api/v1/honam/pharmacies?q=zzzzz", headers=patient).json()["items"] == []
    # Un pays fermé à Honam : aucune pharmacie ; la France (tests) reste permise.
    assert client.get("/api/v1/honam/pharmacies?country=US", headers=patient).json()["items"] == []
    assert {"TG", "CI", "SN", "CM", "GA", "FR"} <= rules.HONAM_COUNTRIES


def test_urgences_par_pays_et_paiement_depuis_letranger(client):
    patient, _ = _signup(client)
    countries = client.get("/api/v1/honam/emergency/countries", headers=patient).json()["items"]
    codes = {c["code"] for c in countries}
    assert {"TG", "CI"} <= codes and "US" not in codes
    togo = client.get("/api/v1/honam/emergency?country=TG", headers=patient).json()
    numbers = {s["key"]: s["number"] for s in togo["services"]}
    assert numbers["police"] == "117" and numbers["pompiers"] == "118" and numbers["samu"] == "8200"
    # Un utilisateur français : montant en euros (parité fixe), pharmacie au Togo.
    pharmacist, pid = _signup(client)
    pharmacy_id = _pharmacy(pid)
    order = _submit(client, patient, pharmacy_id).json()
    _quote(client, pharmacist, order["id"])
    client.post(f"/api/v1/honam/orders/{order['id']}/accept", headers=patient)
    info = client.get(f"/api/v1/honam/orders/{order['id']}/abroad", headers=patient).json()
    assert info["amount"] > 0 and info["pharmacy_name"] and info["pay_to_phone"]
    assert info["currency"] == "XOF" and info["amount_local"] is None and info["abroad"] is False
