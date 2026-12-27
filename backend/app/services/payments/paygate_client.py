"""PayGate Global — le mobile money du Togo (Flooz, T-Money).

Deux parcours, sur la page pokou.app/paiement :

- **direct** : `POST https://paygateglobal.com/api/v1/pay` (JSON :
  `auth_token`, `phone_number`, `amount`, `description`, `identifier`,
  `network` = FLOOZ | TMONEY). Le client valide sur son téléphone ; la page
  relit l'état. Réponse : `tx_reference` et `status` (0 = transaction
  enregistrée ; tout autre code est un échec) ;
- **redirection** : `GET https://paygateglobal.com/v1/page?token=<identifiant
  de lien>&amount=…&description=…&identifier=…`. Le `token` est
  l'« identifiant de lien de paiement » du profil, PUBLIC — jamais la clé API.

Confirmation : PayGate POSTe une notification (IPN) à l'URL de rappel du
profil, SANS AUCUNE SIGNATURE. Son contenu ne vaut rien : à chaque IPN, l'état
est RELU par `POST /api/v2/status` (`auth_token`, `identifier`) — 0 réussi,
2 en cours, 4 expiré, 6 annulé — et le paiement n'est accordé que si le statut
relu vaut 0 ET que le montant correspond (voir checkout.py).

La clé API (`auth_token`) ne part que dans le CORPS JSON des appels à
PayGate : jamais dans une URL, jamais dans un journal, jamais dans un message
d'erreur (voir `_safe`). PayGate ne fournit pas le nom du payeur.
"""
import json
import logging
import re
import secrets
from typing import Any, Mapping, Optional
from urllib.parse import parse_qsl, urlencode

import httpx

from app.services.payments import paygate_settings
from app.services.payments.base import (
    STATUS_FAILED, STATUS_PAID, STATUS_PENDING, CheckoutRequest, CheckoutSession, PaymentProviderError,
    ProviderEvent, WebhookVerificationError,
)

logger = logging.getLogger(__name__)

NAME = "paygate"

#: Réseaux acceptés par `/api/v1/pay` → libellé de la page.
NETWORKS = {"FLOOZ": "Flooz", "TMONEY": "T-Money"}

#: Préfixes des numéros mobiles du Togo (8 chiffres) : Togocel (T-Money) et
#: Moov Africa (Flooz). Sert à PRÉ-SÉLECTIONNER le réseau ; le client choisit.
_TMONEY_PREFIXES = ("70", "71", "72", "73", "90", "91", "92", "93")
_FLOOZ_PREFIXES = ("78", "79", "94", "95", "96", "97", "98", "99")

#: Codes de `/api/v1/pay`.
PAY_STATUSES = {0: "transaction enregistrée", 2: "jeton d'authentification invalide",
                4: "paramètres invalides", 6: "doublon détecté"}
#: Codes de `/api/v2/status` → état normalisé.
STATUS_CODES = {0: STATUS_PAID, 2: STATUS_PENDING, 4: STATUS_FAILED, 6: STATUS_FAILED}
STATUS_LABELS = {0: "réussi", 2: "en cours", 4: "expiré", 6: "annulé"}

_IDENTIFIER_RE = re.compile(r"^pk-(\d+)-[0-9a-f]{12}$")


# ── Outils ──────────────────────────────────────────────────────────────


def normalize_phone(raw: Optional[str]) -> Optional[str]:
    """Un numéro mobile togolais en 8 chiffres (« 90000000 », le format de
    PayGate), ou None. Accepte « +228 90 00 00 00 », « 0022890000000 »…"""
    digits = re.sub(r"\D", "", raw or "")
    for prefix in ("00228", "228"):
        if digits.startswith(prefix) and len(digits) == len(prefix) + 8:
            digits = digits[len(prefix):]
            break
    if len(digits) == 8 and digits[0] in "79":
        return digits
    return None


def display_phone(local: Optional[str]) -> str:
    """« 90000000 » → « +228 90 00 00 00 »."""
    if not local or len(local) != 8:
        return local or ""
    return "+228 " + " ".join(local[i:i + 2] for i in range(0, 8, 2))


def guess_network(local: Optional[str]) -> Optional[str]:
    if not local:
        return None
    if local.startswith(_TMONEY_PREFIXES):
        return "TMONEY"
    if local.startswith(_FLOOZ_PREFIXES):
        return "FLOOZ"
    return None


def new_identifier(payment_id: int) -> str:
    """Unique, lié au paiement Pokou et vérifiable : `pk-<id>-<12 hex>`."""
    return f"pk-{int(payment_id)}-{secrets.token_hex(6)}"


def payment_id_of(identifier: Optional[str]) -> Optional[int]:
    match = _IDENTIFIER_RE.match(str(identifier or ""))
    return int(match.group(1)) if match else None


def _int(value: Any) -> Optional[int]:
    """« 5000 », 5000 ou « 5000.00 » → 5000 ; None si illisible."""
    try:
        number = float(str(value).strip())
    except (TypeError, ValueError):
        return None
    return int(number) if number == int(number) else None


def _safe(text: Any, config: paygate_settings.PaygateConfig) -> str:
    """Un texte venu de PayGate, sans jamais la clé API, et court."""
    value = str(text if text is not None else "")
    if config.auth_token:
        value = value.replace(config.auth_token, "••••")
    return value[:200]


def _post(url: str, payload: dict[str, Any], config: paygate_settings.PaygateConfig) -> tuple[int, Any]:
    """POST JSON chez PayGate. La clé n'est que dans `payload` (le corps)."""
    try:
        response = httpx.post(url, json=payload, headers={"Accept": "application/json"}, timeout=15)
    except httpx.HTTPError as exc:
        # Le message d'httpx ne contient que l'adresse (sans la clé).
        raise PaymentProviderError(f"PayGate injoignable ({type(exc).__name__})") from None
    try:
        body = response.json()
    except ValueError:
        body = _safe(response.text, config)
    return response.status_code, body


def _message_of(body: Any, config: paygate_settings.PaygateConfig) -> str:
    if isinstance(body, dict):
        for key in ("error_message", "message", "error", "detail", "msg"):
            if body.get(key):
                return _safe(body[key], config)
        return ""
    return _safe(body, config)


class PaygateProvider:
    name = NAME

    def config(self, db=None) -> paygate_settings.PaygateConfig:
        return paygate_settings.load(db)

    def is_configured(self, db=None) -> bool:
        return self.config(db).is_configured()

    # ── Ouverture ───────────────────────────────────────────────────────

    def build_pay(self, config: paygate_settings.PaygateConfig, *, phone: str, amount: int, description: str,
                  identifier: str, network: str) -> dict[str, Any]:
        """Le corps exact de `/api/v1/pay`."""
        return {
            "auth_token": config.auth_token,
            "phone_number": phone,
            # FCFA entiers.
            "amount": int(amount),
            "description": (description or "Achat Pokou")[:255],
            "identifier": identifier,
            "network": network,
        }

    def page_url(self, config: paygate_settings.PaygateConfig, *, amount: int, description: str,
                 identifier: str, return_url: Optional[str] = None) -> str:
        """La page PayGate. `token` = identifiant de lien (PUBLIC) — la clé
        API n'apparaît jamais dans une URL."""
        params = {"token": config.payment_link_id, "amount": int(amount),
                  "description": (description or "Achat Pokou")[:255], "identifier": identifier}
        if return_url:
            params["url"] = return_url
        return f"{paygate_settings.PAGE_URL}?{urlencode(params)}"

    def create_checkout(self, db, request: CheckoutRequest) -> CheckoutSession:
        config = self.config(db)
        if not config.is_configured():
            raise PaymentProviderError("PayGate n'est pas configuré")
        if request.currency not in ("XOF", "XAF"):
            raise PaymentProviderError(f"PayGate ne facture pas en {request.currency}")
        options = request.metadata or {}
        flow = options.get("flow")
        if flow == paygate_settings.METHOD_REDIRECT and not config.redirect_available:
            raise PaymentProviderError("Identifiant de lien PayGate absent : redirection impossible")
        if flow not in paygate_settings.METHODS:
            flow = paygate_settings.METHOD_REDIRECT if config.uses_redirect else paygate_settings.METHOD_DIRECT
        identifier = new_identifier(request.payment_id)
        if flow == paygate_settings.METHOD_REDIRECT:
            url = self.page_url(config, amount=request.amount, description=request.description,
                                identifier=identifier, return_url=request.success_url)
            return CheckoutSession(provider=NAME, reference=identifier, redirect_url=url,
                                   raw={"flow": flow, "requested_amount": int(request.amount)})

        phone = normalize_phone(options.get("phone") or request.customer_phone)
        if phone is None:
            raise PaymentProviderError("Numéro Flooz / T-Money du Togo invalide")
        network = str(options.get("network") or guess_network(phone) or "").upper()
        if network not in NETWORKS:
            raise PaymentProviderError("Choisis Flooz ou T-Money")
        payload = self.build_pay(config, phone=phone, amount=request.amount, description=request.description,
                                 identifier=identifier, network=network)
        status_code, body = _post(paygate_settings.PAY_URL, payload, config)
        code = _int(body.get("status")) if isinstance(body, dict) else None
        if status_code >= 400 or code != 0:
            reason = PAY_STATUSES.get(code) if code is not None else None
            detail = reason or _message_of(body, config) or f"HTTP {status_code}"
            logger.warning("PayGate a refusé le paiement %s (HTTP %s, statut %s) : %s",
                           request.payment_id, status_code, code, detail)
            raise PaymentProviderError(f"PayGate a refusé le paiement ({detail})")
        tx_reference = body.get("tx_reference")
        return CheckoutSession(
            provider=NAME, reference=identifier,
            # Pas de page chez PayGate : l'acheteur attend sur la page de
            # retour de pokou.app, qui relit l'état.
            redirect_url=request.success_url,
            raw={"flow": flow, "tx_reference": str(tx_reference) if tx_reference is not None else None,
                 "network": network, "phone": phone, "requested_amount": int(request.amount)},
        )

    # ── IPN (NON signée) ────────────────────────────────────────────────

    def parse_webhook(self, body: bytes, headers: Mapping[str, str], db=None) -> ProviderEvent:
        """Lit l'IPN — SANS lui faire confiance : rien n'en sort que
        l'`identifier` (et le montant annoncé, pour refuser un écart). L'état
        est relu chez PayGate avant toute décision."""
        content_type = (headers.get("content-type") or "").lower()
        data: Any
        try:
            if "json" in content_type or (body or b"").lstrip().startswith(b"{"):
                data = json.loads(body or b"{}")
            else:
                data = dict(parse_qsl((body or b"").decode("utf-8", "replace"), keep_blank_values=True))
        except ValueError as exc:
            raise WebhookVerificationError("Corps illisible") from exc
        if not isinstance(data, dict):
            raise WebhookVerificationError("Corps illisible")
        identifier = str(data.get("identifier") or "").strip()[:255]
        if not identifier:
            raise WebhookVerificationError("identifier absent")
        return ProviderEvent(
            provider=NAME, event_id="", type="ipn", payment_id=payment_id_of(identifier), reference=identifier,
            status=STATUS_PENDING,
            data={"announced_amount": _int(data.get("amount")),
                  "tx_reference": str(data.get("tx_reference") or "")[:64] or None,
                  "payment_method": str(data.get("payment_method") or "")[:32] or None},
        )

    # ── Relecture ───────────────────────────────────────────────────────

    def fetch_status(self, reference: str, db=None) -> ProviderEvent:
        """`POST /api/v2/status` par l'`identifier` : l'état qui fait foi."""
        config = self.config(db)
        if not config.is_configured():
            raise PaymentProviderError("PayGate n'est pas configuré")
        status_code, body = _post(paygate_settings.STATUS_V2_URL,
                                  {"auth_token": config.auth_token, "identifier": reference}, config)
        code = _int(body.get("status")) if isinstance(body, dict) else None
        if status_code >= 400 or code is None:
            raise PaymentProviderError(f"Statut PayGate illisible (HTTP {status_code}) : {_message_of(body, config)}")
        if code not in STATUS_CODES:
            logger.warning("PayGate : statut inconnu %s pour %s (traité comme en cours)", code, reference)
        method = str(body.get("payment_method") or "")[:32] or None
        tx_reference = body.get("tx_reference")
        return ProviderEvent(
            provider=NAME, event_id=f"{reference}:{code}", type="status", payment_id=payment_id_of(reference),
            reference=reference, status=STATUS_CODES.get(code, STATUS_PENDING),
            # PayGate ne donne pas le nom du payeur : rien ne vérifie
            # l'identité (Pokou certifié) — voir docs/paiements.md.
            payer_name=None, payer_operator=method,
            data={"status_code": code, "identifier": body.get("identifier"),
                  "tx_reference": str(tx_reference) if tx_reference is not None else None,
                  # Absent de certaines réponses : voir checkout._paygate_mismatch.
                  "amount": _int(body.get("amount")) if body.get("amount") is not None else None,
                  "payment_method": method,
                  "payment_reference": str(body.get("payment_reference") or "")[:64] or None,
                  "datetime": str(body.get("datetime") or "")[:32] or None},
        )

    # ── Console ─────────────────────────────────────────────────────────

    def check_balance(self, db=None, config: Optional[paygate_settings.PaygateConfig] = None) -> dict[str, Any]:
        """« Tester la connexion » : `POST /api/v1/check-balance`. Ne crée
        aucun paiement. Ne renvoie aucun secret."""
        config = config or self.config(db)
        ip = paygate_settings.whitelist_ip()
        if not config.auth_token:
            return {"ok": False, "reason": "no_key", "message": "Clé API PayGate absente", "ip": ip}
        try:
            status_code, body = _post(paygate_settings.BALANCE_URL, {"auth_token": config.auth_token}, config)
        except PaymentProviderError as exc:
            return {"ok": False, "reason": "unreachable", "message": str(exc), "ip": ip}
        if status_code < 400 and isinstance(body, dict) and ("flooz" in body or "tmoney" in body):
            return {"ok": True, "flooz": body.get("flooz"), "tmoney": body.get("tmoney"), "ip": ip,
                    "message": "Clé valide : soldes lus chez PayGate."}
        detail = _message_of(body, config)
        if status_code == 403 or re.search(r"\bip\b|whitelist|white list|liste blanche", detail, re.I):
            return {"ok": False, "reason": "ip_not_allowed", "ip": ip,
                    "message": f"Adresse IP du serveur non autorisée par PayGate : ajoute {ip} à la liste "
                               f"blanche de ton profil PayGate.{(' (' + detail + ')') if detail else ''}"}
        if status_code == 401 or re.search(r"token|jeton|auth|cl[ée]", detail, re.I):
            return {"ok": False, "reason": "invalid_key", "ip": ip,
                    "message": f"Clé API refusée par PayGate.{(' (' + detail + ')') if detail else ''}"}
        return {"ok": False, "reason": "error", "ip": ip,
                "message": f"Réponse inattendue de PayGate (HTTP {status_code}){(' : ' + detail) if detail else ''}"}


provider = PaygateProvider()
