"""Présence POUSSÉE : au lieu d'interroger, on s'abonne.

Le client envoie sur le WebSocket `{"type": "presence:watch", "user_ids": [...]}`
avec ce qu'il affiche (conversation ouverte, lignes visibles de la liste) ; le
serveur pousse `presence:update` aux observateurs quand quelqu'un passe en
ligne ou hors ligne. Un nouvel envoi REMPLACE la liste précédente, et une
liste vide se désabonne.

── Où vivent les abonnements ─────────────────────────────────────────────

Dans Redis (deux ensembles : « qui j'observe » et « qui m'observe »), parce
que la transition est détectée sur l'instance qui détient la socket de
l'observé, alors que l'observateur peut être connecté à une autre. Sans
Redis (tests, une seule instance) : en mémoire, même interface.

La transition elle-même est détectée dans `ws_registry` (première socket sur
tout le parc, dernière fermée) et arrive ici par `registry.on_presence_change`.
La diffusion passe par `manager.send_to_user`, qui sait atteindre l'observateur
où qu'il soit.

── Confidentialité ───────────────────────────────────────────────────────

La charge utile est calculée par `presence._serialize_presence`, la MÊME
fonction que la lecture HTTP : réciprocité de `presence_visible`, aspects
`EN_LIGNE` et `DERNIERE_ACTIVITE`, champs à `null` plutôt qu'erreur. Et on ne
s'abonne qu'à ses contacts (comme la version groupée de GET /presence) ; le
lien est revérifié à CHAQUE envoi, pour qu'un contact retiré cesse
immédiatement de recevoir.

Un abonnement est par utilisateur et non par appareil : le dernier envoi
gagne. Il est effacé quand l'utilisateur n'a plus aucune socket, et expire
tout seul au bout d'un jour.
"""
import logging
from datetime import datetime
from typing import Any, Dict, List, Set

from app.core.database import SessionLocal
from app.models import Contact, User
from app.services.messaging.ws_registry import registry

logger = logging.getLogger(__name__)

#: Ce que le client peut observer d'un coup : ce qu'il affiche, pas l'annuaire.
MAX_WATCHED = 50

#: Un abonnement oublié (appli tuée sans fermeture propre) disparaît seul.
WATCH_TTL_SECONDS = 24 * 3600

# Repli sans Redis.
_mem_watching: Dict[int, Set[int]] = {}
_mem_watchers: Dict[int, Set[int]] = {}


def _watching_key(user_id: int) -> str:
    return f"pokou:presence:watching:{user_id}"


def _watchers_key(user_id: int) -> str:
    return f"pokou:presence:watchers:{user_id}"


def _redis():
    return registry._redis if registry.enabled else None


def _open_session():
    """Une session propre : la transition n'a pas de requête HTTP dont en
    emprunter une. Point d'accroche pour les tests."""
    return SessionLocal()


async def _get_watching(user_id: int) -> Set[int]:
    redis = _redis()
    if redis is None:
        return set(_mem_watching.get(user_id, ()))
    try:
        return {int(v) for v in await redis.smembers(_watching_key(user_id))}
    except Exception as exc:
        logger.warning("[presence] lecture des abonnements impossible : %s", exc)
        return set()


async def _get_watchers(user_id: int) -> Set[int]:
    redis = _redis()
    if redis is None:
        return set(_mem_watchers.get(user_id, ()))
    try:
        return {int(v) for v in await redis.smembers(_watchers_key(user_id))}
    except Exception as exc:
        logger.warning("[presence] lecture des observateurs impossible : %s", exc)
        return set()


async def set_watching(user_id: int, targets: Set[int]) -> None:
    """Remplace la liste observée par [user_id]."""
    previous = await _get_watching(user_id)
    redis = _redis()
    if redis is None:
        for gone in previous - targets:
            _mem_watchers.get(gone, set()).discard(user_id)
        for added in targets:
            _mem_watchers.setdefault(added, set()).add(user_id)
        if targets:
            _mem_watching[user_id] = set(targets)
        else:
            _mem_watching.pop(user_id, None)
        return
    try:
        for gone in previous - targets:
            await redis.srem(_watchers_key(gone), str(user_id))
        for added in targets:
            key = _watchers_key(added)
            await redis.sadd(key, str(user_id))
            await redis.expire(key, WATCH_TTL_SECONDS)
        await redis.delete(_watching_key(user_id))
        if targets:
            await redis.sadd(_watching_key(user_id), *[str(t) for t in targets])
            await redis.expire(_watching_key(user_id), WATCH_TTL_SECONDS)
    except Exception as exc:
        logger.warning("[presence] abonnement non enregistré : %s", exc)


def _parse_ids(raw: Any) -> List[int]:
    ids: List[int] = []
    if not isinstance(raw, list):
        return ids
    for value in raw:
        # `bool` est un `int` en Python : `true` n'est pas l'utilisateur 1.
        if isinstance(value, bool) or not isinstance(value, int):
            continue
        if value not in ids:
            ids.append(value)
    return ids[:MAX_WATCHED]


async def handle_client_message(user_id: int, data: Dict[str, Any], db) -> None:
    """Point d'entrée unique depuis la boucle de réception de ws.py. Un type
    inconnu est ignoré en silence : un client plus récent que le serveur ne
    doit pas voir sa socket tomber."""
    if not isinstance(data, dict):
        return
    if data.get("type") == "presence:watch":
        await _on_watch(user_id, data, db)


async def _on_watch(user_id: int, data: Dict[str, Any], db) -> None:
    ids = [i for i in _parse_ids(data.get("user_ids")) if i != user_id]
    allowed: Set[int] = set()
    if ids:
        try:
            allowed = {
                row[0]
                for row in db.query(Contact.contact_user_id).filter(
                    Contact.owner_user_id == user_id, Contact.contact_user_id.in_(ids)
                )
            }
        except Exception:
            db.rollback()
            logger.warning("[presence] contacts illisibles pour %s", user_id, exc_info=True)
            return
    await set_watching(user_id, allowed)


async def on_transition(user_id: int, online: bool) -> None:
    """Appelé par le registre quand [user_id] passe en ligne / hors ligne sur
    tout le parc. Pousse la présence à ceux qui l'observent, chacun selon SES
    droits."""
    # Imports locaux : presence.py importe ws.py, qui importe ce module.
    from app.api.v1.messaging.presence import _serialize_presence
    from app.api.v1.messaging.ws import manager

    watchers = await _get_watchers(user_id)
    if not online:
        # Plus aucune socket : ses propres abonnements n'ont plus d'objet.
        await set_watching(user_id, set())
    if not watchers:
        return

    db = _open_session()
    try:
        target = db.query(User).filter(User.id == user_id).first()
        if target is None:
            return
        # Le lien est revérifié à l'envoi : un contact retiré depuis
        # l'abonnement ne doit plus rien recevoir.
        still_contacts = {
            row[0]
            for row in db.query(Contact.owner_user_id).filter(
                Contact.owner_user_id.in_(list(watchers)),
                Contact.contact_user_id == user_id,
            )
        }
        viewers = {
            u.id: u for u in db.query(User).filter(User.id.in_(list(still_contacts))).all()
        } if still_contacts else {}
        for watcher_id, viewer in viewers.items():
            payload = await _serialize_presence(db, viewer, target)
            if payload["is_online"] is None and payload["last_seen_at"] is None:
                continue  # tout est masqué pour cet observateur : rien à dire
            if not online and payload["last_seen_at"] is not None:
                # Le « vu à » en base est écrit juste APRÈS la fermeture :
                # l'instant de la transition est le bon.
                payload["last_seen_at"] = datetime.utcnow().isoformat()
            await manager.send_to_user(watcher_id, {"type": "presence:update", **payload})
    finally:
        db.close()


# Branché à l'import : ws.py importe ce module, donc le registre est câblé
# dès que le canal temps réel existe.
registry.on_presence_change = on_transition
