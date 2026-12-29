"""Garde-fous des demandes de code de connexion, en amont de l'envoi.

Origine (27 déc. 2026) : un robot a créé plus de 80 comptes en appelant
directement `/auth/phone/request-otp` puis `/auth/phone/verify-otp` (clients
« web », un code juste du premier coup toutes les ~30 s, avec de vraies SIM
Moov Togo), sans jamais ouvrir l'application. Deux défenses :

- **pas de création de compte par le web** : seule l'application crée un
  compte ; les pages web (suppression de compte, espace pharmacie) ne servent
  qu'aux comptes existants ;
- **plafond par adresse IP** sur les demandes de code, généreux parce qu'au
  Togo les opérateurs mobiles partagent une même adresse entre de nombreux
  abonnés (CGNAT). Réglable sans redéployer : réglages système
  `otp_ip_limit_hour` et `otp_ip_limit_day` (0 = pas de plafond).
"""
from __future__ import annotations

import logging
import time
from typing import Optional

from fastapi import Request
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.services.settings_service import get_setting

logger = logging.getLogger(__name__)

DEFAULT_LIMIT_HOUR = 20
DEFAULT_LIMIT_DAY = 80

_local: dict[str, tuple[int, float]] = {}
_redis = None
_redis_checked = False


def client_ip(request: Optional[Request]) -> str:
    """L'adresse du client derrière Cloudflare. `CF-Connecting-IP` est réécrit
    par Cloudflare (l'appelant ne peut pas la choisir), contrairement au
    premier élément de `X-Forwarded-For`, que Cloudflare complète sans
    l'effacer."""
    if request is None:
        return "inconnu"
    for header in ("cf-connecting-ip", "x-real-ip"):
        value = request.headers.get(header)
        if value:
            return value.strip()
    forwarded = request.headers.get("x-forwarded-for")
    if forwarded:
        return forwarded.split(",")[0].strip()
    return request.client.host if request.client else "inconnu"


def user_agent(request: Optional[Request]) -> str:
    return ((request.headers.get("user-agent") if request is not None else None) or "")[:200]


def _limit(db: Session, key: str, default: int) -> int:
    raw = get_setting(db, key)
    try:
        return int(raw) if raw not in (None, "") else default
    except ValueError:
        return default


async def _client():
    global _redis, _redis_checked
    if _redis_checked:
        return _redis
    _redis_checked = True
    try:
        import redis.asyncio as aioredis

        url = get_settings().redis_url
        if url:
            client = aioredis.from_url(url, decode_responses=True)
            await client.ping()
            _redis = client
    except Exception:
        logger.warning("[OTP] Redis indisponible : plafond par IP compté en mémoire")
        _redis = None
    return _redis


async def _hit(key: str, window: int) -> int:
    """Compte une demande dans la fenêtre et renvoie le total."""
    client = await _client()
    if client is not None:
        try:
            count = await client.incr(key)
            if count == 1:
                await client.expire(key, window)
            return int(count)
        except Exception:
            logger.warning("[OTP] Redis en erreur : plafond par IP compté en mémoire")
    now = time.time()
    count, start = _local.get(key, (0, now))
    if now - start >= window:
        count, start = 0, now
    count += 1
    _local[key] = (count, start)
    return count


async def count_hit(key: str, window: int) -> int:
    """Le même compteur (Redis, sinon mémoire), pour d'autres plafonds que
    ceux des codes : l'inscription du site (api/public/inscription.py)."""
    return await _hit(key, window)


def setting_limit(db: Session, key: str, default: int) -> int:
    """Un plafond lu dans les réglages système (0 = pas de plafond)."""
    return _limit(db, key, default)


async def ip_over_limit(db: Session, ip: str) -> bool:
    """Vrai si cette adresse a dépassé son plafond horaire ou journalier."""
    if not ip or ip == "inconnu":
        return False
    hour = _limit(db, "otp_ip_limit_hour", DEFAULT_LIMIT_HOUR)
    day = _limit(db, "otp_ip_limit_day", DEFAULT_LIMIT_DAY)
    over = False
    if hour > 0 and await _hit(f"otp-ip-h:{ip}", 3600) > hour:
        over = True
    if day > 0 and await _hit(f"otp-ip-d:{ip}", 86400) > day:
        over = True
    return over
