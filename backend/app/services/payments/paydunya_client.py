"""PayDunya — le seul fournisseur mobile money de Pokou (Orange Money, Wave,
Moov, MTN, T-Money, Flooz…). La carte reste chez Stripe.

API « Paiement avec redirection » (PAR), documentation HTTP/JSON :
https://developers.paydunya.com/doc/FR/http_json

- `POST {base}/checkout-invoice/create` crée une facture ; la réponse porte
  `response_code` (« 00 » = succès), `response_text` (l'adresse de la page
  de paiement) et `token` (le jeton de facture).
- PayDunya ramène l'acheteur vers `return_url?token=…` (ou `cancel_url`) et
  POSTe l'IPN sur `callback_url`, en `application/x-www-form-urlencoded`,
  sous l'index `data` (`data[hash]`, `data[status]`, `data[invoice][token]`…).
- `GET {base}/checkout-invoice/confirm/{jeton}` relit la facture : `status`
  vaut `pending`, `completed`, `cancelled` ou `failed`.
- Base : `https://app.paydunya.com/sandbox-api/v1` (test) ou
  `https://app.paydunya.com/api/v1` (live) ; en-têtes `PAYDUNYA-MASTER-KEY`,
  `PAYDUNYA-PRIVATE-KEY`, `PAYDUNYA-TOKEN`.

Configuration : console (page « Paiements ») puis variables
d'environnement en repli — voir `paydunya_settings`. Relue à chaque appel.

Sécurité de l'IPN : `data[hash]` est le SHA-512 de la clé principale,
CONSTANT pour toutes les notifications. Il est comparé en temps constant,
puis l'état, le montant et le mode sont RELUS chez PayDunya (`confirm`)
avant d'accorder quoi que ce soit : un hash fuité ne suffit pas à confirmer
un paiement jamais réglé.
"""
import hashlib
import hmac
import json
import logging
from typing import Any, Mapping, Optional
from urllib.parse import parse_qsl

import httpx

from app.core.config import get_settings
from app.services.payments import paydunya_settings
from app.services.payments.base import (
    STATUS_FAILED, STATUS_PAID, STATUS_PENDING, CheckoutRequest, CheckoutSession, PaymentProviderError,
    ProviderEvent, WebhookVerificationError,
)

logger = logging.getLogger(__name__)

NAME = "paydunya"
_STATUSES = {"completed": STATUS_PAID, "pending": STATUS_PENDING, "cancelled": STATUS_FAILED, "failed": STATUS_FAILED}

#: Les achats dont le nom du payeur sert de vérification d'identité (Pokou
#: certifié). Leur facture n'est PAS pré-remplie avec le nom du compte :
#: sinon PayDunya nous renverrait notre propre saisie comme « nom du
#: payeur », et la comparaison avec le nom déclaré serait toujours vraie.
NAME_CHECK_KINDS = frozenset({"CERTIFIED_SUBSCRIPTION"})

#: Montant de la facture d'essai de « Tester la connexion » (jamais payée :
#: PayDunya l'annule d'elle-même au bout de 24 h).
TEST_INVOICE_AMOUNT = 200


def _form_to_nested(pairs: list[tuple[str, str]]) -> dict[str, Any]:
    """`data[invoice][token]=x` → {"data": {"invoice": {"token": "x"}}}."""
    root: dict[str, Any] = {}
    for key, value in pairs:
        parts = key.replace("]", "").split("[")
        node = root
        for part in parts[:-1]:
            node = node.setdefault(part, {})
            if not isinstance(node, dict):
                break
        else:
            node[parts[-1]] = value
    return root


def _amount(value: Any) -> Optional[int]:
    """« 42300 », 42300 ou « 42300.00 » → 42300 ; None si illisible."""
    try:
        number = float(str(value).strip())
    except (TypeError, ValueError):
        return None
    return int(number) if number == int(number) else None


def _post_invoice(config: paydunya_settings.PayDunyaConfig, payload: dict[str, Any]) -> dict[str, Any]:
    try:
        response = httpx.post(f"{config.base_url}/checkout-invoice/create", json=payload,
                              headers=config.headers(), timeout=15)
        body = response.json()
    except (httpx.HTTPError, ValueError) as exc:
        raise PaymentProviderError("PayDunya injoignable") from exc
    if not isinstance(body, dict):
        raise PaymentProviderError("Réponse PayDunya illisible")
    if response.status_code >= 400 or str(body.get("response_code")) != "00" or not body.get("token"):
        raise PaymentProviderError(f"PayDunya a refusé la facture ({body.get('response_text')})")
    return body


def _get_confirm(config: paydunya_settings.PayDunyaConfig, token: str) -> dict[str, Any]:
    try:
        response = httpx.get(f"{config.base_url}/checkout-invoice/confirm/{token}", headers=config.headers(),
                             timeout=15)
        body = response.json()
    except (httpx.HTTPError, ValueError) as exc:
        raise PaymentProviderError("PayDunya injoignable") from exc
    if not isinstance(body, dict) or str(body.get("response_code")) != "00":
        text = body.get("response_text") if isinstance(body, dict) else None
        raise PaymentProviderError(f"Facture PayDunya introuvable ({text})")
    return body


class PayDunyaProvider:
    name = NAME

    def config(self, db=None) -> paydunya_settings.PayDunyaConfig:
        return paydunya_settings.load(db)

    def is_configured(self, db=None) -> bool:
        return self.config(db).is_configured()

    def build_invoice(self, request: CheckoutRequest, store_name: str) -> dict[str, Any]:
        """Le corps de `checkout-invoice/create`, tel que la documentation le
        décrit (`invoice`, `store`, `actions`, `custom_data`)."""
        invoice: dict[str, Any] = {
            # FCFA entiers : PayDunya facture en francs CFA, sans décimales.
            "total_amount": int(request.amount),
            "description": (request.description or request.kind)[:255],
        }
        # Pré-remplissage de la page : un nœud ENFANT de `invoice` (et non de
        # la racine, où PayDunya l'ignore).
        customer: dict[str, str] = {}
        if request.customer_name and request.kind not in NAME_CHECK_KINDS:
            customer["name"] = request.customer_name[:100]
        if request.customer_email:
            customer["email"] = request.customer_email
        if request.customer_phone:
            customer["phone"] = request.customer_phone
        if customer:
            invoice["customer"] = customer
        actions = {"cancel_url": request.cancel_url, "return_url": request.success_url}
        if request.callback_url:
            actions["callback_url"] = request.callback_url
        return {
            "invoice": invoice,
            "store": {"name": store_name[:100], "website_url": f"https://{get_settings().site_host}"},
            "actions": actions,
            # Rendu tel quel par `confirm` (et dans l'IPN) : rattache la
            # facture au paiement Pokou.
            "custom_data": {"payment_id": request.payment_id, "kind": request.kind},
        }

    def create_checkout(self, db, request: CheckoutRequest) -> CheckoutSession:
        config = self.config(db)
        if not config.is_configured():
            raise PaymentProviderError("PayDunya n'est pas configuré")
        # XOF et XAF sont à parité (655,957 pour un euro) : même montant.
        if request.currency not in ("XOF", "XAF"):
            raise PaymentProviderError(f"PayDunya ne facture pas en {request.currency}")
        body = _post_invoice(config, self.build_invoice(request, config.store_name))
        return CheckoutSession(provider=NAME, reference=body["token"], redirect_url=body.get("response_text"),
                               raw={**body, "mode": config.mode})

    def _event_from(self, data: Mapping[str, Any], event_id: str, kind: str) -> ProviderEvent:
        invoice = data.get("invoice") or {}
        custom = data.get("custom_data") or {}
        customer = data.get("customer") or {}
        token = invoice.get("token") or data.get("token")
        status = _STATUSES.get(str(data.get("status") or "").lower(), STATUS_PENDING)
        payment_id = custom.get("payment_id")
        try:
            payment_id = int(payment_id) if payment_id is not None else None
        except (TypeError, ValueError):
            payment_id = None
        return ProviderEvent(
            provider=NAME, event_id=event_id, type=kind, payment_id=payment_id, reference=token,
            status=status, payer_name=(customer.get("name") or None) if isinstance(customer, dict) else None,
            # La documentation ne renvoie pas le canal choisi (`mode` y vaut
            # « test » ou « live », ce n'est pas l'opérateur).
            payer_operator=None,
            data=dict(data),
        )

    def parse_webhook(self, body: bytes, headers: Mapping[str, str], db=None) -> ProviderEvent:
        master = self.config(db).master_key
        if not master:
            raise WebhookVerificationError("PayDunya non configuré")
        content_type = (headers.get("content-type") or "").lower()
        if "json" in content_type:
            try:
                parsed = json.loads(body or b"{}")
            except ValueError as exc:
                raise WebhookVerificationError("Corps illisible") from exc
            data = parsed.get("data", parsed) if isinstance(parsed, dict) else {}
        else:
            data = _form_to_nested(parse_qsl(body.decode("utf-8", "replace"), keep_blank_values=True)).get("data", {})
        if not isinstance(data, dict):
            raise WebhookVerificationError("Corps illisible")
        expected = hashlib.sha512(master.encode()).hexdigest()
        if not hmac.compare_digest(str(data.get("hash") or "").lower().encode(), expected.encode()):
            raise WebhookVerificationError("Hash PayDunya invalide")
        event = self._event_from(data, "", "ipn")
        if not event.reference:
            raise WebhookVerificationError("Jeton de facture absent")
        # PayDunya n'a pas d'identifiant d'évènement : le couple jeton/état
        # en tient lieu (un même état rappelé deux fois est un doublon).
        event.event_id = f"{event.reference}:{event.status}"
        return event

    def fetch_status(self, reference: str, db=None) -> ProviderEvent:
        config = self.config(db)
        if not config.is_configured():
            raise PaymentProviderError("PayDunya n'est pas configuré")
        body = _get_confirm(config, reference)
        invoice = body.setdefault("invoice", {})
        if not isinstance(invoice, dict):
            invoice = body["invoice"] = {}
        invoice.setdefault("token", reference)
        event = self._event_from(body, f"{reference}:confirm", "confirm")
        event.data["total_amount"] = _amount(invoice.get("total_amount"))
        event.data["expected_mode"] = config.mode
        return event

    def test_connection(self, db=None, config: Optional[paydunya_settings.PayDunyaConfig] = None) -> dict[str, Any]:
        """« Tester la connexion » : crée une facture d'essai de 200 FCFA, jamais
        payée (PayDunya l'annule d'elle-même au bout de 24 h), puis la relit.
        Aucun débit, ni en test ni en live. Ne renvoie aucun secret."""
        config = config or self.config(db)
        if not config.is_configured():
            return {"ok": False, "mode": config.mode, "message": "Clés PayDunya incomplètes"}
        payload = {
            "invoice": {"total_amount": TEST_INVOICE_AMOUNT,
                        "description": "Test de connexion Pokou (facture non payée)"},
            "store": {"name": config.store_name[:100]},
            "custom_data": {"pokou_connection_test": True},
        }
        try:
            body = _post_invoice(config, payload)
            confirmed = _get_confirm(config, body["token"])
        except PaymentProviderError as exc:
            logger.warning("Test de connexion PayDunya (%s) en échec : %s", config.mode, exc)
            return {"ok": False, "mode": config.mode, "message": str(exc)}
        return {
            "ok": True, "mode": config.mode,
            "message": f"Clés valides en mode {config.mode} : facture d'essai créée puis relue "
                       f"(état « {confirmed.get('status') or 'pending'} »), jamais payée.",
        }


provider = PayDunyaProvider()
