"""Module « Projets » de la console : /admin/projects/...

Permissions : projects.view (lire), projects.manage (créer, modifier,
supprimer), projects.finance (budget, engagements, dépenses et tous les
montants). Sans projects.view, aucune donnée de projet ne sort. Chaque
création, modification ou suppression entre dans le journal d'audit."""
from datetime import date, datetime
from decimal import Decimal, InvalidOperation
from typing import Any, Callable, Optional

from fastapi import APIRouter, Body, Depends, HTTPException, Query, Request
from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import permissions_of, require_permission
from app.models import AuditLog, MediaAsset, User, UserRole
from app.models import projects as m
from app.services.project_planning import (
    ScheduleCycle, compute_schedule, criticality, criticality_level, leaf_progress, would_cycle,
)

router = APIRouter(prefix="/admin/projects", tags=["Projets"])

view_perm = require_permission("projects.view")
manage_perm = require_permission("projects.manage")

PRIORITIES = ("low", "normal", "high", "critical")
STATUSES = ("idea", "study", "framing", "planned", "running", "suspended", "closed", "abandoned")
#: Cycle de vie : idée → étude → cadrage → planifié → en cours → suspendu → clôturé / abandonné.
TRANSITIONS = {
    "idea": {"study", "abandoned"},
    "study": {"idea", "framing", "abandoned"},
    "framing": {"study", "planned", "abandoned"},
    "planned": {"framing", "running", "abandoned"},
    "running": {"suspended", "abandoned"},   # la clôture passe par /close
    "suspended": {"running", "abandoned"},
    "closed": set(),
    "abandoned": set(),
}
FIN_FIELDS = {"budget_amount", "amount", "unit_cost", "impact_cost"}


def _err(msg: str, code: int = 422):
    raise HTTPException(status_code=code, detail=msg)


# ── Champs : (type, argument, obligatoire) ──────────────────────────────
def S(n=200, req=False): return ("s", n, req)
def T(req=False): return ("t", None, req)
def I(lo=0, hi=1_000_000, req=False): return ("i", (lo, hi), req)
def F(req=False): return ("f", None, req)
def M(req=False): return ("m", None, req)
def D(req=False): return ("d", None, req)
def DT(req=False): return ("dt", None, req)
def B(): return ("b", None, False)
def E(choices, req=False): return ("e", tuple(choices), req)
def REF(model, req=False): return ("ref", model, req)
def USER(): return ("user", None, False)
def CUR(): return ("cur", None, False)


class Res:
    def __init__(self, model, fields, order=None, filters=(), finance=False, before=None, label=""):
        self.model, self.fields, self.filters, self.finance, self.before = model, fields, filters, finance, before
        self.order = order or (lambda mod: [mod.id])
        self.label = label or model.__tablename__


def _coerce(db: Session, pid: int, name: str, spec, value):
    kind, arg, _ = spec
    try:
        if kind in ("s", "t"):
            v = str(value).strip()
            if kind == "s" and len(v) > arg:
                _err(f"« {name} » : {arg} caractères au plus")
            return v
        if kind == "i":
            v = int(value)
            if not arg[0] <= v <= arg[1]:
                _err(f"« {name} » doit être entre {arg[0]} et {arg[1]}")
            return v
        if kind == "f":
            return float(value)
        if kind == "m":
            return Decimal(str(value))
        if kind == "d":
            return value if isinstance(value, date) else date.fromisoformat(str(value)[:10])
        if kind == "dt":
            return datetime.fromisoformat(str(value).replace("Z", "+00:00")).replace(tzinfo=None)
        if kind == "b":
            return bool(value)
        if kind == "e":
            if value not in arg:
                _err(f"« {name} » : valeur inconnue ({value})")
            return value
        if kind == "cur":
            v = str(value).upper().strip()
            if len(v) != 3 or not v.isalpha():
                _err("Devise : code à 3 lettres")
            return v
        if kind == "user":
            u = db.query(User).filter(User.id == int(value)).first()
            if u is None or u.role in (None, UserRole.USER):
                _err("Responsable : membre de l'équipe introuvable")
            return u.id
        if kind == "ref":
            row = db.query(arg).filter(arg.id == int(value)).first()
            if row is None or getattr(row, "project_id", pid) != pid:
                _err(f"« {name} » : élément introuvable dans ce projet")
            return row.id
    except HTTPException:
        raise
    except (ValueError, TypeError, InvalidOperation):
        _err(f"« {name} » : valeur invalide")
    return value


def _clean(db: Session, res: Res, pid: int, data: dict, partial: bool, fin: bool) -> dict:
    out: dict[str, Any] = {}
    for name, spec in res.fields.items():
        required = spec[2]
        if name in FIN_FIELDS and not fin:
            continue
        if name not in data:
            if required and not partial:
                _err(f"Champ obligatoire : {name}")
            continue
        v = data[name]
        if v is None or v == "":
            if required:
                _err(f"Champ obligatoire : {name}")
            if getattr(res.model, name).property.columns[0].nullable:
                out[name] = None
            continue
        out[name] = _coerce(db, pid, name, spec, v)
    return out


def _jsonable(v):
    if isinstance(v, Decimal):
        return float(v)
    if isinstance(v, (date, datetime)):
        return v.isoformat()
    return v


def _row(obj, fin: bool, names: Optional[dict] = None) -> dict:
    out = {}
    for c in obj.__table__.columns:
        v = _jsonable(getattr(obj, c.name))
        if c.name in FIN_FIELDS and not fin:
            v = None
        out[c.name] = v
    for field, mapping in (names or {}).items():
        out[field + "_name"] = mapping.get(out.get(field))
    return out


def _user_names(db: Session, rows, fields) -> dict:
    ids = {getattr(r, f) for r in rows for f in fields if getattr(r, f, None)}
    if not ids:
        return {f: {} for f in fields}
    mapping = {u.id: (u.full_name or u.email or f"#{u.id}") for u in db.query(User).filter(User.id.in_(ids)).all()}
    return {f: mapping for f in fields}


def _has_fin(user: User) -> bool:
    return "projects.finance" in permissions_of(user)


def _project(db: Session, pid: int) -> m.Project:
    p = db.query(m.Project).filter(m.Project.id == pid).first()
    if p is None:
        _err("Projet introuvable", 404)
    return p


# ── Règles propres à certains objets ────────────────────────────────────
def _check_dates(start, end, what="dates"):
    if start and end and end < start:
        _err(f"La fin ne peut précéder le début ({what})")


def _before_wbs(db, pid, obj, data, user):
    start = data.get("start_date", obj.start_date)
    end = data.get("end_date", obj.end_date)
    _check_dates(start, end)
    parent_id = data.get("parent_id", obj.parent_id)
    if parent_id is not None and obj.id is not None:
        node = parent_id
        while node is not None:
            if node == obj.id:
                _err("Un élément ne peut pas être son propre ancêtre")
            node = db.query(m.ProjectWbs.parent_id).filter(m.ProjectWbs.id == node).scalar()
    if data.get("status") == "done":
        data["progress"] = 100
    elif data.get("progress") == 100 and "status" not in data:
        data["status"] = "done"


def _before_dep(db, pid, obj, data, user):
    pred = data.get("predecessor_id", obj.predecessor_id)
    succ = data.get("successor_id", obj.successor_id)
    if pred == succ:
        _err("Un élément ne peut pas dépendre de lui-même")
    edges = [(d.predecessor_id, d.successor_id) for d in
             db.query(m.ProjectDependency).filter(m.ProjectDependency.project_id == pid) if d.id != obj.id]
    if (pred, succ) in edges:
        _err("Cette dépendance existe déjà", 409)
    if would_cycle(edges, (pred, succ)):
        _err("Cette dépendance créerait une boucle", 409)


def _before_risk(db, pid, obj, data, user):
    p = data.get("probability", obj.probability or 3)
    i = data.get("impact", obj.impact or 3)
    data["criticality"] = criticality(p, i)


def _before_change(db, pid, obj, data, user):
    new = data.get("status")
    if new and new != obj.status:
        if new in ("approved", "rejected"):
            _err("Une demande se valide ou se refuse par la décision d'approbation", 409)
        if new == "implemented" and obj.status != "approved":
            _err("Seule une demande approuvée peut être mise en œuvre", 409)
    if obj.id is None:
        data["requested_by"] = user.id


def _before_deliverable(db, pid, obj, data, user):
    new = data.get("status")
    if new in ("validated", "received") and new != obj.status:
        data["validated_by"] = user.id
        data["validated_at"] = datetime.utcnow()
        if not (data.get("obtained_date") or obj.obtained_date):
            data["obtained_date"] = date.today()


def _before_purchase(db, pid, obj, data, user):
    if data.get("status") == "received" and not (data.get("received_at") or obj.received_at):
        data["received_at"] = date.today()


def _before_doc(db, pid, obj, data, user):
    url = data.get("url", obj.url)
    media = data.get("media_id", obj.media_id)
    if not url and not media:
        _err("Un document demande un fichier ou un lien")
    if url and not (url.startswith("http://") or url.startswith("https://") or url.startswith("/")):
        _err("Le lien doit commencer par http://, https:// ou /")
    if media and db.query(MediaAsset.id).filter(MediaAsset.id == media).first() is None:
        _err("Fichier introuvable")
    if obj.id is None:
        data["uploaded_by"] = user.id


def _before_milestone(db, pid, obj, data, user):
    pass


def _before_assignment(db, pid, obj, data, user):
    _check_dates(data.get("start_date", obj.start_date), data.get("end_date", obj.end_date))


def _before_measure(db, pid, obj, data, user):
    ind = data.get("indicator_id", obj.indicator_id)
    row = db.query(m.ProjectIndicator).filter(m.ProjectIndicator.id == ind, m.ProjectIndicator.project_id == pid).first()
    if row is None:
        _err("Indicateur introuvable dans ce projet")


def _before_comment(db, pid, obj, data, user):
    if obj.id is None:
        data["author_id"] = user.id
    if data.get("target_type", obj.target_type) == "wbs":
        tid = data.get("target_id", obj.target_id)
        if tid is None or db.query(m.ProjectWbs.id).filter(m.ProjectWbs.id == tid, m.ProjectWbs.project_id == pid).first() is None:
            _err("Tâche introuvable dans ce projet")


def _before_item(db, pid, obj, data, user):
    mid = data.get("meeting_id")
    if mid is not None and db.query(m.ProjectMeeting.id).filter(m.ProjectMeeting.id == mid, m.ProjectMeeting.project_id == pid).first() is None:
        _err("Réunion introuvable dans ce projet")


PRI = E(PRIORITIES)
RESOURCES: dict[str, Res] = {
    "wbs": Res(m.ProjectWbs, {
        "parent_id": REF(m.ProjectWbs), "code": S(30), "name": S(200, True),
        "kind": E(("program", "phase", "package", "activity", "task", "subtask")),
        "description": T(), "start_date": D(), "end_date": D(), "progress": I(0, 100),
        "status": E(("todo", "in_progress", "done", "blocked")), "priority": PRI,
        "assignee_id": USER(), "position": I(0, 100000),
    }, order=lambda x: [x.position, x.id], filters=("status", "kind", "assignee_id", "priority", "parent_id"),
        before=_before_wbs, label="élément de WBS"),
    "dependencies": Res(m.ProjectDependency, {
        "predecessor_id": REF(m.ProjectWbs, True), "successor_id": REF(m.ProjectWbs, True), "lag_days": I(-365, 365),
    }, before=_before_dep, label="dépendance"),
    "milestones": Res(m.ProjectMilestone, {
        "name": S(200, True), "due_date": D(True), "status": E(("planned", "reached", "missed")),
        "wbs_id": REF(m.ProjectWbs), "notes": T(),
    }, order=lambda x: [x.due_date, x.id], filters=("status",), before=_before_milestone, label="jalon"),
    "resources": Res(m.ProjectResource, {
        "name": S(160, True), "kind": E(("person", "equipment", "material", "vehicle")), "user_id": USER(),
        "capacity_pct": I(0, 1000), "unit_cost": M(), "currency": CUR(), "notes": T(),
    }, filters=("kind",), label="ressource"),
    "assignments": Res(m.ProjectAssignment, {
        "resource_id": REF(m.ProjectResource, True), "wbs_id": REF(m.ProjectWbs), "allocation_pct": I(0, 1000),
        "start_date": D(), "end_date": D(),
    }, filters=("resource_id", "wbs_id"), before=_before_assignment, label="affectation"),
    "budget": Res(m.ProjectBudgetLine, {
        "kind": E(("estimate", "initial", "financing", "commitment", "expense", "forecast"), True),
        "label": S(200, True), "category": S(80), "amount": M(True), "currency": CUR(), "line_date": D(),
        "wbs_id": REF(m.ProjectWbs), "source": S(160), "notes": T(),
    }, order=lambda x: [x.kind, x.line_date, x.id], filters=("kind", "category"), finance=True, label="ligne de budget"),
    "stakeholders": Res(m.ProjectStakeholder, {
        "name": S(200, True), "kind": E(("client", "partner", "funder", "supplier", "beneficiary", "authority", "other")),
        "organization": S(200), "contact": S(200), "influence": I(1, 5), "interest": I(1, 5), "notes": T(),
    }, filters=("kind",), label="partie prenante"),
    "members": Res(m.ProjectMember, {
        "user_id": USER(), "name": S(160, True), "role": S(120, True), "responsibilities": T(), "contact": S(200),
    }, label="membre d'équipe"),
    "comments": Res(m.ProjectComment, {
        "target_type": E(("wbs", "project"), True), "target_id": I(1, 10**9), "body": T(True),
    }, order=lambda x: [x.created_at, x.id], filters=("target_type", "target_id"), before=_before_comment, label="commentaire"),
    "purchases": Res(m.ProjectPurchase, {
        "reference": S(40), "title": S(200, True),
        "status": E(("request", "consultation", "quote", "ordered", "received", "cancelled")),
        "supplier_id": REF(m.ProjectStakeholder), "supplier_name": S(200), "amount": M(), "currency": CUR(),
        "requested_at": D(), "expected_at": D(), "received_at": D(), "notes": T(),
    }, filters=("status",), before=_before_purchase, label="achat"),
    "documents": Res(m.ProjectDocument, {
        "title": S(200, True), "doc_type": E(("contract", "plan", "report", "quote", "invoice", "proof", "minutes", "other")),
        "version": S(20), "url": S(500), "media_id": I(1, 10**9), "notes": T(),
    }, filters=("doc_type",), before=_before_doc, label="document"),
    "meetings": Res(m.ProjectMeeting, {
        "title": S(200, True), "held_at": DT(True), "location": S(200), "agenda": T(), "minutes": T(),
        "status": E(("planned", "held", "cancelled")),
    }, order=lambda x: [x.held_at.desc(), x.id], filters=("status",), label="réunion"),
    "meeting-items": Res(m.ProjectMeetingItem, {
        "meeting_id": I(1, 10**9), "kind": E(("decision", "action"), True), "text": T(True), "owner_id": USER(),
        "due_date": D(), "status": E(("open", "done", "cancelled")),
    }, filters=("kind", "status", "meeting_id"), before=_before_item, label="décision ou action"),
    "risks": Res(m.ProjectRisk, {
        "title": S(200, True), "description": T(), "category": S(80), "probability": I(1, 5), "impact": I(1, 5),
        "status": E(("open", "mitigated", "occurred", "closed")), "mitigation": T(), "response_plan": T(),
        "owner_id": USER(),
    }, order=lambda x: [x.criticality.desc(), x.id], filters=("status", "category"), before=_before_risk, label="risque"),
    "indicators": Res(m.ProjectIndicator, {
        "name": S(200, True), "kind": E(("performance", "cost", "schedule", "quality", "impact")),
        "unit": S(30), "baseline": F(), "target": F(), "description": T(),
    }, filters=("kind",), label="indicateur"),
    "measurements": Res(m.ProjectMeasurement, {
        "indicator_id": I(1, 10**9, True), "value": F(True), "measured_at": D(True), "note": T(),
    }, order=lambda x: [x.measured_at, x.id], filters=("indicator_id",), before=_before_measure, label="mesure"),
    "quality": Res(m.ProjectQuality, {
        "kind": E(("criterion", "control", "nonconformity", "corrective"), True), "title": S(200, True),
        "description": T(), "status": E(("open", "in_progress", "done", "cancelled")),
        "result": E(("pass", "fail", "pending")), "severity": E(("minor", "major", "critical")),
        "wbs_id": REF(m.ProjectWbs), "owner_id": USER(), "due_date": D(),
    }, filters=("kind", "status"), label="élément qualité"),
    "changes": Res(m.ProjectChange, {
        "title": S(200, True), "description": T(), "impact_scope": T(), "impact_cost": M(), "impact_days": I(-3650, 3650),
        "status": E(("draft", "submitted", "approved", "rejected", "implemented")),
    }, filters=("status",), before=_before_change, label="demande de changement"),
    "deliverables": Res(m.ProjectDeliverable, {
        "name": S(200, True), "description": T(), "wbs_id": REF(m.ProjectWbs), "expected_date": D(),
        "obtained_date": D(), "status": E(("expected", "delivered", "validated", "received", "rejected")),
        "evidence_url": S(500), "media_id": I(1, 10**9),
    }, filters=("status",), before=_before_deliverable, label="livrable"),
}
USER_FIELDS = {
    "wbs": ("assignee_id",), "resources": ("user_id",), "members": ("user_id",), "comments": ("author_id",),
    "meeting-items": ("owner_id",), "risks": ("owner_id",), "quality": ("owner_id",),
    "changes": ("requested_by", "decided_by"), "deliverables": ("validated_by",), "documents": ("uploaded_by",),
}


def _res(name: str) -> Res:
    r = RESOURCES.get(name)
    if r is None:
        _err("Ressource inconnue", 404)
    return r


def _fin_gate(res: Res, user: User):
    if res.finance and not _has_fin(user):
        _err("Permission refusée : budget réservé à projects.finance", 403)


def _audit_item(db, user, request, action, project_id, res_name, obj_id, changes=None):
    _audit(db, user, action, "project", project_id, {"resource": res_name, "id": obj_id, **(changes or {})}, request)


# ── Projets ─────────────────────────────────────────────────────────────
PROJECT_FIELDS = {
    "code": S(30), "name": S(200, True), "description": T(), "portfolio": S(120), "program": S(120),
    "category": S(80), "priority": PRI, "start_date": D(), "end_date": D(), "manager_id": USER(),
    "budget_amount": M(), "currency": CUR(), "need": T(), "opportunity": T(), "feasibility": T(),
    "relevance_score": I(0, 100), "objectives": T(), "scope": T(), "expected_results": T(),
    "beneficiaries": T(), "constraints": T(),
}
PROJECT_RES = Res(m.Project, PROJECT_FIELDS, label="projet")


def _wbs_items(db: Session, pid: int) -> list[dict]:
    return [{"id": w.id, "parent_id": w.parent_id, "start": w.start_date, "end": w.end_date, "progress": w.progress}
            for w in db.query(m.ProjectWbs).filter(m.ProjectWbs.project_id == pid)]


def _project_json(db: Session, p: m.Project, fin: bool, with_progress=True) -> dict:
    out = _row(p, fin, _user_names(db, [p], ["manager_id", "created_by"]))
    if with_progress:
        out["progress"] = leaf_progress(_wbs_items(db, p.id))["actual"]
    return out


@router.get("/people")
def people(user: User = Depends(view_perm), db: Session = Depends(get_db)):
    """Membres de l'équipe console, pour les responsables."""
    rows = db.query(User).filter(User.role != UserRole.USER, User.is_active.is_(True)).order_by(User.full_name).all()
    return {"items": [{"id": u.id, "name": u.full_name or u.email or f"#{u.id}"} for u in rows]}


@router.get("/portfolio/dashboard")
def portfolio_dashboard(user: User = Depends(view_perm), db: Session = Depends(get_db)):
    fin = _has_fin(user)
    projects = db.query(m.Project).all()
    today = date.today()
    by_status = {s: 0 for s in STATUSES}
    by_priority = {p: 0 for p in PRIORITIES}
    by_category: dict[str, int] = {}
    budget_total = Decimal(0)
    late = []
    for p in projects:
        by_status[p.status] = by_status.get(p.status, 0) + 1
        by_priority[p.priority] = by_priority.get(p.priority, 0) + 1
        by_category[p.category or "Sans catégorie"] = by_category.get(p.category or "Sans catégorie", 0) + 1
        if p.budget_amount and p.status not in ("abandoned",):
            budget_total += p.budget_amount
        if p.end_date and p.end_date < today and p.status in ("planned", "running", "suspended"):
            late.append({"id": p.id, "code": p.code, "name": p.name, "end_date": p.end_date.isoformat()})
    active = [p for p in projects if p.status == "running"]
    progresses = [leaf_progress(_wbs_items(db, p.id))["actual"] for p in active]
    ids = [p.id for p in projects]
    crit = 0
    upcoming = []
    if ids:
        crit = db.query(func.count(m.ProjectRisk.id)).filter(
            m.ProjectRisk.project_id.in_(ids), m.ProjectRisk.status == "open", m.ProjectRisk.criticality >= 15).scalar()
        names = {p.id: p.name for p in projects}
        for ms in (db.query(m.ProjectMilestone).filter(m.ProjectMilestone.project_id.in_(ids),
                                                      m.ProjectMilestone.status == "planned",
                                                      m.ProjectMilestone.due_date >= today)
                   .order_by(m.ProjectMilestone.due_date).limit(6)):
            upcoming.append({"id": ms.id, "project_id": ms.project_id, "project": names.get(ms.project_id),
                             "name": ms.name, "due_date": ms.due_date.isoformat()})
    activity = [{"id": a.id, "action": a.action, "project_id": a.entity_id, "at": a.created_at.isoformat(),
                 "resource": (a.changes or {}).get("resource")}
                for a in db.query(AuditLog).filter(AuditLog.entity_type == "project").order_by(AuditLog.id.desc()).limit(8)]
    return {
        "total": len(projects), "by_status": by_status, "by_priority": by_priority,
        "by_category": [{"category": k, "count": v} for k, v in sorted(by_category.items(), key=lambda kv: -kv[1])],
        "running": len(active), "avg_progress": round(sum(progresses) / len(progresses)) if progresses else None,
        "late": late, "critical_risks": crit, "upcoming_milestones": upcoming,
        "budget_total": float(budget_total) if fin else None, "can_see_finance": fin, "activity": activity,
    }


@router.get("")
def list_projects(
    q: Optional[str] = None, status: Optional[str] = None, priority: Optional[str] = None,
    category: Optional[str] = None, portfolio: Optional[str] = None, program: Optional[str] = None,
    manager_id: Optional[int] = None, statuses: Optional[str] = Query(None, description="liste séparée par des virgules"),
    user: User = Depends(view_perm), db: Session = Depends(get_db),
):
    fin = _has_fin(user)
    query = db.query(m.Project)
    if q:
        like = f"%{q.strip()}%"
        query = query.filter(or_(m.Project.code.ilike(like), m.Project.name.ilike(like)))
    for col, val in ((m.Project.status, status), (m.Project.priority, priority), (m.Project.category, category),
                     (m.Project.portfolio, portfolio), (m.Project.program, program), (m.Project.manager_id, manager_id)):
        if val not in (None, ""):
            query = query.filter(col == val)
    if statuses:
        query = query.filter(m.Project.status.in_(statuses.split(",")))
    rows = query.order_by(m.Project.id.desc()).limit(1000).all()
    names = _user_names(db, rows, ["manager_id"])
    items = []
    for p in rows:
        j = _row(p, fin, names)
        j["progress"] = leaf_progress(_wbs_items(db, p.id))["actual"]
        items.append(j)
    facets = {
        "categories": sorted({c for (c,) in db.query(m.Project.category).distinct() if c}),
        "portfolios": sorted({c for (c,) in db.query(m.Project.portfolio).distinct() if c}),
        "programs": sorted({c for (c,) in db.query(m.Project.program).distinct() if c}),
    }
    return {"items": items, "facets": facets}


def _next_code(db: Session) -> str:
    n = (db.query(func.max(m.Project.id)).scalar() or 0) + 1
    while True:
        code = f"PRJ-{date.today().year}-{n:03d}"
        if db.query(m.Project.id).filter(m.Project.code == code).first() is None:
            return code
        n += 1


@router.post("", status_code=201)
def create_project(request: Request, body: dict = Body(...), user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    fin = _has_fin(user)
    data = _clean(db, PROJECT_RES, 0, body, False, fin)
    status = body.get("status") or "idea"
    if status not in ("idea", "study"):
        _err("Un projet naît à l'état « idée » ou « étude »")
    _check_dates(data.get("start_date"), data.get("end_date"))
    code = data.get("code") or _next_code(db)
    if db.query(m.Project.id).filter(m.Project.code == code).first():
        _err("Ce code de projet existe déjà", 409)
    p = m.Project(**{**data, "code": code, "status": status, "created_by": user.id})
    db.add(p)
    db.flush()
    _audit(db, user, "project_create", "project", p.id, {"resource": "project", "code": code, "name": p.name}, request)
    db.commit()
    return _project_json(db, p, fin)


@router.get("/{project_id}")
def get_project(project_id: int, user: User = Depends(view_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    out = _project_json(db, p, _has_fin(user))
    counts = {}
    for key, res in RESOURCES.items():
        if res.finance and not _has_fin(user):
            continue
        counts[key] = db.query(func.count(res.model.id)).filter(res.model.project_id == p.id).scalar()
    out["counts"] = counts
    out["allowed_transitions"] = sorted(TRANSITIONS.get(p.status, set()))
    return out


@router.put("/{project_id}")
def update_project(project_id: int, request: Request, body: dict = Body(...),
                   user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    if p.status in ("closed", "abandoned"):
        _err("Un projet clôturé ou abandonné ne se modifie plus", 409)
    fin = _has_fin(user)
    data = _clean(db, PROJECT_RES, p.id, body, True, fin)
    if "code" in data and data["code"] != p.code:
        if not data["code"] or db.query(m.Project.id).filter(m.Project.code == data["code"]).first():
            _err("Code vide ou déjà utilisé", 409)
    _check_dates(data.get("start_date", p.start_date), data.get("end_date", p.end_date))
    for k, v in data.items():
        setattr(p, k, v)
    _audit(db, user, "project_update", "project", p.id, {"resource": "project", "fields": sorted(data)}, request)
    db.commit()
    return _project_json(db, p, fin)


@router.delete("/{project_id}")
def delete_project(project_id: int, request: Request, user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    info = {"resource": "project", "code": p.code, "name": p.name}
    db.query(m.ProjectWbs).filter(m.ProjectWbs.project_id == p.id).update({m.ProjectWbs.parent_id: None})
    db.flush()
    # SQLite n'applique pas ON DELETE CASCADE sans PRAGMA : on supprime à la main.
    for res in reversed(list(RESOURCES.values())):
        if res.model is not m.ProjectWbs:
            db.query(res.model).filter(res.model.project_id == p.id).delete(synchronize_session=False)
    db.query(m.ProjectWbs).filter(m.ProjectWbs.project_id == p.id).delete(synchronize_session=False)
    for model in (m.ProjectEvaluation, m.ProjectClosure):
        db.query(model).filter(model.project_id == p.id).delete(synchronize_session=False)
    db.delete(p)
    _audit(db, user, "project_delete", "project", project_id, info, request)
    db.commit()
    return {"ok": True}


@router.post("/{project_id}/transition")
def transition(project_id: int, request: Request, body: dict = Body(...),
               user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    target = body.get("status")
    if target == "closed":
        _err("La clôture passe par « Clôture et capitalisation »", 409)
    if target not in TRANSITIONS.get(p.status, set()):
        _err(f"Passage impossible : {p.status} → {target}", 409)
    if target == "running" and not (p.start_date and p.manager_id):
        _err("Pour démarrer : une date de début et un responsable sont nécessaires", 409)
    before, p.status = p.status, target
    _audit(db, user, "project_transition", "project", p.id, {"resource": "project", "from": before, "to": target}, request)
    db.commit()
    return _project_json(db, p, _has_fin(user))


@router.post("/{project_id}/close")
def close_project(project_id: int, request: Request, user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    if p.status not in ("running", "suspended"):
        _err("Seul un projet en cours ou suspendu se clôture", 409)
    c = db.query(m.ProjectClosure).filter(m.ProjectClosure.project_id == p.id).first()
    if c is None or not c.final_acceptance_date or not c.financial_closed:
        _err("Clôture impossible : réception définitive et clôture financière requises", 409)
    c.closed_at, c.closed_by, p.status = datetime.utcnow(), user.id, "closed"
    _audit(db, user, "project_close", "project", p.id, {"resource": "project"}, request)
    db.commit()
    return _project_json(db, p, _has_fin(user))


# ── Évaluation et clôture : une ligne par projet ────────────────────────
SINGLETONS = {
    "evaluation": Res(m.ProjectEvaluation, {
        "objectives_achievement": I(0, 100), "effects": T(), "benefits": T(), "conclusions": T(), "evaluated_at": D(),
    }),
    "closure": Res(m.ProjectClosure, {
        "report": T(), "final_acceptance_date": D(), "financial_closed": B(), "archived": B(), "lessons_learned": T(),
    }),
}


def _singleton_get(name: str, project_id: int, user: User, db: Session):
    _project(db, project_id)
    res = SINGLETONS[name]
    row = db.query(res.model).filter(res.model.project_id == project_id).first()
    if row is None:
        return {"project_id": project_id, **{k: None for k in res.fields}}
    return _row(row, True)


@router.get("/{project_id}/evaluation")
def get_evaluation(project_id: int, user: User = Depends(view_perm), db: Session = Depends(get_db)):
    return _singleton_get("evaluation", project_id, user, db)


@router.get("/{project_id}/closure")
def get_closure(project_id: int, user: User = Depends(view_perm), db: Session = Depends(get_db)):
    return _singleton_get("closure", project_id, user, db)


def _singleton_put(name, project_id, request, body, user, db):
    _project(db, project_id)
    res = SINGLETONS[name]
    data = _clean(db, res, project_id, body, True, True)
    row = db.query(res.model).filter(res.model.project_id == project_id).first()
    if row is None:
        row = res.model(project_id=project_id)
        db.add(row)
    if name == "closure" and row.closed_at:
        _err("Le projet est clôturé : le dossier ne se modifie plus", 409)
    for k, v in data.items():
        setattr(row, k, v)
    if name == "evaluation":
        row.evaluated_by = user.id
    db.flush()
    _audit_item(db, user, request, "project_item_update", project_id, name, row.id, {"fields": sorted(data)})
    db.commit()
    return _row(row, True)


@router.put("/{project_id}/evaluation")
def put_evaluation(project_id: int, request: Request, body: dict = Body(...),
                   user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    return _singleton_put("evaluation", project_id, request, body, user, db)


@router.put("/{project_id}/closure")
def put_closure(project_id: int, request: Request, body: dict = Body(...),
                user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    return _singleton_put("closure", project_id, request, body, user, db)


# ── Gantt, chemin critique, synthèse ────────────────────────────────────
@router.get("/{project_id}/gantt")
def gantt(project_id: int, user: User = Depends(view_perm), db: Session = Depends(get_db)):
    p = _project(db, project_id)
    wbs = db.query(m.ProjectWbs).filter(m.ProjectWbs.project_id == p.id).order_by(m.ProjectWbs.position, m.ProjectWbs.id).all()
    deps = db.query(m.ProjectDependency).filter(m.ProjectDependency.project_id == p.id).all()
    milestones = db.query(m.ProjectMilestone).filter(m.ProjectMilestone.project_id == p.id).order_by(m.ProjectMilestone.due_date).all()
    try:
        sched = compute_schedule(
            [{"id": w.id, "parent_id": w.parent_id, "start": w.start_date, "end": w.end_date} for w in wbs],
            [(d.predecessor_id, d.successor_id, d.lag_days) for d in deps])
    except ScheduleCycle:
        sched = {"items": {}, "critical_path": [], "finish": None, "start": None, "error": "boucle"}
    names = _user_names(db, wbs, ["assignee_id"])
    items = []
    for w in wbs:
        row = _row(w, False, names)
        row["schedule"] = sched["items"].get(w.id)
        items.append(row)
    return {
        "project": {"id": p.id, "code": p.code, "name": p.name, "start_date": _jsonable(p.start_date), "end_date": _jsonable(p.end_date)},
        "items": items,
        "dependencies": [_row(d, False) for d in deps],
        "milestones": [_row(x, False) for x in milestones],
        "critical_path": sched["critical_path"], "finish": sched["finish"], "schedule_start": sched["start"],
        "error": sched.get("error"),
    }


def _budget_summary(db: Session, p: m.Project) -> dict:
    sums = {k: Decimal(0) for k in ("estimate", "initial", "financing", "commitment", "expense", "forecast")}
    other = 0
    for ln in db.query(m.ProjectBudgetLine).filter(m.ProjectBudgetLine.project_id == p.id):
        if ln.currency != p.currency:
            other += 1
            continue
        sums[ln.kind] += ln.amount
    reference = sums["initial"] or (p.budget_amount or Decimal(0))
    consumed = sums["expense"] + sums["commitment"]
    projected = sums["forecast"] if sums["forecast"] else consumed
    return {
        "currency": p.currency, **{k: float(v) for k, v in sums.items()}, "reference": float(reference),
        "consumed": float(consumed), "available": float(reference - consumed),
        "variance": float(reference - projected), "funding_gap": float(reference - sums["financing"]),
        "other_currency_lines": other,
    }


@router.get("/{project_id}/summary")
def summary(project_id: int, user: User = Depends(view_perm), db: Session = Depends(get_db)):
    """Suivi : avancement réel contre prévu, coûts, indicateurs, alertes."""
    p = _project(db, project_id)
    fin = _has_fin(user)
    today = date.today()
    items = _wbs_items(db, p.id)
    prog = leaf_progress(items, today)
    alerts = []
    wbs = db.query(m.ProjectWbs).filter(m.ProjectWbs.project_id == p.id).all()
    parents = {w.parent_id for w in wbs if w.parent_id}
    for w in wbs:
        if w.id not in parents and w.end_date and w.end_date < today and (w.progress or 0) < 100:
            alerts.append({"level": "danger", "kind": "task_late", "text": f"Tâche en retard : {w.name} (échéance {w.end_date.isoformat()})"})
        if w.status == "blocked":
            alerts.append({"level": "warning", "kind": "task_blocked", "text": f"Tâche bloquée : {w.name}"})
    for ms in db.query(m.ProjectMilestone).filter(m.ProjectMilestone.project_id == p.id, m.ProjectMilestone.status == "planned"):
        if ms.due_date < today:
            alerts.append({"level": "danger", "kind": "milestone_late", "text": f"Jalon dépassé : {ms.name} ({ms.due_date.isoformat()})"})
    for r in db.query(m.ProjectRisk).filter(m.ProjectRisk.project_id == p.id, m.ProjectRisk.status == "open", m.ProjectRisk.criticality >= 15):
        alerts.append({"level": "danger", "kind": "risk", "text": f"Risque critique ouvert : {r.title} ({r.criticality}/25)"})
    if p.end_date and p.end_date < today and p.status in ("planned", "running", "suspended"):
        alerts.append({"level": "danger", "kind": "project_late", "text": f"Date de fin du projet dépassée ({p.end_date.isoformat()})"})
    if prog["planned"] - prog["actual"] >= 15 and p.status == "running":
        alerts.append({"level": "warning", "kind": "slip", "text": f"Retard d'avancement : {prog['actual']} % réalisés pour {prog['planned']} % prévus"})
    budget = None
    if fin:
        budget = _budget_summary(db, p)
        if budget["reference"] and budget["consumed"] > budget["reference"]:
            alerts.append({"level": "danger", "kind": "budget", "text": "Budget dépassé : dépenses et engagements au-dessus du budget initial"})
    indicators = []
    for ind in db.query(m.ProjectIndicator).filter(m.ProjectIndicator.project_id == p.id).order_by(m.ProjectIndicator.id):
        last = (db.query(m.ProjectMeasurement).filter(m.ProjectMeasurement.indicator_id == ind.id)
                .order_by(m.ProjectMeasurement.measured_at.desc(), m.ProjectMeasurement.id.desc()).first())
        row = _row(ind, True)
        row["last_value"] = last.value if last else None
        row["last_at"] = last.measured_at.isoformat() if last else None
        gap = None
        if last and ind.target not in (None, 0):
            gap = round(100 * last.value / ind.target)
        row["achievement_pct"] = gap
        indicators.append(row)
    risks = db.query(m.ProjectRisk).filter(m.ProjectRisk.project_id == p.id, m.ProjectRisk.status == "open").all()
    return {
        "progress": prog, "alerts": alerts, "budget": budget, "indicators": indicators,
        "risks": {"open": len(risks), "critical": sum(1 for r in risks if r.criticality >= 15),
                  "max": max((r.criticality for r in risks), default=0)},
    }


# ── CRUD générique des objets d'un projet ───────────────────────────────
def _names_for(db, key, rows):
    fields = USER_FIELDS.get(key)
    return _user_names(db, rows, list(fields)) if fields else None


@router.get("/{project_id}/{resource}")
def list_items(project_id: int, resource: str, request: Request,
               user: User = Depends(view_perm), db: Session = Depends(get_db)):
    res = _res(resource)
    _project(db, project_id)
    _fin_gate(res, user)
    query = db.query(res.model).filter(res.model.project_id == project_id)
    for f in res.filters:
        val = request.query_params.get(f)
        if val not in (None, ""):
            col = getattr(res.model, f)
            query = query.filter(col == (int(val) if col.type.python_type is int and val.isdigit() else val))
    rows = query.order_by(*res.order(res.model)).limit(2000).all()
    fin = _has_fin(user)
    names = _names_for(db, resource, rows)
    return {"items": [_row(r, fin, names) for r in rows]}


@router.post("/{project_id}/{resource}", status_code=201)
def create_item(project_id: int, resource: str, request: Request, body: dict = Body(...),
                user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    res = _res(resource)
    p = _project(db, project_id)
    _fin_gate(res, user)
    if p.status in ("closed", "abandoned"):
        _err("Projet clôturé ou abandonné : plus de modification", 409)
    data = _clean(db, res, project_id, body, False, _has_fin(user))
    obj = res.model(project_id=project_id)
    if res.before:
        res.before(db, project_id, obj, data, user)
    if resource == "wbs" and "position" not in data:
        data["position"] = (db.query(func.max(m.ProjectWbs.position)).filter(m.ProjectWbs.project_id == project_id).scalar() or 0) + 1
    if resource in ("budget", "resources", "purchases") and "currency" not in data:
        data["currency"] = p.currency
    for k, v in data.items():
        setattr(obj, k, v)
    db.add(obj)
    db.flush()
    _audit_item(db, user, request, "project_item_create", project_id, resource, obj.id,
                {"label": getattr(obj, "name", None) or getattr(obj, "title", None) or getattr(obj, "label", None)})
    db.commit()
    return _row(obj, _has_fin(user), _names_for(db, resource, [obj]))


def _get_item(db, res: Res, project_id: int, item_id: int):
    obj = db.query(res.model).filter(res.model.id == item_id, res.model.project_id == project_id).first()
    if obj is None:
        _err("Élément introuvable", 404)
    return obj


@router.put("/{project_id}/{resource}/{item_id}")
def update_item(project_id: int, resource: str, item_id: int, request: Request, body: dict = Body(...),
                user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    res = _res(resource)
    p = _project(db, project_id)
    _fin_gate(res, user)
    if p.status in ("closed", "abandoned"):
        _err("Projet clôturé ou abandonné : plus de modification", 409)
    obj = _get_item(db, res, project_id, item_id)
    data = _clean(db, res, project_id, body, True, _has_fin(user))
    if res.before:
        res.before(db, project_id, obj, data, user)
    for k, v in data.items():
        setattr(obj, k, v)
    db.flush()
    _audit_item(db, user, request, "project_item_update", project_id, resource, obj.id, {"fields": sorted(data)})
    db.commit()
    return _row(obj, _has_fin(user), _names_for(db, resource, [obj]))


@router.delete("/{project_id}/{resource}/{item_id}")
def delete_item(project_id: int, resource: str, item_id: int, request: Request,
                user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    res = _res(resource)
    p = _project(db, project_id)
    _fin_gate(res, user)
    if p.status in ("closed", "abandoned"):
        _err("Projet clôturé ou abandonné : plus de modification", 409)
    obj = _get_item(db, res, project_id, item_id)
    if resource == "wbs":
        # Les enfants partent avec leur parent ; SQLite n'applique pas la cascade.
        stack, ids = [obj.id], []
        while stack:
            n = stack.pop()
            ids.append(n)
            stack.extend(i for (i,) in db.query(m.ProjectWbs.id).filter(m.ProjectWbs.parent_id == n))
        db.query(m.ProjectDependency).filter(or_(m.ProjectDependency.predecessor_id.in_(ids),
                                                 m.ProjectDependency.successor_id.in_(ids))).delete(synchronize_session=False)
        db.query(m.ProjectAssignment).filter(m.ProjectAssignment.wbs_id.in_(ids)).delete(synchronize_session=False)
        for model in (m.ProjectMilestone, m.ProjectBudgetLine, m.ProjectQuality, m.ProjectDeliverable):
            db.query(model).filter(model.wbs_id.in_(ids)).update({model.wbs_id: None}, synchronize_session=False)
        db.query(m.ProjectComment).filter(m.ProjectComment.target_type == "wbs", m.ProjectComment.target_id.in_(ids)).delete(synchronize_session=False)
        for n in reversed(ids):
            db.query(m.ProjectWbs).filter(m.ProjectWbs.id == n).delete(synchronize_session=False)
    elif resource == "indicators":
        db.query(m.ProjectMeasurement).filter(m.ProjectMeasurement.indicator_id == obj.id).delete(synchronize_session=False)
        db.delete(obj)
    elif resource == "resources":
        db.query(m.ProjectAssignment).filter(m.ProjectAssignment.resource_id == obj.id).delete(synchronize_session=False)
        db.delete(obj)
    elif resource == "meetings":
        db.query(m.ProjectMeetingItem).filter(m.ProjectMeetingItem.meeting_id == obj.id).delete(synchronize_session=False)
        db.delete(obj)
    else:
        db.delete(obj)
    _audit_item(db, user, request, "project_item_delete", project_id, resource, item_id)
    db.commit()
    return {"ok": True}


@router.post("/{project_id}/changes/{item_id}/decide")
def decide_change(project_id: int, item_id: int, request: Request, body: dict = Body(...),
                  user: User = Depends(manage_perm), db: Session = Depends(get_db)):
    """Approuver ou refuser une demande de changement soumise."""
    _project(db, project_id)
    obj = _get_item(db, RESOURCES["changes"], project_id, item_id)
    decision = body.get("decision")
    if decision not in ("approved", "rejected"):
        _err("Décision : approved ou rejected")
    if obj.status != "submitted":
        _err("Seule une demande soumise se décide", 409)
    obj.status, obj.decided_by, obj.decided_at = decision, user.id, datetime.utcnow()
    obj.decision_note = (body.get("note") or "").strip() or None
    _audit_item(db, user, request, "project_item_update", project_id, "changes", obj.id, {"decision": decision})
    db.commit()
    return _row(obj, _has_fin(user), _names_for(db, "changes", [obj]))
