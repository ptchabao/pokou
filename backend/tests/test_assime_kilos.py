"""Décision du 21 déc. : Assimé refuse les annonces de kilos."""
from tests.test_assime_maquette import (  # noqa: F401  (fixtures réutilisées)
    _publish,
    _signup,
    client,
    stub_mobile_money,
)


def test_assime_refuse_les_annonces_de_kilos(client):
    seller, _ = _signup(client, "+22890700051")
    refused = client.post(
        "/api/v1/marketplace",
        json={"name": "10 kilos de bagage disponibles Paris-Lomé", "price": "5000", "currency": "XOF"},
        headers=seller,
    )
    assert refused.status_code == 422
    assert refused.json()["detail"]["code"] == "kilos_refused"
    assert _publish(client, seller, name="Valise rigide")["id"]
