"""Calculs du module Projets : chemin critique, avancement, criticité.

Fonctions pures (aucun accès base) pour pouvoir les tester seules."""
from collections import defaultdict, deque
from datetime import date, timedelta
from typing import Optional

#: Criticité d'un risque = probabilité (1 à 5) × impact (1 à 5), de 1 à 25.
def criticality(probability: int, impact: int) -> int:
    return int(probability) * int(impact)


def criticality_level(score: int) -> str:
    """Niveau lisible : faible (1-4), modéré (5-9), élevé (10-14), critique (15-25)."""
    if score >= 15:
        return "critical"
    if score >= 10:
        return "high"
    if score >= 5:
        return "medium"
    return "low"


class ScheduleCycle(ValueError):
    """Les dépendances forment une boucle : pas de chemin critique."""


def would_cycle(edges: list[tuple[int, int]], new: tuple[int, int]) -> bool:
    """Ajouter `new` (prédécesseur, successeur) crée-t-il une boucle ?"""
    graph = defaultdict(list)
    for a, b in edges:
        graph[a].append(b)
    pred, succ = new
    if pred == succ:
        return True
    seen, stack = set(), [succ]
    while stack:
        node = stack.pop()
        if node == pred:
            return True
        if node in seen:
            continue
        seen.add(node)
        stack.extend(graph.get(node, []))
    return False


def compute_schedule(items: list[dict], deps: list[tuple[int, int, int]]) -> dict:
    """Chemin critique (méthode CPM) du réseau de tâches.

    `items` : {id, parent_id, start, end} (dates `date`). Seules les FEUILLES
    de l'arbre qui ont des dates entrent dans le calcul ; une dépendance qui
    vise un élément parent vaut pour toutes ses feuilles. `deps` : (prédécesseur,
    successeur, décalage en jours), de type fin → début.

    Les dates prévues servent de borne basse (« commencer au plus tôt à la
    date prévue ») ; la fin du projet est la plus tardive des fins au plus tôt.
    Rend {id: {es, ef, ls, lf, slack, critical, conflict}} (dates ISO) et
    `critical_path` (ids ordonnés), `finish`. `conflict` : la date prévue
    commence avant ce que les dépendances permettent."""
    by_id = {i["id"]: i for i in items}
    children = defaultdict(list)
    for i in items:
        if i.get("parent_id") in by_id:
            children[i["parent_id"]].append(i["id"])

    def leaves(node: int) -> list[int]:
        kids = children.get(node)
        if not kids:
            return [node]
        out: list[int] = []
        for k in kids:
            out.extend(leaves(k))
        return out

    nodes = {i["id"]: i for i in items if i["id"] not in children and i.get("start") and i.get("end")}
    if not nodes:
        return {"items": {}, "critical_path": [], "finish": None, "start": None}
    base = min(n["start"] for n in nodes.values())
    off = {k: (n["start"] - base).days for k, n in nodes.items()}
    dur = {k: max(1, (n["end"] - n["start"]).days + 1) for k, n in nodes.items()}

    succs: dict[int, list[tuple[int, int]]] = defaultdict(list)
    preds: dict[int, list[tuple[int, int]]] = defaultdict(list)
    seen_edges = set()
    for p, s, lag in deps:
        if p not in by_id or s not in by_id:
            continue
        for a in leaves(p):
            for b in leaves(s):
                if a in nodes and b in nodes and a != b and (a, b) not in seen_edges:
                    seen_edges.add((a, b))
                    succs[a].append((b, lag or 0))
                    preds[b].append((a, lag or 0))

    indeg = {k: len(preds.get(k, [])) for k in nodes}
    queue = deque(sorted(k for k, d in indeg.items() if d == 0))
    order: list[int] = []
    while queue:
        k = queue.popleft()
        order.append(k)
        for b, _ in succs.get(k, []):
            indeg[b] -= 1
            if indeg[b] == 0:
                queue.append(b)
    if len(order) != len(nodes):
        raise ScheduleCycle("Les dépendances forment une boucle")

    es: dict[int, int] = {}
    ef: dict[int, int] = {}
    conflict: dict[int, bool] = {}
    for k in order:
        earliest = max([ef[a] + lag for a, lag in preds.get(k, [])], default=0)
        es[k] = max(off[k], earliest)
        conflict[k] = off[k] < earliest
        ef[k] = es[k] + dur[k]
    finish = max(ef.values())
    lf: dict[int, int] = {}
    ls: dict[int, int] = {}
    for k in reversed(order):
        lf[k] = min([ls[b] - lag for b, lag in succs.get(k, [])], default=finish)
        ls[k] = lf[k] - dur[k]

    def day(n: int) -> str:
        return (base + timedelta(days=n)).isoformat()

    out = {}
    for k in order:
        slack = ls[k] - es[k]
        out[k] = {
            "es": day(es[k]), "ef": day(ef[k] - 1), "ls": day(ls[k]), "lf": day(lf[k] - 1),
            "slack": slack, "critical": slack == 0, "conflict": conflict[k],
        }
    path = sorted((k for k in order if out[k]["slack"] == 0), key=lambda k: (es[k], k))
    return {"items": out, "critical_path": path, "finish": day(finish - 1), "start": base.isoformat()}


def leaf_progress(items: list[dict], today: Optional[date] = None) -> dict:
    """Avancement réel et avancement prévu (au prorata des dates) du projet,
    pondérés par la durée des feuilles de la structure. `items` : {id,
    parent_id, start, end, progress}."""
    today = today or date.today()
    parents = {i["parent_id"] for i in items if i.get("parent_id") is not None}
    leaves = [i for i in items if i["id"] not in parents]
    if not leaves:
        return {"actual": 0, "planned": 0, "leaves": 0}
    total = actual = planned = 0.0
    for i in leaves:
        s, e = i.get("start"), i.get("end")
        w = max(1, (e - s).days + 1) if s and e else 1
        total += w
        actual += w * (i.get("progress") or 0)
        if s and e:
            if today >= e:
                p = 100
            elif today < s:
                p = 0
            else:
                p = 100 * ((today - s).days + 1) / w
            planned += w * p
    return {"actual": round(actual / total), "planned": round(planned / total), "leaves": len(leaves)}
