"""Client HTTP de l'API Mahizu (https://mahizu.com/docs).

- Délai court : 5 s pour se connecter, 15 s au total. Une panne de Mahizu ne
  doit retenir ni l'ordonnanceur ni une requête de la console.
- 429 (120 requêtes/min par clé) : on attend ce que dit `Retry-After`
  (plafonné à 30 s, 10 s par défaut) puis on réessaie, deux fois au plus.
- La clé ne figure dans AUCUN message : ni journal, ni exception, ni
  `repr`. Les erreurs ne gardent que le code HTTP et le `detail` de Mahizu.
"""
from __future__ import annotations

import logging
import time
from typing import Any, Optional

import httpx

logger = logging.getLogger(__name__)

TIMEOUT = httpx.Timeout(15.0, connect=5.0)
MAX_RETRIES_429 = 2
RETRY_AFTER_DEFAULT = 10.0
RETRY_AFTER_MAX = 30.0
#: Au plus 1 000 lignes par appel (au-delà, 422).
ROWS_PER_CALL = 1000
#: Plafond d'une source en plan gratuit (au-delà, 413).
SOURCE_CAPACITY = 10000

#: Remplaçable dans les tests (aucune vraie attente).
sleep = time.sleep


class MahizuError(Exception):
    """Une réponse d'erreur de Mahizu, ou Mahizu injoignable."""

    def __init__(self, message: str, status: Optional[int] = None):
        super().__init__(message)
        self.status = status


class MahizuUnauthorized(MahizuError):
    """401 : clé absente, invalide ou désactivée."""


class MahizuNotFound(MahizuError):
    """404 : source (ou alerte) introuvable sur ce compte."""


class MahizuSourceFull(MahizuError):
    """413 : la source a atteint 10 000 lignes."""


class MahizuRateLimited(MahizuError):
    """429 encore après les nouveaux essais."""


def _detail(response: httpx.Response) -> str:
    try:
        body = response.json()
        detail = body.get("detail") if isinstance(body, dict) else None
        if detail is not None:
            return str(detail)[:200]
    except Exception:  # noqa: BLE001
        pass
    return (response.text or "")[:200]


def _retry_after(response: httpx.Response) -> float:
    raw = response.headers.get("retry-after")
    try:
        return max(0.0, min(float(raw), RETRY_AFTER_MAX)) if raw else RETRY_AFTER_DEFAULT
    except ValueError:
        return RETRY_AFTER_DEFAULT


class MahizuClient:
    def __init__(self, api_key: str, base_url: str = "https://mahizu.com/api/v1",
                 transport: Optional[httpx.BaseTransport] = None):
        self._api_key = api_key
        self.base_url = base_url.rstrip("/")
        self._transport = transport

    def __repr__(self) -> str:
        return f"MahizuClient(base_url={self.base_url!r})"

    # ── Bas niveau ──────────────────────────────────────────────────────

    def _request(self, method: str, path: str, **kwargs: Any) -> Any:
        url = f"{self.base_url}{path}"
        headers = {"X-API-Key": self._api_key, "Accept": "application/json"}
        attempt = 0
        while True:
            try:
                with httpx.Client(timeout=TIMEOUT, transport=self._transport) as http:
                    response = http.request(method, url, headers=headers, **kwargs)
            except httpx.HTTPError as exc:
                # Le message d'httpx ne contient pas les en-têtes : pas de clé.
                raise MahizuError(f"Mahizu injoignable ({type(exc).__name__})") from None
            if response.status_code == 429 and attempt < MAX_RETRIES_429:
                wait = _retry_after(response)
                attempt += 1
                logger.warning("[MAHIZU] 429 sur %s %s : nouvel essai dans %.0f s", method, path, wait)
                sleep(wait)
                continue
            break
        status = response.status_code
        if status < 400:
            if not response.content:
                return None
            try:
                return response.json()
            except ValueError:
                raise MahizuError(f"Réponse illisible de Mahizu (HTTP {status})", status) from None
        message = f"HTTP {status} : {_detail(response)}"
        if status == 401:
            raise MahizuUnauthorized(f"Clé Mahizu refusée ({message})", status)
        if status == 404:
            raise MahizuNotFound(message, status)
        if status == 413:
            raise MahizuSourceFull(f"Source pleine (10 000 lignes) — {message}", status)
        if status == 429:
            raise MahizuRateLimited(f"Trop de requêtes vers Mahizu — {message}", status)
        raise MahizuError(message, status)

    # ── Sources de données ──────────────────────────────────────────────

    def list_datasources(self, skip: int = 0, limit: int = 100) -> dict:
        data = self._request("GET", "/mahizu/datasources", params={"skip": skip, "limit": limit})
        if isinstance(data, list):  # tolérance : une liste nue
            return {"items": data, "total": len(data)}
        return data or {"items": [], "total": 0}

    def all_datasources(self) -> list[dict]:
        items: list[dict] = []
        skip = 0
        while True:
            page = self.list_datasources(skip=skip, limit=100)
            batch = page.get("items") or []
            items.extend(batch)
            total = page.get("total")
            skip += len(batch)
            if not batch or (total is not None and skip >= int(total)) or skip >= 2000:
                return items

    def get_datasource(self, datasource_id: str) -> dict:
        return self._request("GET", f"/mahizu/datasources/{datasource_id}") or {}

    def upload_datasource(self, name: str, csv_text: str, filename: str = "pokou.csv") -> dict:
        files = {"file": (filename, csv_text.encode("utf-8"), "text/csv")}
        return self._request("POST", "/mahizu/datasources/upload", data={"name": name}, files=files) or {}

    def append_rows(self, datasource_id: str, rows: list[dict]) -> dict:
        if len(rows) > ROWS_PER_CALL:
            raise ValueError("1 000 lignes au plus par appel")
        return self._request("POST", f"/mahizu/datasources/{datasource_id}/rows", json={"rows": rows}) or {}

    # ── Alertes ─────────────────────────────────────────────────────────

    def list_signals(self, status: Optional[str] = None, monitor_id: Optional[str] = None,
                     skip: int = 0, limit: int = 100) -> dict:
        params: dict[str, Any] = {"skip": skip, "limit": min(int(limit), 100)}
        if status:
            params["status"] = status
        if monitor_id:
            params["monitor_id"] = monitor_id
        data = self._request("GET", "/mahizu/signals", params=params)
        if isinstance(data, list):
            return {"items": data, "total": len(data)}
        return data or {"items": [], "total": 0}

    def get_signal(self, signal_id: str) -> dict:
        return self._request("GET", f"/mahizu/signals/{signal_id}") or {}
