"""Webhook Mahizu : `POST /api/v1/webhooks/mahizu`.

À déclarer dans Mahizu (Paramètres › Clés API › Webhooks, évènement
`signal.created`) ; le secret de signature, affiché une seule fois par
Mahizu, se saisit dans la console (page « Pilotage Mahizu ») ou dans
MAHIZU_PILOTAGE_WEBHOOK_SECRET.

- signature absente, fausse, ou secret non configuré : 401 ;
- alerte déjà reçue : 200 `duplicate`, rien de plus (idempotence par
  `data.id`) ;
- Mahizu exige un 2xx sous 5 s et n'essaie qu'une fois : tout le travail
  lent (push) part en arrière-plan, voir services/mahizu_pilotage/signals.
"""
import logging

from fastapi import APIRouter, Depends, HTTPException, Request
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.services.mahizu_pilotage import config as pilotage_config
from app.services.mahizu_pilotage import signals

router = APIRouter(prefix="/webhooks", tags=["webhooks"])
logger = logging.getLogger(__name__)


@router.post("/mahizu")
async def mahizu_webhook(request: Request, db: Session = Depends(get_db)):
    raw = await request.body()
    secret = pilotage_config.load(db).webhook_secret
    try:
        payload = signals.verify(raw, request.headers.get("x-mahizu-signature"), secret)
    except signals.InvalidSignature as exc:
        logger.warning("[MAHIZU] Webhook refusé : %s", exc)
        raise HTTPException(status_code=401, detail="Signature Mahizu invalide") from None
    try:
        return signals.receive(db, payload)
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from None
