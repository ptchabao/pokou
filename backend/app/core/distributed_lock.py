"""Un verrou partagé, pour qu'une tâche planifiée ne s'exécute qu'une fois.

── Le problème ───────────────────────────────────────────────────────────

`Scheduler.start()` est appelé au démarrage de l'application. À une
instance, c'est correct. À dix, dix schedulers exécutent le même travail en
même temps : les webhooks des bots partent dix fois, la facturation tourne
dix fois.

Le symptôme est trompeur, parce qu'il ressemble à un bogue de la tâche
elle-même plutôt qu'à un défaut de déploiement.

── La correction ─────────────────────────────────────────────────────────

`SET clé valeur NX EX durée` : Redis pose la clé seulement si elle n'existe
pas, et l'opération est atomique. La première instance qui demande le verrou
l'obtient, les autres se taisent. Le verrou EXPIRE de lui-même, ce qui
règle le cas de l'instance qui meurt en le tenant — sans expiration, une
tâche planifiée cesserait définitivement de s'exécuter après un seul
plantage.

── Le repli ──────────────────────────────────────────────────────────────

Redis NON CONFIGURÉ (aucune `REDIS_URL` fournie : développement, tests) : le
verrou est accordé. C'est le comportement historique — une seule instance
qui exécute tout — et il est correct tant qu'il n'y en a qu'une.

Redis CONFIGURÉ mais injoignable : le verrou est REFUSÉ. Le configurer, c'est
déclarer qu'il y a (ou qu'il peut y avoir) plusieurs instances ; accorder le
verrou à chacune pendant la panne les ferait toutes ordonnancer en même
temps (webhooks et facturation en double). Mieux vaut un cycle manqué : les
instances réessaient (voir `Scheduler._wait_for_lock_loop`) dès que Redis
revient, et les tâches sont rattrapables.
"""
import logging
import time

from app.core.config import get_settings

logger = logging.getLogger(__name__)

_redis = None
_unavailable = False
_retry_at = 0.0

#: Redis configuré mais en panne : on ne retente pas à chaque appel (un
#: aller-retour par tentative), mais assez souvent pour reprendre vite.
RETRY_SECONDS = 15


def _configured() -> bool:
    """Une `REDIS_URL` a-t-elle été fournie explicitement (environnement ou
    .env) ? L'URL par défaut de `Settings` ne compte pas : elle ne sert qu'à
    donner une valeur en développement."""
    settings = get_settings()
    return "redis_url" in settings.model_fields_set and bool(settings.redis_url)


def _client():
    """Le client Redis, ouvert au premier besoin.

    Un échec est mémorisé : sans ça, chaque tentative de verrou paierait un
    aller-retour vers un Redis qu'on sait absent.
    """
    global _redis, _unavailable, _retry_at
    if _unavailable and time.monotonic() < _retry_at:
        return None
    if _redis is not None:
        return _redis
    try:
        import redis

        client = redis.from_url(get_settings().redis_url, decode_responses=True)
        client.ping()
        _redis = client
        _unavailable = False
        return _redis
    except Exception as exc:
        _unavailable = True
        if _configured():
            _retry_at = time.monotonic() + RETRY_SECONDS
            logger.error(
                "[Verrou] Redis configuré mais injoignable (%s) — le verrou "
                "n'est PAS pris, nouvel essai dans %ss",
                exc.__class__.__name__,
                RETRY_SECONDS,
            )
        else:
            # Non configuré : définitif, inutile de réessayer.
            _retry_at = float("inf")
            logger.warning(
                "[Verrou] Redis non configuré (%s) — les tâches planifiées "
                "s'exécutent sans coordination, ce qui reste correct à UNE instance",
                exc.__class__.__name__,
            )
        return None


def reset() -> None:
    """Oublie l'état du client — pour les tests."""
    global _redis, _unavailable, _retry_at
    _redis = None
    _unavailable = False
    _retry_at = 0.0


def acquire(name: str, ttl_seconds: int, owner: str) -> bool:
    """Tente de prendre le verrou `name`. Renvoie `True` si on l'a.

    `ttl_seconds` doit couvrir la durée de la tâche AVEC une marge : un
    verrou qui expire pendant l'exécution laisserait une seconde instance
    démarrer la même tâche. Mais pas trop long non plus — c'est aussi le
    temps pendant lequel la tâche ne repartira pas si l'instance meurt.
    """
    client = _client()
    if client is None:
        if _configured():
            logger.warning("[Verrou] %s refusé : Redis configuré mais injoignable", name)
            return False
        return True
    try:
        return bool(client.set(f"pokou:lock:{name}", owner, nx=True, ex=ttl_seconds))
    except Exception as exc:
        logger.warning("[Verrou] %s refusé, Redis ne répond pas : %s", name, exc)
        # Redis est configuré (on y était connecté) : en cas de doute on ne
        # prend PAS le verrou, sans quoi chaque instance se croirait
        # l'ordonnanceur pendant la panne.
        return False


def release(name: str, owner: str) -> None:
    """Rend le verrou, si on en est bien le propriétaire.

    La vérification du propriétaire compte : sans elle, une instance lente
    dont le verrou a expiré libérerait celui d'une AUTRE instance en train
    de travailler.
    """
    client = _client()
    if client is None:
        return
    try:
        key = f"pokou:lock:{name}"
        # Lu puis supprimé plutôt qu'un script Lua : la fenêtre entre les
        # deux est étroite, et le pire qu'elle produise est un verrou libéré
        # une fraction de seconde trop tôt — pas une double exécution, le
        # `nx` de `acquire` restant la vraie barrière.
        if client.get(key) == owner:
            client.delete(key)
    except Exception:
        pass
