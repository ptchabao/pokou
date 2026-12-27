"""Garde-fous globaux de la suite de tests.

Le stockage objet (MinIO) est configuré dans api/.env. Sans ce fichier, un
`pytest` lancé depuis le dossier api chargerait ce .env, et les suites qui
déposent des pièces jointes (test_pokou_messaging, test_pokou_status,
test_pokou_groups, test_pokou_calls) écriraient dans le bucket de
PRODUCTION. On neutralise donc les identifiants avant que `Settings` ne soit
construit : les tests écrivent sur le disque local, sauf ceux qui injectent
eux-mêmes des réglages (voir test_media_object_storage.py, qui utilise un S3
simulé par moto).

Les variables d'environnement ont priorité sur le .env dans
pydantic-settings, donc les vider ici suffit.
"""
import os

# Stockage objet.
for _key in ("S3_ENDPOINT_URL", "S3_ACCESS_KEY", "S3_SECRET_KEY"):
    os.environ[_key] = ""

# Passerelle WhatsApp. `generate_and_send_otp` envoie désormais le code par
# WhatsApp en plus du SMS, et le helper `_signup` de la quasi-totalité des
# suites passe par cette fonction : sans ce garde-fou, un `pytest` complet
# enverrait des centaines de messages à la VRAIE passerelle avec des numéros
# de test — quota gaspillé, journaux pollués, et un envoi massif de textes
# identiques vers des numéros inconnus est exactement ce que WhatsApp
# considère comme du spam.
#
# Neutraliser Twilio ET l'URL de passerelle : send_whatsapp essaie Twilio
# d'abord, et ne renonce (retour immédiat, sans réseau ni retry) que si les
# deux sont vides. Les tests qui vérifient send_whatsapp lui-même
# réinjectent leur propre configuration.
for _key in (
    "WHATSAPP_SERVICE_URL",
    "WHATSAPP_GATEWAY_SECRET",
    "TWILIO_ACCOUNT_SID",
    "TWILIO_AUTH_TOKEN",
    "TWILIO_WHATSAPP_FROM",
):
    os.environ[_key] = ""

# Twilio Verify : jamais depuis la suite. Les tests qui le couvrent
# (test_twilio_verify.py) le réactivent avec un Twilio simulé.
os.environ["TWILIO_VERIFY_ENABLED"] = "false"

# Paiements : aucune clé réelle ne doit atteindre la suite (le .env de
# développement porte des clés Stripe de test). Les suites des modules
# testent le parcours mobile money direct, celui qu'elles simulent ;
# test_payments_providers.py et test_payment_site.py couvrent la page web,
# Stripe et PayDunya avec des réponses simulées, test_paygate.py PayGate.
for _key in (
    "STRIPE_SECRET_KEY",
    "STRIPE_PUBLISHABLE_KEY",
    "STRIPE_WEBHOOK_SECRET",
    "STRIPE_CONNECT_WEBHOOK_SECRET",
    "PAYDUNYA_MASTER_KEY",
    "PAYDUNYA_PRIVATE_KEY",
    "PAYDUNYA_TOKEN",
    "PAYGATE_AUTH_TOKEN",
    "PAYGATE_PAYMENT_LINK_ID",
):
    os.environ[_key] = ""
os.environ["MOBILE_MONEY_PROVIDER"] = "auto"
os.environ["STRIPE_CONNECT_ENABLED"] = "false"
os.environ["PAYMENT_CHECKOUT_MODE"] = "direct"


# Push : l'envoi FCM part normalement dans un thread, sans que la requête
# l'attende. Les tests, eux, vérifient le résultat tout de suite.
os.environ["PUSH_DISPATCH_INLINE"] = "true"


import pytest  # noqa: E402


@pytest.fixture(autouse=True)
def _rate_limit_per_test(request, monkeypatch):
    """Un compteur de débit par test, pour l'application principale.

    Toute la suite parle à l'API depuis la même « source » (testclient) : au
    fil des fichiers, le plafond de l'authentification (240 requêtes par
    fenêtre) finissait par refuser les inscriptions d'un test sans rapport,
    selon l'ordre d'exécution. Chaque test garde son plafond — test_rate_limit
    vérifie le plafond lui-même, avec sa propre application.
    """
    from app.middleware import rate_limit

    original = rate_limit.client_key
    test_id = request.node.nodeid
    monkeypatch.setattr(rate_limit, "client_key", lambda req: f"{original(req)}|{test_id}")


# Les clients de test se présentent comme l'APPLICATION (en-tête
# X-Pokou-Crypto) : depuis le 27 déc. 2026, seule l'application crée un compte
# par code SMS. Un test qui simule un client web passe `{"X-Pokou-Crypto": ""}`.
import starlette.testclient as _starlette_testclient

_original_testclient_init = _starlette_testclient.TestClient.__init__


def _testclient_init_as_app(self, *args, headers=None, **kwargs):
    merged = {"X-Pokou-Crypto": "2"}
    merged.update(headers or {})
    _original_testclient_init(self, *args, headers=merged, **kwargs)


_starlette_testclient.TestClient.__init__ = _testclient_init_as_app


import pytest as _pytest


@_pytest.fixture(autouse=True)
def _otp_ip_counters_reset():
    """Le plafond de codes par IP (otp_guard) compte en mémoire pendant les
    tests, et tous les clients de test partagent la même adresse : il repart
    de zéro à chaque test."""
    from app.services.auth import otp_guard

    otp_guard._redis_checked, otp_guard._redis = True, None
    otp_guard._local.clear()
    yield
    otp_guard._local.clear()
