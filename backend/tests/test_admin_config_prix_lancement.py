"""Console, écran Pays : les prix d'après l'offre de lancement des
pharmacies et sa durée (maquette du 21 déc., Pharmacie 5 et 15). Champs
facultatifs : absents, la valeur par défaut du pays reste ; `null`, non fixé."""
import json

import pytest

from app.models import SystemSetting, UserRole
from tests.test_admin_config import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _country_body,
    _signup,
    client,
)


def test_la_console_lit_les_prix_d_apres(client):
    admin, _ = _signup(client, "+22890600101", UserRole.ADMIN)
    tg = client.get("/api/v1/admin/countries/TG", headers=admin).json()
    assert tg["config"]["pharmacy_monthly_price_after"] == 10000
    assert tg["config"]["pharmacy_yearly_price_after"] == 100000
    assert tg["config"]["pharmacy_launch_months"] == 6
    assert tg["defaults"]["pharmacy_monthly_price_after"] == 10000
    ci = client.get("/api/v1/admin/countries/CI", headers=admin).json()
    assert ci["config"]["pharmacy_monthly_price_after"] is None
    assert ci["config"]["pharmacy_yearly_price_after"] is None
    assert ci["config"]["pharmacy_launch_months"] == 6


def test_la_console_enregistre_les_prix_d_apres(client):
    admin, _ = _signup(client, "+22890600102", UserRole.ADMIN)
    done = client.put("/api/v1/admin/countries/CI", json=_country_body(
        pharmacy_monthly_price_after=15000, pharmacy_yearly_price_after=150000, pharmacy_launch_months=3,
    ), headers=admin)
    assert done.status_code == 200, done.text
    config = done.json()["config"]
    assert config["pharmacy_monthly_price_after"] == 15000
    assert config["pharmacy_yearly_price_after"] == 150000
    assert config["pharmacy_launch_months"] == 3
    with TestingSessionLocal() as db:
        stored = json.loads(db.query(SystemSetting).filter(SystemSetting.key == "country.CI").one().value)
        assert stored["pharmacy_monthly_price_after"] == 15000

    # `null` envoyé : le prix n'est plus fixé, même au Togo où il l'est par défaut.
    cleared = client.put("/api/v1/admin/countries/TG", json=_country_body(
        pharmacy_monthly_price_after=None, pharmacy_yearly_price_after=None,
    ), headers=admin).json()["config"]
    assert cleared["pharmacy_monthly_price_after"] is None
    assert cleared["pharmacy_yearly_price_after"] is None
    # Absent (ancienne console) : la valeur par défaut du pays reste.
    assert cleared["pharmacy_launch_months"] == 6
    kept = client.put("/api/v1/admin/countries/TG", json=_country_body(), headers=admin).json()["config"]
    assert kept["pharmacy_monthly_price_after"] == 10000 and kept["pharmacy_launch_months"] == 6


@pytest.mark.parametrize("patch_", [
    {"pharmacy_monthly_price_after": -1},
    {"pharmacy_yearly_price_after": "100000"},
    {"pharmacy_launch_months": 61},
    {"pharmacy_launch_months": 2.5},
])
def test_la_console_valide_les_prix_d_apres(client, patch_):
    admin, _ = _signup(client, "+22890600103", UserRole.ADMIN)
    assert client.put("/api/v1/admin/countries/TG", json=_country_body(**patch_), headers=admin).status_code == 422
