"""PayDunya — mobile money UEMOA (Orange Money, Wave, Moov, MTN, T-Money…).

API « checkout-invoice » (https://developers.paydunya.com) : on crée une
facture, PayDunya renvoie l'adresse de sa page de paiement et un jeton ; à
l'issue, PayDunya appelle notre `callback_url` (IPN) et ramène l'acheteur
vers `return_url?token=…`.

Configuration par variables : PAYDUNYA_MASTER_KEY, PAYDUNYA_PRIVATE_KEY,
PAYDUNYA_TOKEN, PAYDUNYA_MODE (test|live). Fournisseur désactivé si l'une
des trois clés manque — le mobile money retombe alors sur Semoa.

L'IPN arrive en formulaire (`data[hash]`, `data[status]`,
`data[invoice][token]`…). `data[hash]` est le SHA-512 de la clé principale :
c'est la seule preuve d'origine que PayDunya fournit, d'où une seconde
précaution — l'état est RELU auprès de PayDunya (`confirm/{jeton}`) avant
toute confirmation, pour qu'un hash fuité ne suffise pas à confirmer un
paiement jamais réglé.
"""
import hashlib
import hmac
import logging
from typing import Any, Mapping
from urllib.parse import parse_qsl

import httpx

from app.core.config import get_settings
from app.services.payments.base import (
    STATUS_FAILED, STATUS_PAID, STATUS_PENDING, CheckoutRequest, CheckoutSession, PaymentProviderError,
    ProviderEvent, WebhookVerificationError,
)

logger = logging.getLogger(__name__)

NAME = "paydunya"
_BASE_URLS = {
    "test": "https://app.paydunya.com/sandbox-api/v1",
    "live": "https://app.paydunya.com/api/v1",
}
_STATUSES = {"completed": STATUS_PAID, "pending": STATUS_PENDING, "cancelled": STATUS_FAILED, "failed": STATUS_FAILED}


def _base_url() -> str:
    mode = (get_settings().paydunya_mode or "test").lower()
    return _BASE_URLS["live" if mode == "live" else "test"]


def _headers() -> dict[str, str]:
    s = get_settings()
    return {
        "PAYDUNYA-MASTER-KEY": s.paydunya_master_key,
        "PAYDUNYA-PRIVATE-KEY": s.paydunya_private_key,
        "PAYDUNYA-TOKEN": s.paydunya_token,
        "Content-Type": "application/json",
    }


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


class PayDunyaProvider:
    name = NAME

    def is_configured(self) -> bool:
        s = get_settings()
        return bool(s.paydunya_master_key and s.paydunya_private_key and s.paydunya_token)

    def create_checkout(self, db, request: CheckoutRequest) -> CheckoutSession:
        # Les factures PayDunya sont libellées en francs CFA : XOF et XAF
        # sont à parité (655,957 pour un euro), le montant est donc le même.
        if request.currency not in ("XOF", "XAF"):
            raise PaymentProviderError(f"PayDunya ne facture pas en {request.currency}")
        payload: dict[str, Any] = {
            "invoice": {"total_amount": int(request.amount), "description": request.description[:255]},
            "store": {"name": "Pokou", "website_url": f"https://{get_settings().site_host}"},
            "actions": {
                "cancel_url": request.cancel_url,
                "return_url": request.success_url,
                **({"callback_url": request.callback_url} if request.callback_url else {}),
            },
            # Rendu tel quel dans l'IPN et dans `confirm` : c'est ce qui
            # rattache la facture au paiement Pokou.
            "custom_data": {"payment_id": request.payment_id, "kind": request.kind},
        }
        if request.customer_phone or request.customer_name:
            payload["customer"] = {
                **({"phone": request.customer_phone} if request.customer_phone else {}),
                **({"name": request.customer_name} if request.customer_name else {}),
            }
        try:
            response = httpx.post(f"{_base_url()}/checkout-invoice/create", json=payload, headers=_headers(), timeout=15)
            body = response.json()
        except (httpx.HTTPError, ValueError) as exc:
            raise PaymentProviderError("PayDunya injoignable") from exc
        if response.status_code >= 400 or str(body.get("response_code")) != "00" or not body.get("token"):
            raise PaymentProviderError(f"PayDunya a refusé la facture ({body.get('response_text')})")
        return CheckoutSession(provider=NAME, reference=body["token"], redirect_url=body.get("response_text"), raw=body)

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
            status=status, payer_name=customer.get("name") or None,
            # Le canal choisi chez PayDunya (« orange-money-senegal »…), quand
            # il est renvoyé.
            payer_operator=(data.get("mode") or data.get("payment_method") or None),
            data=dict(data),
        )

    def parse_webhook(self, body: bytes, headers: Mapping[str, str]) -> ProviderEvent:
        master = get_settings().paydunya_master_key
        if not master:
            raise WebhookVerificationError("PayDunya non configuré")
        content_type = (headers.get("content-type") or "").lower()
        if "json" in content_type:
            import json

            try:
                parsed = json.loads(body or b"{}")
            except ValueError as exc:
                raise WebhookVerificationError("Corps illisible") from exc
            data = parsed.get("data", parsed)
        else:
            data = _form_to_nested(parse_qsl(body.decode("utf-8", "replace"), keep_blank_values=True)).get("data", {})
        expected = hashlib.sha512(master.encode()).hexdigest()
        if not hmac.compare_digest(str(data.get("hash") or ""), expected):
            raise WebhookVerificationError("Hash PayDunya invalide")
        event = self._event_from(data, "", "ipn")
        # PayDunya n'a pas d'identifiant d'évènement : le couple jeton/état
        # en tient lieu (un même état rappelé deux fois est un doublon).
        event.event_id = f"{event.reference}:{event.status}"
        return event

    def fetch_status(self, reference: str) -> ProviderEvent:
        try:
            response = httpx.get(f"{_base_url()}/checkout-invoice/confirm/{reference}", headers=_headers(), timeout=15)
            body = response.json()
        except (httpx.HTTPError, ValueError) as exc:
            raise PaymentProviderError("PayDunya injoignable") from exc
        if str(body.get("response_code")) != "00":
            raise PaymentProviderError(f"Facture PayDunya introuvable ({body.get('response_text')})")
        body.setdefault("invoice", {}).setdefault("token", reference)
        return self._event_from(body, f"{reference}:confirm", "confirm")


provider = PayDunyaProvider()
