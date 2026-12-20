"""Le verrou qui garantit qu'UNE instance ordonnance.

`Scheduler.start()` tourne au démarrage de l'application. À dix
instances, dix schedulers exécutent le même travail : le rapport quotidien
part dix fois, les sources de données sont interrogées dix fois, les quotas
d'API tiers fondent d'autant. Le symptôme trompe — il ressemble à un bogue
de la tâche plutôt qu'à un défaut de déploiement.
"""
import pytest

from app.core import distributed_lock


class FakeRedis:
    """`SET NX EX` et rien d'autre — c'est tout ce dont le verrou dépend."""

    def __init__(self):
        self.store: dict[str, str] = {}

    def ping(self):
        return True

    def set(self, key, value, nx=False, ex=None):
        if nx and key in self.store:
            return None
        self.store[key] = value
        return True

    def get(self, key):
        return self.store.get(key)

    def delete(self, key):
        self.store.pop(key, None)


@pytest.fixture
def redis(monkeypatch):
    fake = FakeRedis()
    distributed_lock.reset()
    monkeypatch.setattr(distributed_lock, "_client", lambda: fake)
    yield fake
    distributed_lock.reset()


def test_une_seule_instance_obtient_le_verrou(redis):
    # Le cœur du sujet.
    assert distributed_lock.acquire("scheduler", 60, "inst-1") is True
    assert distributed_lock.acquire("scheduler", 60, "inst-2") is False
    assert distributed_lock.acquire("scheduler", 60, "inst-3") is False


def test_le_rendre_le_libere_pour_les_autres(redis):
    distributed_lock.acquire("scheduler", 60, "inst-1")
    distributed_lock.release("scheduler", "inst-1")

    assert distributed_lock.acquire("scheduler", 60, "inst-2") is True


def test_on_ne_libere_PAS_le_verrou_d_un_autre(redis):
    """Sans la vérification du propriétaire, une instance lente dont le
    verrou a expiré libérerait celui d'une autre, en train de travailler."""
    distributed_lock.acquire("scheduler", 60, "inst-1")

    distributed_lock.release("scheduler", "inst-2")

    assert distributed_lock.acquire("scheduler", 60, "inst-2") is False


def test_deux_verrous_differents_ne_se_genent_pas(redis):
    assert distributed_lock.acquire("scheduler", 60, "inst-1") is True
    assert distributed_lock.acquire("purge", 60, "inst-1") is True


def test_sans_redis_le_verrou_est_ACCORDE(monkeypatch):
    """Redis absent ne doit pas arrêter les tâches planifiées.

    C'est le comportement d'aujourd'hui — une instance qui exécute tout — et
    il est correct tant qu'il n'y en a qu'une. Refuser serait pire : la
    tâche ne s'exécuterait plus du tout.
    """
    distributed_lock.reset()
    monkeypatch.setattr(distributed_lock, "_client", lambda: None)
    monkeypatch.setattr(distributed_lock, "_configured", lambda: False)

    assert distributed_lock.acquire("scheduler", 60, "inst-1") is True
    # Et rendre un verrou qui n'existe pas ne lève pas.
    distributed_lock.release("scheduler", "inst-1")


def test_un_redis_configure_qui_tombe_en_route_REFUSE_le_verrou(monkeypatch):
    """Redis est configuré : plusieurs instances existent. Les laisser toutes
    prendre le verrou pendant la panne les ferait ordonnancer ensemble."""

    class Casse:
        def set(self, *a, **k):
            raise RuntimeError("Redis coupé")

    distributed_lock.reset()
    monkeypatch.setattr(distributed_lock, "_client", lambda: Casse())

    assert distributed_lock.acquire("scheduler", 60, "inst-1") is False


def test_redis_configure_mais_injoignable_ne_prend_pas_le_verrou(monkeypatch):
    distributed_lock.reset()
    monkeypatch.setattr(distributed_lock, "_client", lambda: None)
    monkeypatch.setattr(distributed_lock, "_configured", lambda: True)

    assert distributed_lock.acquire("scheduler", 60, "inst-1") is False


def test_configured_suit_la_presence_explicite_de_redis_url(monkeypatch):
    from app.core.config import Settings

    monkeypatch.setattr(distributed_lock, "get_settings", lambda: Settings(redis_url="redis://x:6379/0"))
    assert distributed_lock._configured() is True
    monkeypatch.setattr(distributed_lock, "get_settings", lambda: Settings(redis_url=""))
    assert distributed_lock._configured() is False


def test_chaque_worker_du_meme_pod_a_son_propre_proprietaire(monkeypatch):
    """Même POKOU_INSTANCE_ID (nom du pod) : deux processus doivent rester
    distincts, sinon le second renouvellerait le verrou du premier."""
    from app.core import instance

    monkeypatch.setenv("POKOU_INSTANCE_ID", "pod-1")
    monkeypatch.setattr(instance, "_cached", None)
    premier = instance.process_instance_id()
    assert premier == instance.process_instance_id()  # stable dans le processus
    assert premier.startswith("pod-1-")

    monkeypatch.setattr(instance, "_cached", None)  # « un autre processus »
    assert instance.process_instance_id() != premier


def test_le_scheduler_declare_une_duree_de_verrou_plus_longue_que_son_renouvellement():
    """Sinon le verrou expirerait entre deux renouvellements, et une seconde
    instance démarrerait ses propres boucles — deux ordonnanceurs."""
    from app.core.scheduler import Scheduler

    assert Scheduler.LOCK_RENEW_SECONDS < Scheduler.LOCK_TTL_SECONDS
    # Avec une marge : un pic de charge ne doit pas suffire à perdre le
    # verrou.
    assert Scheduler.LOCK_RENEW_SECONDS * 2 <= Scheduler.LOCK_TTL_SECONDS
