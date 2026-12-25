"""Pharmacie 5 et 15 (maquette du 21 déc.) : les montants des formules
s'affichent à titre d'information — prix de lancement, prix d'après et durée
de l'offre — sans rien à payer dans l'application. Côte d'Ivoire : prix
d'après non fixés (la maquette ne les donne pas)."""
from datetime import date, datetime

from app.core.countries import country_config
from app.models import Pharmacy
from app.services.honam import rules
from tests.test_honam import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _pharmacy,
    _signup,
    client,
    stub_mobile_money,
)
from tests.test_honam_pays_test import _signup_fr


def test_configuration_des_pays(client):
    with TestingSessionLocal() as db:
        for code in ("TG", "FR"):
            config = country_config(db, code)
            assert config["pharmacy_monthly_price_after"] == 10000
            assert config["pharmacy_yearly_price_after"] == 100000
            assert config["pharmacy_launch_months"] == 6
        ci = country_config(db, "CI")
        assert ci["pharmacy_monthly_price_after"] is None
        assert ci["pharmacy_yearly_price_after"] is None
        assert ci["pharmacy_launch_months"] == 6
        # Un pays sans configuration : rien de fixé.
        sn = country_config(db, "SN")
        assert sn["pharmacy_monthly_price_after"] is None and sn["pharmacy_launch_months"] is None
        assert rules.pharmacy_prices(db, "TG")["after"] == {"WETRI": 10000, "EPE": 100000}
        assert rules.pharmacy_prices(db, "CI")["after"] == {"WETRI": None, "EPE": None}


def test_le_meme_jour_six_mois_plus_tard():
    assert rules._add_months(datetime(2026, 10, 27, 9, 30), 6) == datetime(2027, 4, 27, 9, 30)
    assert rules._add_months(datetime(2026, 8, 31), 6) == datetime(2027, 2, 28)
    assert rules._add_months(datetime(2027, 8, 31), 6) == datetime(2028, 2, 29)


def test_abonnement_de_la_pharmacie_expose_les_prix_d_apres(client, stub_mobile_money):
    pharmacist, pid = _signup(client)
    _pharmacy(pid)
    sub = client.get("/api/v1/honam/pharmacy/me", headers=pharmacist).json()["subscription"]
    assert sub["prices_ht"] == {"WETRI": 5000, "EPE": 50000}
    assert sub["prices_after_ht"] == {"WETRI": 10000, "EPE": 100000}
    assert sub["launch_months"] == 6
    # Aucun paiement Wétri confirmé : la fin de l'offre ne se calcule pas.
    assert sub["launch_ends_on"] is None


def test_cote_d_ivoire_sans_prix_d_apres(client):
    pharmacist, pid = _signup(client)
    pharmacy_id = _pharmacy(pid)
    with TestingSessionLocal() as db:
        db.query(Pharmacy).filter(Pharmacy.id == pharmacy_id).update({"country": "CI"})
        db.commit()
    sub = client.get("/api/v1/honam/pharmacy/me", headers=pharmacist).json()["subscription"]
    assert sub["prices_ht"] == {"WETRI": 7500, "EPE": 75000}
    assert sub["prices_after_ht"] == {"WETRI": None, "EPE": None}
    assert sub["launch_months"] == 6 and sub["launch_ends_on"] is None


def test_fin_de_l_offre_datee_par_le_premier_paiement_wetri(client, stub_mobile_money):
    # Pays de test : le paiement Wétri est confirmé tout de suite.
    pharmacist, pid = _signup_fr(client)
    pharmacy_id = _pharmacy(pid)
    with TestingSessionLocal() as db:
        db.query(Pharmacy).filter(Pharmacy.id == pharmacy_id).update(
            {"country": "FR", "subscription_plan": None, "subscription_until": None})
        db.commit()
    # Un paiement ÉPÉ ne date pas l'offre Wétri.
    client.post("/api/v1/honam/pharmacy/subscribe", json={"plan": "EPE"}, headers=pharmacist)
    assert client.get("/api/v1/honam/pharmacy/me", headers=pharmacist).json()["subscription"]["launch_ends_on"] is None
    paid = client.post("/api/v1/honam/pharmacy/subscribe", json={"plan": "WETRI"}, headers=pharmacist).json()
    assert paid["status"] == "confirmed"
    sub = client.get("/api/v1/honam/pharmacy/me", headers=pharmacist).json()["subscription"]
    expected = rules._add_months(datetime.utcnow(), 6).date()
    assert date.fromisoformat(sub["launch_ends_on"]) == expected


def test_referencement_expose_les_prix_d_apres(client):
    pharmacist, _ = _signup(client)
    empty = client.get("/api/v1/honam/pharmacy/registration", headers=pharmacist).json()
    assert empty["prices_ht"] == {"WETRI": 5000, "EPE": 50000}
    assert empty["prices_after_ht"] == {"WETRI": 10000, "EPE": 100000}
    assert empty["launch_months"] == 6
