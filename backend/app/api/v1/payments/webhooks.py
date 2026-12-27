"""Rappels des prestataires de paiement : PayDunya et PayGate (mobile money), Stripe
(carte) — et, pour un temps, Semoa.

Un webhook n'a d'effet qu'après vérification de son origine, et c'est
`confirm_payment` qui pose l'effet (boost, publicité, dossier vendeur,
certification de chaîne, modules payants, recharge Pokou Business…).
"""
import hmac
import logging

from fastapi import APIRouter, Depends, HTTPException, Request
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.services import settings_service
from app.services.marketplace import marketplace_monetization_service

router = APIRouter(prefix="/webhooks", tags=["webhooks"])
logger = logging.getLogger(__name__)

_PAID_STATUSES = {"paid", "success", "completed", "confirmed"}


def _verify_webhook_secret(db: Session, request: Request) -> None:
    """Fermé par défaut : sans `semoa_webhook_secret` configuré, le rappel
    est refusé — sinon n'importe qui pourrait confirmer un paiement.
    Comparaison à temps constant."""
    configured_secret = settings_service.get_setting(db, "semoa_webhook_secret")
    if not configured_secret:
        raise HTTPException(status_code=401, detail="Webhook non configuré (secret manquant)")

    provided_secret = request.headers.get("X-Webhook-Secret") or request.query_params.get("secret") or ""
    if not hmac.compare_digest(provided_secret, configured_secret):
        raise HTTPException(status_code=401, detail="Signature webhook invalide")


# ── Semoa : SURSIS JUSQU'AU 25 JANVIER 2027, PUIS À RETIRER ──────────────
#
# Semoa (CashPay) a été remplacé par PayDunya le 26 décembre 2026 : plus
# aucun paiement ne part chez Semoa (client supprimé, réglages retirés de la
# console). Cette route reste 30 jours, pour une seule raison : une commande
# Semoa ouverte AVANT la bascule peut encore être réglée par l'acheteur, et
# Semoa rappelle son webhook en cas de doute ; la retirer tout de suite
# perdrait la confirmation d'un argent déjà débité. Elle ne confirme donc
# QUE un paiement Semoa existant, encore en attente — jamais un paiement
# d'un autre fournisseur, ni un nouveau.
#
# À RETIRER après le 25 janvier 2027 : cette route, `_verify_webhook_secret`,
# `_PAID_STATUSES`, le réglage `semoa_webhook_secret` en base et la ligne
# correspondante de docs/paiements.md. Les paiements Semoa historiques
# restent lisibles (colonne `provider` = « semoa »).
SEMOA_WEBHOOK_SUNSET = "2027-01-25"


@router.post("/marketplace-payment/semoa")
async def semoa_marketplace_payment_webhook(request: Request, db: Session = Depends(get_db)):
    """Confirme un paiement Semoa DÉJÀ en cours (voir le sursis ci-dessus)."""
    from app.models import MarketplacePayment

    _verify_webhook_secret(db, request)
    body = await request.json()
    reference = body.get("reference") or body.get("order_reference") or request.query_params.get("reference")
    status_value = str(body.get("status") or "").lower()
    if not reference:
        raise HTTPException(status_code=400, detail="reference manquante")
    payment = db.query(MarketplacePayment).filter(MarketplacePayment.provider_reference == str(reference)).first()
    if payment is None or payment.provider != "semoa" or str(reference).startswith("test-payment-"):
        # Pas un paiement Semoa : cette route n'a rien à y faire.
        logger.warning("Webhook Semoa pour une référence inconnue ou non Semoa : %s", str(reference)[:80])
        raise HTTPException(status_code=404, detail="Paiement Semoa introuvable")
    if payment.status != "PENDING":
        return {"status": payment.status.lower(), "payment_id": payment.id, "already_processed": True}
    if status_value and status_value not in _PAID_STATUSES:
        return {"status": "ignored", "reason": f"payment status is '{status_value}'"}
    # Le nom du titulaire du wallet, s'il est renvoyé : c'est lui qui vérifie
    # l'identité de Pokou certifié. Hypothèse sur le nom du champ, à
    # confirmer avec la documentation CashPay — d'où les trois lectures.
    payer_name = body.get("payer_name") or body.get("customer_name") or body.get("account_holder_name")
    # L'opérateur du wallet (« Mixx by Yas », « Flooz ») : même hypothèse
    # sur le nom du champ.
    operator = body.get("operator") or body.get("payment_operator") or body.get("network")
    if payer_name:
        marketplace_monetization_service.attach_payer_name(
            db, reference, str(payer_name)[:160], str(operator)[:60] if operator else None
        )
    try:
        return marketplace_monetization_service.confirm_payment(db, reference)
    except ValueError as exc:
        raise HTTPException(status_code=404, detail=str(exc))


# ── Stripe et PayDunya (voir services/payments/ et docs/paiements.md) ────
#
# Un webhook n'a d'effet qu'après vérification de sa signature, et c'est
# `confirm_payment` qui pose l'effet. Idempotence par
# identifiant d'évènement (table payment_webhook_events).


def _apply(db: Session, event) -> dict:
    from app.services.payments import checkout
    from app.services.payments.base import PaymentProviderError

    try:
        return checkout.apply_event(db, event)
    except PaymentProviderError as exc:
        # Le fournisseur n'a pas pu confirmer (relecture PayDunya en échec) :
        # 503 pour qu'il rappelle plus tard. L'évènement n'est pas retenu —
        # effacé explicitement : sous SQLite, la libération du point de
        # sauvegarde qui l'a inscrit peut l'avoir déjà validé.
        db.rollback()
        if getattr(event, "event_id", None):
            from app.models import PaymentWebhookEvent

            db.query(PaymentWebhookEvent).filter(
                PaymentWebhookEvent.provider == event.provider,
                PaymentWebhookEvent.event_id == event.event_id[:255]).delete(synchronize_session=False)
            db.commit()
        raise HTTPException(status_code=503, detail=str(exc)) from exc


@router.post("/stripe")
async def stripe_webhook(request: Request, db: Session = Depends(get_db)):
    """checkout.session.completed, invoice.paid, invoice.payment_failed,
    customer.subscription.updated/deleted — signés (Stripe-Signature)."""
    from app.services.payments import stripe_client
    from app.services.payments.base import WebhookVerificationError

    body = await request.body()
    try:
        event = stripe_client.provider.parse_webhook(body, request.headers)
    except WebhookVerificationError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    return _apply(db, event)


@router.post("/stripe-connect")
async def stripe_connect_webhook(request: Request, db: Session = Depends(get_db)):
    """Évènements des comptes connectés (account.updated) — Stripe les envoie
    à un point de terminaison « Connect » distinct, avec son propre secret.
    Refusé tant que Connect est fermé."""
    from app.core.config import get_settings
    from app.services.payments import connect, stripe_client
    from app.services.payments.base import WebhookVerificationError

    if not connect.enabled():
        raise HTTPException(status_code=404, detail="Stripe Connect fermé")
    body = await request.body()
    try:
        raw = stripe_client.provider.verify(body, request.headers, get_settings().stripe_connect_webhook_secret)
    except WebhookVerificationError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    return _apply(db, stripe_client.provider.to_event(raw))


@router.post("/paydunya")
async def paydunya_webhook(request: Request, db: Session = Depends(get_db)):
    """IPN PayDunya (formulaire `data[...]`, hash SHA-512 de la clé
    principale) ; l'état est relu chez PayDunya avant toute confirmation."""
    from app.services.payments import paydunya_client
    from app.services.payments.base import WebhookVerificationError

    body = await request.body()
    try:
        event = paydunya_client.provider.parse_webhook(body, request.headers, db)
    except WebhookVerificationError as exc:
        logger.warning("IPN PayDunya refusée : %s", exc)
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    return _apply(db, event)


@router.post("/paygate")
async def paygate_webhook(request: Request, db: Session = Depends(get_db)):
    """IPN PayGate Global (Flooz, T-Money). AUCUNE signature : son contenu ne
    sert qu'à retrouver le paiement par l'`identifier`. L'état est RELU chez
    PayGate (`/api/v2/status`) et le montant contrôlé avant toute décision ;
    idempotent. Un identifiant inconnu répond 2xx sans rien faire
    (journalisé). Une relecture impossible répond 503 (PayGate rappellera)."""
    from app.services.payments import paygate_client
    from app.services.payments.base import WebhookVerificationError

    body = await request.body()
    try:
        event = paygate_client.provider.parse_webhook(body, request.headers, db)
    except WebhookVerificationError as exc:
        logger.warning("IPN PayGate illisible : %s", exc)
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    return _apply(db, event)
