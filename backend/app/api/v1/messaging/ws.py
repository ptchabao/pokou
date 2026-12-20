"""Pokou — canal temps réel (messages, statuts de livraison, invitations
d'appel). Aucune route REST ici, juste le WebSocket + le ConnectionManager
que les autres routers (messages.py, calls futurs) importent pour pousser
des événements aux utilisateurs connectés.

C'est aussi ici qu'est écrit le « vu à » (`User.last_seen_at`), aux seules
transitions de connexion : le registre de sockets est la seule chose qui
sache quand quelqu'un arrive et repart (voir app/routes/presence.py, qui
l'expose).

Limite connue : registre en mémoire, valable pour un seul processus API.
Passer à plusieurs instances nécessiterait un pub/sub (Redis, déjà une
dépendance configurée via `settings.redis_url`) pour que chaque instance
apprenne qu'un autre process détient la connexion d'un destinataire.
"""
import logging
from contextlib import contextmanager
from datetime import datetime
from typing import Any, Dict, Iterator, Optional, Set

from fastapi import APIRouter, Depends, Query, WebSocket, WebSocketDisconnect
from sqlalchemy.orm import Session

from app.core.database import SessionLocal, get_db
from app.models import User
from app.services.messaging.sync_service import persist_delivered_event
from app.services.auth import ws_ticket_service
from app.services.messaging.ws_registry import registry
from app.services.messaging import presence_watch
from app.core.security import verify_token, _reject_if_revoked, get_current_user
from fastapi import HTTPException

logger = logging.getLogger(__name__)

router = APIRouter(tags=["Pokou realtime"])


class ConnectionManager:
    """Les sockets ouvertes SUR CETTE INSTANCE, et le registre partagé.

    Une socket est liée à son processus — ça, c'est inévitable. Le REGISTRE,
    lui, ne doit pas l'être : sans quoi un message envoyé depuis l'instance 1
    n'atteint pas un destinataire connecté à l'instance 2, et le repli par
    notification masque la panne. Voir services/ws_registry.py.
    """

    def __init__(self) -> None:
        self._connections: Dict[int, Set[WebSocket]] = {}

    async def connect(self, user_id: int, websocket: WebSocket) -> None:
        self._connections.setdefault(user_id, set()).add(websocket)
        await registry.register(user_id)

    async def disconnect(self, user_id: int, websocket: WebSocket) -> None:
        sockets = self._connections.get(user_id)
        if not sockets:
            return
        sockets.discard(websocket)
        if not sockets:
            self._connections.pop(user_id, None)
            # Plus aucune socket ICI — mais l'utilisateur peut en avoir
            # ailleurs, et c'est le registre qui le sait.
            await registry.unregister(user_id)

    def is_connected_locally(self, user_id: int) -> bool:
        """Une socket ouverte sur CETTE instance."""
        return bool(self._connections.get(user_id))

    async def is_online(self, user_id: int) -> bool:
        """En ligne QUELQUE PART — la réponse qui décide d'un push.

        Se tromper coûte dans les deux sens : dire « non » à tort double la
        notification pour quelqu'un qui recevra aussi le message en temps
        réel, dire « oui » à tort la supprime pour quelqu'un qui ne verra
        rien.
        """
        return await registry.is_online(
            user_id, local=self.is_connected_locally(user_id)
        )

    async def deliver_local(self, user_id: int, event: Dict[str, Any]) -> bool:
        """Écrit sur les sockets de cette instance, et rien d'autre.

        C'est ce que le registre rappelle quand un évènement arrive d'une
        AUTRE instance. Ne republie rien : ce serait une boucle.
        """
        sockets = list(self._connections.get(user_id, ()))
        if not sockets:
            return False
        delivered = False
        for ws in sockets:
            try:
                await ws.send_json(event)
                delivered = True
            except Exception as exc:
                logger.warning("[WS] Échec d'envoi à l'utilisateur %s: %s", user_id, exc)
                await self.disconnect(user_id, ws)
        return delivered

    async def send_to_user(self, user_id: int, event: Dict[str, Any]) -> bool:
        """Envoie un évènement, où que soit le destinataire.

        Renvoie `True` si l'utilisateur est joignable en temps réel — c'est
        sur cette réponse que les appelants décident d'envoyer une
        notification push, ou de marquer un message comme remis.

        Livraison locale D'ABORD, publication ensuite : si le destinataire
        est ici, il reçoit sans attendre le tour de Redis. Et l'instance
        émettrice s'ignore à la réception, sinon il recevrait deux fois.
        """
        sync_event_id = event.get("sync_event_id")
        if sync_event_id is None:
            sync_event_id = persist_delivered_event(user_id, event)
        if sync_event_id is not None:
            event = {**event, "sync_event_id": str(sync_event_id)}

        delivered_here = await self.deliver_local(user_id, event)

        # Publication même quand la livraison locale a réussi : le même
        # utilisateur peut avoir un second appareil connecté ailleurs.
        await registry.publish(user_id, event)

        if delivered_here:
            return True
        # Pas de socket ici : le registre sait s'il y en a ailleurs. Sans
        # cette question, on enverrait un push à quelqu'un qui reçoit déjà
        # le message en temps réel sur une autre instance.
        return await registry.is_online(user_id, local=False)


manager = ConnectionManager()


@contextmanager
def _short_session(websocket: WebSocket) -> Iterator[Session]:
    """Une session COURTE, pour UNE opération sur le WebSocket.

    Une socket vit des heures ; une session SQLAlchemy qui la suivrait
    garderait, dès la première requête, une connexion PostgreSQL « idle in
    transaction » (la transaction ne se ferme qu'au commit/rollback). Avec
    5+5 connexions par worker, une dizaine d'applications ouvertes suffisaient
    à affamer toute l'API HTTP. Ici la session est ouverte pour l'opération,
    puis ANNULÉE si elle a échoué, et TOUJOURS fermée : la connexion retourne
    au pool avant que la socket ne reste des heures à attendre une trame.

    Les tests posent un override de `get_db` (base SQLite jetable) ; un appel
    direct à `SessionLocal()` l'ignorerait et irait taper la vraie base, donc
    on le respecte quand il existe."""
    override = websocket.app.dependency_overrides.get(get_db)
    generator = None
    if override is not None:
        generator = override()
        db = next(generator)
    else:
        db = SessionLocal()
    try:
        yield db
    except Exception:
        db.rollback()
        raise
    finally:
        # close() annule toute transaction restée ouverte (lecture seule,
        # rien à valider) et rend la connexion au pool.
        db.close()
        if generator is not None:
            generator.close()


def _touch_last_seen(websocket: WebSocket, user_id: int) -> None:
    """Une écriture aux seules transitions de connexion (ouverture,
    fermeture), jamais dans la boucle de réception : celle-ci est le chemin
    le plus chaud de l'API, et un UPDATE par trame reçue ferait payer à la
    base le débit du temps réel pour une information dont la granularité
    utile est la minute. « En ligne » couvre de toute façon l'intervalle
    entre les deux écritures, `last_seen_at` ne sert qu'après le départ.

    Un « vu à » perdu ne doit jamais faire échouer la connexion elle-même :
    toute erreur est annulée et journalisée, pas propagée."""
    try:
        with _short_session(websocket) as db:
            db.query(User).filter(User.id == user_id).update(
                {"last_seen_at": datetime.utcnow()}, synchronize_session=False
            )
            db.commit()
    except Exception as exc:
        logger.warning("[WS] « Vu à » non enregistré pour l'utilisateur %s: %s", user_id, exc)


@router.post("/ws/ticket")
async def create_ws_ticket(
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Un laissez-passer de quelques secondes pour ouvrir le WebSocket.

    Authentifié par le mécanisme ordinaire — en-tête `Authorization`, sur
    une requête HTTP dont l'URL ne porte aucun secret. C'est tout l'objet de
    la manœuvre : le jeton reste dans un en-tête, que personne ne journalise,
    et c'est le ticket qui voyage dans l'URL de la socket.

    Voir services/ws_ticket_service.py pour ce que le ticket garantit.
    """
    ticket, expires_in = ws_ticket_service.issue(
        db,
        user_id=current_user["user_id"],
        jti=current_user.get("jti"),
    )
    return {"ticket": ticket, "expires_in": expires_in}


def _authenticate(token: Optional[str], db: Session) -> int:
    """OBSOLÈTE — authentification par jeton d'accès dans l'URL.

    Conservée pour les applications DÉJÀ INSTALLÉES, qui se connectent
    encore ainsi et cesseraient de recevoir leurs messages du jour au
    lendemain. À retirer une fois le parc renouvelé ; d'ici là, chaque usage
    est journalisé pour qu'on sache quand c'est devenu possible.
    """
    if not token:
        raise HTTPException(status_code=401, detail="Token manquant")
    payload = verify_token(token, "access")
    _reject_if_revoked(db, payload)
    user_id = payload.get("user_id")
    if user_id is None:
        raise HTTPException(status_code=401, detail="Token invalide")
    logger.warning(
        "[WS] Connexion par JETON dans l'URL (client ancien) — utilisateur %s",
        user_id,
    )
    return user_id


async def _acknowledge_delivery(websocket: WebSocket, user_id: int) -> None:
    """Les messages envoyés à [user_id] pendant qu'il était hors ligne sont
    « remis » dès que son téléphone se reconnecte.

    L'accusé de remise n'était posé qu'à l'ENVOI, si le destinataire était
    en ligne à cet instant. Un message écrit à quelqu'un d'absent restait
    donc à une seule coche jusqu'à ce qu'il le LISE — même une fois son
    téléphone rallumé et le message reçu. Le rattrapage (/sync/events) que
    fait l'application en se connectant lui livre ces messages : c'est le
    moment de le dire à leurs expéditeurs.
    """
    from app.api.v1.messaging.messages import _serialize
    from app.models import DirectMessage, MessageStatus
    from app.services.messaging.sync_service import append_sync_event

    events = []
    # La session ne vit que le temps de lire et valider : l'envoi sur les
    # sockets (qui peut attendre) se fait APRÈS, connexion déjà rendue.
    with _short_session(websocket) as db:
        pending = (
            db.query(DirectMessage)
            .filter(DirectMessage.recipient_id == user_id, DirectMessage.status == MessageStatus.SENT)
            .order_by(DirectMessage.created_at.asc())
            .limit(500)
            .all()
        )
        if not pending:
            return
        now = datetime.utcnow()
        for message in pending:
            message.status = MessageStatus.DELIVERED
            message.delivered_at = now
            event = {"type": "message:status", "message": _serialize(message, message.sender_id)}
            events.append((message.sender_id, event, append_sync_event(db, message.sender_id, event)))
        db.commit()
        # Lus avant la fermeture : après close(), l'objet est détaché et un
        # attribut expiré par le commit ne serait plus relisible.
        ids = [(sender_id, event, row.id if row is not None else None) for sender_id, event, row in events]
    for sender_id, event, row_id in ids:
        if row_id is not None:
            event["sync_event_id"] = str(row_id)
        await manager.send_to_user(sender_id, event)


@router.websocket("/ws")
async def websocket_endpoint(
    websocket: WebSocket,
    ticket: Optional[str] = Query(None),
    token: Optional[str] = Query(None),
):
    """Ouverture du canal temps réel.

    `ticket` est le chemin nominal : un laissez-passer à usage unique, valable
    quelques secondes, obtenu par POST /ws/ticket (dont l'URL, elle, ne porte
    rien). `token` est l'ancien chemin, gardé le temps que le parc
    d'applications installées se renouvelle — voir _authenticate.

    Aucune session ne dépasse une opération : voir _short_session."""
    if ticket:
        with _short_session(websocket) as db:
            user_id = ws_ticket_service.consume(db, ticket)
        if user_id is None:
            # Expiré, déjà utilisé, inconnu, ou session révoquée : une seule
            # réponse pour tous les cas. Les distinguer dirait à un attaquant
            # si un ticket a existé, et lequel vaut la peine d'être rejoué.
            await websocket.close(code=4401)
            return
    else:
        try:
            with _short_session(websocket) as db:
                user_id = _authenticate(token, db)
        except HTTPException:
            await websocket.close(code=4401)
            return

    await websocket.accept()
    await manager.connect(user_id, websocket)
    _touch_last_seen(websocket, user_id)
    logger.info("[WS] Utilisateur %s connecté", user_id)
    try:
        await _acknowledge_delivery(websocket, user_id)
    except Exception:  # noqa: BLE001 — jamais au prix de la connexion
        logger.warning("[WS] accusés de remise non envoyés pour %s", user_id, exc_info=True)

    try:
        while True:
            data = await websocket.receive_json()
            if data.get("type") == "ping":
                await websocket.send_json({"type": "pong"})
            else:
                # Autres messages entrants du client (abonnement de
                # présence…) : délégués, ce module n'en connaît pas le détail.
                await presence_watch.handle_client_message(user_id, data, db)
    except WebSocketDisconnect:
        pass
    except Exception as exc:
        logger.warning("[WS] Erreur pour l'utilisateur %s: %s", user_id, exc)
    finally:
        await manager.disconnect(user_id, websocket)
        # Après le retrait de la connexion : c'est cet instant que le « vu à »
        # doit désigner, et l'ordre garantit que plus personne ne verra
        # « en ligne » avec une date d'activité antérieure à la fermeture.
        _touch_last_seen(websocket, user_id)
        logger.info("[WS] Utilisateur %s déconnecté", user_id)
