"""Décisions du 28 décembre : prix de Pokou certifié et TVA par pays.

- 590 FCFA HT par mois ou 5 900 FCFA par an ; 2,99 € HT ou 29,99 € HT hors
  de la zone franc ;
- TVA ajoutée là où la loi l'exige (BM-10) : aucune au Togo, 18 % en Côte
  d'Ivoire (à confirmer), taux de l'État membre pour un particulier de l'UE ;
- la carte débite le prix FIXÉ en euros, pas la conversion du franc CFA.
"""
from datetime import datetime
from types import SimpleNamespace
from unittest.mock import patch

import stripe

from app.core.config import get_settings
from app.core.countries import country_config
from app.models import MarketplacePayment, SystemSetting, User
from app.services.certified.invoice import render_invoice
from app.services.payments import checkout
from tests.test_certified import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _signup,
    client,
    stub_mobile_money,
)


def _plans(client, headers):
    response = client.get("/api/v1/certified/offer", headers=headers)
    assert response.status_code == 200
    return {p["code"]: p for p in response.json()["plans"]}


def _open_certified(country: str):
    with TestingSessionLocal() as db:
        db.add(SystemSetting(key=f"country.{country}",
                             value='{"modules": ["discussions", "kory", "certified"]}'))
        db.commit()


def test_aucune_tva_au_togo(client):
    with TestingSessionLocal() as db:
        assert country_config(db, "TG")["vat_rate"] == 0
        # Le pays de test garde les tarifs du Togo.
        assert country_config(db, "FR")["vat_rate"] == 0
        assert country_config(db, "CI")["vat_rate"] == 0.18
        # Un particulier de l'UE : la TVA de son pays.
        assert country_config(db, "DE")["vat_rate"] == 0.19
        assert country_config(db, "BE")["vat_rate"] == 0.21


def test_prix_du_28_decembre_au_togo(client):
    headers, _ = _signup(client, "+22890280001", "Ama Mensah")
    plans = _plans(client, headers)
    monthly, yearly = plans["PARTICULIER_MONTHLY"], plans["PARTICULIER_YEARLY"]
    assert (monthly["price_ht"], monthly["price_ttc"], monthly["vat_rate"]) == (590, 590, 0)
    assert (yearly["price_ht"], yearly["price_ttc"]) == (5900, 5900)
    assert monthly["currency"] == "XOF" and monthly["price_ttc_eur"] is None
    payment = client.post("/api/v1/certified/subscribe", json={"plan": "PARTICULIER_MONTHLY"}, headers=headers).json()
    assert payment["amount"] == 590
    with TestingSessionLocal() as db:
        row = db.get(MarketplacePayment, payment["payment_id"])
        assert row.metadata_json["vat_rate"] == 0 and "amount_eur_cents" not in row.metadata_json


def test_tva_de_18_pour_cent_en_cote_d_ivoire(client):
    headers, _ = _signup(client, "+2250700280002", "Kouadio Yao")
    plans = _plans(client, headers)
    assert plans["PARTICULIER_MONTHLY"]["price_ht"] == 590
    assert plans["PARTICULIER_MONTHLY"]["price_ttc"] == 696  # 590 × 1,18
    payment = client.post("/api/v1/certified/subscribe", json={"plan": "PARTICULIER_YEARLY"}, headers=headers).json()
    assert payment["amount"] == 6962  # 5 900 × 1,18


def test_prix_en_euros_hors_zone_franc(client):
    _open_certified("DE")
    headers, _ = _signup(client, "+4915112800003", "Kofi Mensah")
    plans = _plans(client, headers)
    monthly, yearly = plans["PARTICULIER_MONTHLY"], plans["PARTICULIER_YEARLY"]
    assert monthly["currency"] == "EUR" and monthly["vat_rate"] == 0.19
    assert (monthly["price_ht_eur"], monthly["price_ttc_eur"]) == (299, 356)  # 2,99 € HT + 19 %
    assert (yearly["price_ht_eur"], yearly["price_ttc_eur"]) == (2999, 3569)
    payment = client.post("/api/v1/certified/subscribe", json={"plan": "PARTICULIER_MONTHLY"}, headers=headers).json()
    with TestingSessionLocal() as db:
        row = db.get(MarketplacePayment, payment["payment_id"])
        assert row.metadata_json["amount_eur_cents"] == 356 and row.metadata_json["price_ht_eur"] == 299
        # Le registre garde l'équivalent en francs CFA (parité fixe, arrondi
        # au franc supérieur) pour le mobile money.
        assert row.amount == 2336


def test_la_carte_debite_le_prix_fixe_en_euros(client, monkeypatch):
    _open_certified("DE")
    headers, user_id = _signup(client, "+4915112800004", "Kofi Mensah")
    payment = client.post("/api/v1/certified/subscribe", json={"plan": "PARTICULIER_MONTHLY"}, headers=headers).json()
    settings = get_settings()
    monkeypatch.setattr(settings, "stripe_secret_key", "sk_test_simule")
    monkeypatch.setattr(settings, "payment_checkout_mode", "web")
    with TestingSessionLocal() as db, \
            patch.object(stripe.Price, "list", return_value=SimpleNamespace(data=[])), \
            patch.object(stripe.Product, "retrieve", return_value=SimpleNamespace(id="p")), \
            patch.object(stripe.Price, "create", return_value=SimpleNamespace(id="price_eur")) as price_create, \
            patch.object(stripe.checkout.Session, "create",
                         return_value=SimpleNamespace(id="cs_eur", url="https://checkout.stripe.com/c/pay/e")):
        row = db.get(MarketplacePayment, payment["payment_id"])
        row.status = "PENDING"
        checkout.start_checkout(db, row, "card", db.get(User, user_id))
        assert price_create.call_args.kwargs["currency"] == "eur"
        assert price_create.call_args.kwargs["unit_amount"] == 356
        assert row.metadata_json["charged_amount"] == 356 and row.metadata_json["charged_currency"] == "EUR"


def test_kory_plus_sans_tva_au_togo(client):
    from app.api.v1.kory.kory import _plus_fee

    with TestingSessionLocal() as db:
        organizer = User(phone="+22890280005", full_name="Afi", is_active=True)
        db.add(organizer)
        db.commit()
        fee = _plus_fee(db, SimpleNamespace(organizer_id=organizer.id))
        assert fee["amount_ttc"] == fee["amount_ht"]


def test_facture_sans_tva_au_togo_et_en_euros():
    pdf = render_invoice(number="PC-000001", issued_at=datetime(2026, 12, 28), customer="Ama Mensah",
                         label="Pokou certifié — Particulier, mensuel", price_ht=590, vat_rate=0, total_ttc=590)
    assert pdf.startswith(b"%PDF")
    pdf_eur = render_invoice(number="PC-000002", issued_at=datetime(2026, 12, 28), customer="Kofi Mensah",
                             label="Pokou certifié — Particulier, mensuel", price_ht=299, vat_rate=0.19,
                             total_ttc=356, currency="EUR")
    assert pdf_eur.startswith(b"%PDF")
