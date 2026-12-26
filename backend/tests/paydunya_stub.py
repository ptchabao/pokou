"""PayDunya simulé, pour les suites qui ouvrent un paiement mobile money.

PayDunya est le seul fournisseur mobile money (Semoa est retiré). Les suites
des modules vérifient ce que Pokou fait d'un paiement CONFIRMÉ, pas la
passerelle : ce double pose des clés de test (variables d'environnement
simulées) et remplace l'appel `checkout-invoice/create` — aucun appel réseau.

`gateway.create_invoice` reçoit le corps JSON de chaque facture ; le jeton
rendu vaut `pd-test-{payment_id}`.
"""
from contextlib import contextmanager
from unittest.mock import MagicMock, patch


@contextmanager
def simulated_paydunya(payment_url: str = "https://exemple.test/payer"):
    from app.core.config import get_settings
    from app.services.payments import paydunya_client

    settings = get_settings()
    gateway = MagicMock()

    def _create(payload):
        payment_id = (payload.get("custom_data") or {}).get("payment_id")
        return {"response_code": "00", "response_text": payment_url, "description": "Checkout Invoice Created",
                "token": f"pd-test-{payment_id}"}

    gateway.create_invoice.side_effect = _create
    with patch.object(settings, "paydunya_master_key", "test-master-simule"), \
            patch.object(settings, "paydunya_private_key", "test_private_simule"), \
            patch.object(settings, "paydunya_token", "test_token_simule"), \
            patch.object(settings, "paydunya_mode", "test"), \
            patch.object(paydunya_client, "_post_invoice", lambda config, payload: gateway.create_invoice(payload)):
        yield gateway
