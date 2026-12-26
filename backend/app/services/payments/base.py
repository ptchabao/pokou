"""L'interface commune des fournisseurs de paiement.

Deux fournisseurs (Stripe, PayDunya), une seule forme : créer une session de paiement, lire
un webhook (signature vérifiée), relire l'état d'un paiement. Le reste de
Pokou ne parle qu'à cette forme — c'est `registry` qui choisit le
fournisseur, et `checkout` qui relie les évènements au modèle de paiement
unique (`MarketplacePayment`).
"""
from dataclasses import dataclass, field
from typing import Any, Mapping, Optional, Protocol

#: Les moyens de paiement que la page propose.
METHOD_MOBILE_MONEY = "mobile_money"
METHOD_CARD = "card"
METHODS = (METHOD_MOBILE_MONEY, METHOD_CARD)


class PaymentProviderError(Exception):
    """Le fournisseur a refusé ou n'a pas répondu."""


class WebhookVerificationError(Exception):
    """Signature absente ou fausse : l'appel ne vient pas du fournisseur."""


@dataclass(frozen=True)
class Recurrence:
    """Un abonnement : « tous les `interval_count` `interval` »."""
    interval: str  # "month" | "year"
    interval_count: int = 1


@dataclass
class CheckoutRequest:
    payment_id: int
    kind: str
    #: Montant dans `currency`, en unités de la devise (FCFA entiers, ou
    #: centimes d'euro pour EUR — voir `registry.charge_amount`).
    amount: int
    currency: str
    description: str
    success_url: str
    cancel_url: str
    callback_url: Optional[str] = None
    customer_phone: Optional[str] = None
    customer_name: Optional[str] = None
    customer_email: Optional[str] = None
    #: Abonnement récurrent (Stripe Billing) ; None : paiement unique.
    recurrence: Optional[Recurrence] = None
    #: Clé du catalogue Stripe (Product) : « certified-PARTICULIER_MONTHLY ».
    catalog_key: Optional[str] = None
    metadata: dict[str, Any] = field(default_factory=dict)


@dataclass
class CheckoutSession:
    provider: str
    #: Référence du fournisseur (session Stripe, jeton de facture PayDunya)
    #: — devient `MarketplacePayment.provider_reference`.
    reference: str
    redirect_url: Optional[str]
    raw: dict[str, Any] = field(default_factory=dict)


#: États normalisés.
STATUS_PAID = "paid"
STATUS_PENDING = "pending"
STATUS_FAILED = "failed"


@dataclass
class ProviderEvent:
    """Un webhook vérifié, ramené à ce que Pokou en fait."""
    provider: str
    #: Identifiant d'idempotence (event.id chez Stripe).
    event_id: str
    type: str
    #: Le paiement Pokou concerné, quand le fournisseur nous le rend.
    payment_id: Optional[int] = None
    reference: Optional[str] = None
    status: str = STATUS_PENDING
    payer_name: Optional[str] = None
    payer_operator: Optional[str] = None
    data: dict[str, Any] = field(default_factory=dict)


class PaymentProvider(Protocol):
    name: str

    def is_configured(self) -> bool: ...

    def create_checkout(self, db, request: CheckoutRequest) -> CheckoutSession: ...

    def parse_webhook(self, body: bytes, headers: Mapping[str, str]) -> ProviderEvent: ...

    def fetch_status(self, reference: str) -> ProviderEvent: ...
