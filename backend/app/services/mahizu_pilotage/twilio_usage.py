"""Coûts et solde Twilio, en LECTURE seule (API Usage Records et Balance).

Mêmes identifiants que l'envoi des codes (TWILIO_ACCOUNT_SID et
TWILIO_AUTH_TOKEN, voir notifications/sms_service et auth/twilio_verify).

Catégories relues chez Twilio (une requête par catégorie, sur toute la
période voulue) :
- `sms` : tous les SMS, y compris ceux que Verify envoie pour nous
  (`authy-sms-outbound` y est inclus) ;
- `authy-phone-verifications` : le forfait Verify par vérification (SMS et
  appel), et `verify-whatsapp-template-business-initiated` (WhatsApp) ;
- `totalprice` : tout ce que Twilio facture ce jour-là. Vérifié sur
  décembre 2026 : totalprice = sms + authy-phone-verifications.

Les relevés de consommation de Twilio se complètent avec un peu de retard :
la ligne d'un jour part à 2 h UTC le lendemain. Le solde, lui, n'existe
qu'au présent : il est relu au moment de l'envoi.
"""
from __future__ import annotations

from collections import defaultdict
from datetime import date
from typing import Optional

import httpx

from app.core.config import get_settings

USAGE_URL = "https://api.twilio.com/2010-04-01/Accounts/{sid}/Usage/Records/Daily.json"
BALANCE_URL = "https://api.twilio.com/2010-04-01/Accounts/{sid}/Balance.json"
TIMEOUT = httpx.Timeout(20.0, connect=5.0)

SMS_CATEGORIES = ("sms",)
VERIFY_CATEGORIES = ("authy-phone-verifications", "verify-whatsapp-template-business-initiated")
TOTAL_CATEGORY = "totalprice"


class TwilioUsageError(Exception):
    pass


def configured() -> bool:
    s = get_settings()
    return bool(s.twilio_account_sid and s.twilio_auth_token)


def _auth():
    s = get_settings()
    return (s.twilio_account_sid, s.twilio_auth_token)


def _get(url: str, params: Optional[dict] = None) -> dict:
    try:
        response = httpx.get(url, params=params, auth=_auth(), timeout=TIMEOUT)
    except httpx.HTTPError as exc:
        raise TwilioUsageError(f"Twilio injoignable ({type(exc).__name__})") from None
    if response.status_code >= 400:
        try:
            body = response.json()
        except ValueError:
            body = {}
        raise TwilioUsageError(f"Twilio HTTP {response.status_code} : {str(body.get('message') or '')[:160]}")
    return response.json()


def _price(raw) -> float:
    try:
        return abs(float(raw or 0))
    except (TypeError, ValueError):
        return 0.0


def daily_costs(start: date, end: date) -> dict[date, dict[str, float]]:
    """Coûts par jour (UTC, bornes incluses) : {jour: {sms, verify, total}}."""
    sid = get_settings().twilio_account_sid
    out: dict[date, dict[str, float]] = defaultdict(lambda: {"sms": 0.0, "verify": 0.0, "total": 0.0})
    groups = [("sms", c) for c in SMS_CATEGORIES] + [("verify", c) for c in VERIFY_CATEGORIES] + [("total", TOTAL_CATEGORY)]
    for bucket, category in groups:
        params = {"Category": category, "StartDate": start.isoformat(), "EndDate": end.isoformat(), "PageSize": 1000}
        body = _get(USAGE_URL.format(sid=sid), params)
        for record in body.get("usage_records") or []:
            try:
                day = date.fromisoformat(str(record.get("start_date"))[:10])
            except ValueError:
                continue
            out[day][bucket] += _price(record.get("price"))
    return dict(out)


def balance_usd() -> Optional[float]:
    sid = get_settings().twilio_account_sid
    body = _get(BALANCE_URL.format(sid=sid))
    try:
        return round(float(body.get("balance")), 2)
    except (TypeError, ValueError):
        return None
