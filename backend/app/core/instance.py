"""Identité d'un PROCESSUS de l'API.

`POKOU_INSTANCE_ID` porte le nom du pod en Kubernetes — mais un pod fait
tourner plusieurs workers uvicorn, chacun avec ses propres sockets et son
propre ordonnanceur. Utilisé tel quel comme identité, il faisait :

- ignorer par un worker les évènements publiés par l'autre worker du même
  pod (« c'est moi qui l'ai émis », voir ws_registry) ;
- écraser dans la table de présence le champ d'un worker par celui de son
  voisin ;
- partager le propriétaire du verrou de l'ordonnanceur (voir scheduler).

L'identifiant est donc `{hôte}-{pid}-{aléa}` : l'hôte (ou `POKOU_INSTANCE_ID`)
reste lisible dans les journaux, le pid et l'aléa le rendent unique par
processus. Calculé une fois par processus ; le pid est mémorisé avec lui pour
qu'un processus fils (fork après import) en génère un nouveau au lieu de
partager celui de son parent.
"""
import os
import socket
import uuid

_cached: "tuple[int, str] | None" = None


def process_instance_id() -> str:
    """L'identifiant de CE processus, stable pendant sa vie."""
    global _cached
    pid = os.getpid()
    if _cached is None or _cached[0] != pid:
        base = os.environ.get("POKOU_INSTANCE_ID") or socket.gethostname()
        _cached = (pid, f"{base}-{pid}-{uuid.uuid4().hex[:6]}")
    return _cached[1]
