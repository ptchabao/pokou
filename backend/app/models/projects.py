"""Gestion de projets de la console : un projet et ses objets (WBS, jalons,
ressources, budget, risques, qualité…). Tables simples, indexées sur
`project_id` ; tout se supprime en cascade avec le projet."""
from datetime import datetime

from sqlalchemy import (
    Boolean, Column, Date, DateTime, Float, ForeignKey, Index, Integer, Numeric,
    String, Text, UniqueConstraint,
)

from app.core.database import Base


def _pid():
    return Column(Integer, ForeignKey("projects.id", ondelete="CASCADE"), nullable=False, index=True)


def _user_fk(**kw):
    return Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, **kw)


class _Stamped:
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class Project(Base, _Stamped):
    __tablename__ = "projects"

    id = Column(Integer, primary_key=True, index=True)
    code = Column(String(30), unique=True, nullable=False, index=True)
    name = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    portfolio = Column(String(120), nullable=True, index=True)
    program = Column(String(120), nullable=True, index=True)
    category = Column(String(80), nullable=True, index=True)
    priority = Column(String(12), nullable=False, default="normal", index=True)
    status = Column(String(12), nullable=False, default="idea", index=True)
    start_date = Column(Date, nullable=True)
    end_date = Column(Date, nullable=True)
    manager_id = _user_fk(index=True)
    budget_amount = Column(Numeric(16, 2), nullable=True)
    currency = Column(String(3), nullable=False, default="XOF")
    # Identification et étude
    need = Column(Text, nullable=True)
    opportunity = Column(Text, nullable=True)
    feasibility = Column(Text, nullable=True)
    relevance_score = Column(Integer, nullable=True)
    # Cadrage
    objectives = Column(Text, nullable=True)
    scope = Column(Text, nullable=True)
    expected_results = Column(Text, nullable=True)
    beneficiaries = Column(Text, nullable=True)
    constraints = Column(Text, nullable=True)
    created_by = _user_fk()


class ProjectWbs(Base, _Stamped):
    """Élément de la structure de découpage : arbre parent/enfant."""
    __tablename__ = "project_wbs"

    id = Column(Integer, primary_key=True, index=True)
    project_id = _pid()
    parent_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="CASCADE"), nullable=True, index=True)
    code = Column(String(30), nullable=True)
    name = Column(String(200), nullable=False)
    kind = Column(String(12), nullable=False, default="task")
    description = Column(Text, nullable=True)
    start_date = Column(Date, nullable=True)
    end_date = Column(Date, nullable=True)
    progress = Column(Integer, nullable=False, default=0)
    status = Column(String(12), nullable=False, default="todo", index=True)
    priority = Column(String(12), nullable=False, default="normal")
    assignee_id = _user_fk(index=True)
    position = Column(Integer, nullable=False, default=0)


class ProjectDependency(Base):
    """Dépendance fin → début : le successeur ne commence qu'après la fin du
    prédécesseur (+ `lag_days`)."""
    __tablename__ = "project_dependencies"
    __table_args__ = (UniqueConstraint("predecessor_id", "successor_id", name="uq_project_dependency"),)

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    predecessor_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="CASCADE"), nullable=False, index=True)
    successor_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="CASCADE"), nullable=False, index=True)
    lag_days = Column(Integer, nullable=False, default=0)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class ProjectMilestone(Base, _Stamped):
    __tablename__ = "project_milestones"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    wbs_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="SET NULL"), nullable=True)
    name = Column(String(200), nullable=False)
    due_date = Column(Date, nullable=False, index=True)
    status = Column(String(12), nullable=False, default="planned")
    notes = Column(Text, nullable=True)


class ProjectResource(Base, _Stamped):
    __tablename__ = "project_resources"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    name = Column(String(160), nullable=False)
    kind = Column(String(12), nullable=False, default="person")
    user_id = _user_fk()
    capacity_pct = Column(Integer, nullable=False, default=100)
    unit_cost = Column(Numeric(16, 2), nullable=True)
    currency = Column(String(3), nullable=False, default="XOF")
    notes = Column(Text, nullable=True)


class ProjectAssignment(Base, _Stamped):
    __tablename__ = "project_assignments"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    resource_id = Column(Integer, ForeignKey("project_resources.id", ondelete="CASCADE"), nullable=False, index=True)
    wbs_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="CASCADE"), nullable=True, index=True)
    allocation_pct = Column(Integer, nullable=False, default=100)
    start_date = Column(Date, nullable=True)
    end_date = Column(Date, nullable=True)


class ProjectBudgetLine(Base, _Stamped):
    """Estimation, budget initial, financement, engagement, dépense ou
    prévision : le `kind` dit laquelle. Montants dans la devise de la ligne."""
    __tablename__ = "project_budget_lines"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    kind = Column(String(12), nullable=False, index=True)
    label = Column(String(200), nullable=False)
    category = Column(String(80), nullable=True)
    amount = Column(Numeric(16, 2), nullable=False)
    currency = Column(String(3), nullable=False, default="XOF")
    line_date = Column(Date, nullable=True)
    wbs_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="SET NULL"), nullable=True)
    source = Column(String(160), nullable=True)
    notes = Column(Text, nullable=True)


class ProjectStakeholder(Base, _Stamped):
    __tablename__ = "project_stakeholders"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    name = Column(String(200), nullable=False)
    kind = Column(String(12), nullable=False, default="partner")
    organization = Column(String(200), nullable=True)
    contact = Column(String(200), nullable=True)
    influence = Column(Integer, nullable=False, default=3)
    interest = Column(Integer, nullable=False, default=3)
    notes = Column(Text, nullable=True)


class ProjectMember(Base, _Stamped):
    """Équipe du projet : rôle et responsabilités."""
    __tablename__ = "project_members"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    user_id = _user_fk()
    name = Column(String(160), nullable=False)
    role = Column(String(120), nullable=False)
    responsibilities = Column(Text, nullable=True)
    contact = Column(String(200), nullable=True)


class ProjectComment(Base):
    """Commentaire sur une tâche (`target_type="wbs"`) ou message d'équipe
    (`target_type="project"`)."""
    __tablename__ = "project_comments"
    __table_args__ = (Index("ix_project_comments_target", "target_type", "target_id"),)

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    target_type = Column(String(10), nullable=False)
    target_id = Column(Integer, nullable=True)
    author_id = _user_fk()
    body = Column(Text, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class ProjectPurchase(Base, _Stamped):
    __tablename__ = "project_purchases"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    reference = Column(String(40), nullable=True)
    title = Column(String(200), nullable=False)
    status = Column(String(12), nullable=False, default="request", index=True)
    supplier_id = Column(Integer, ForeignKey("project_stakeholders.id", ondelete="SET NULL"), nullable=True)
    supplier_name = Column(String(200), nullable=True)
    amount = Column(Numeric(16, 2), nullable=True)
    currency = Column(String(3), nullable=False, default="XOF")
    requested_at = Column(Date, nullable=True)
    expected_at = Column(Date, nullable=True)
    received_at = Column(Date, nullable=True)
    notes = Column(Text, nullable=True)


class ProjectDocument(Base, _Stamped):
    __tablename__ = "project_documents"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    title = Column(String(200), nullable=False)
    doc_type = Column(String(20), nullable=False, default="other")
    version = Column(String(20), nullable=True)
    url = Column(String(500), nullable=True)
    media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    notes = Column(Text, nullable=True)
    uploaded_by = _user_fk()


class ProjectMeeting(Base, _Stamped):
    __tablename__ = "project_meetings"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    title = Column(String(200), nullable=False)
    held_at = Column(DateTime, nullable=False, index=True)
    location = Column(String(200), nullable=True)
    agenda = Column(Text, nullable=True)
    minutes = Column(Text, nullable=True)
    status = Column(String(12), nullable=False, default="planned")


class ProjectMeetingItem(Base, _Stamped):
    """Décision (`kind="decision"`) ou action de suivi (`kind="action"`)."""
    __tablename__ = "project_meeting_items"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    meeting_id = Column(Integer, ForeignKey("project_meetings.id", ondelete="CASCADE"), nullable=True, index=True)
    kind = Column(String(10), nullable=False)
    text = Column(Text, nullable=False)
    owner_id = _user_fk()
    due_date = Column(Date, nullable=True)
    status = Column(String(12), nullable=False, default="open")


class ProjectRisk(Base, _Stamped):
    __tablename__ = "project_risks"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    category = Column(String(80), nullable=True)
    probability = Column(Integer, nullable=False, default=3)
    impact = Column(Integer, nullable=False, default=3)
    criticality = Column(Integer, nullable=False, default=9, index=True)
    status = Column(String(12), nullable=False, default="open", index=True)
    mitigation = Column(Text, nullable=True)
    response_plan = Column(Text, nullable=True)
    owner_id = _user_fk()


class ProjectIndicator(Base, _Stamped):
    __tablename__ = "project_indicators"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    name = Column(String(200), nullable=False)
    kind = Column(String(12), nullable=False, default="performance")
    unit = Column(String(30), nullable=True)
    baseline = Column(Float, nullable=True)
    target = Column(Float, nullable=True)
    description = Column(Text, nullable=True)


class ProjectMeasurement(Base, _Stamped):
    __tablename__ = "project_measurements"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    indicator_id = Column(Integer, ForeignKey("project_indicators.id", ondelete="CASCADE"), nullable=False, index=True)
    value = Column(Float, nullable=False)
    measured_at = Column(Date, nullable=False)
    note = Column(Text, nullable=True)


class ProjectQuality(Base, _Stamped):
    """Critère, contrôle, non-conformité ou action corrective."""
    __tablename__ = "project_quality_items"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    kind = Column(String(12), nullable=False, index=True)
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    status = Column(String(12), nullable=False, default="open")
    result = Column(String(12), nullable=True)
    severity = Column(String(12), nullable=True)
    wbs_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="SET NULL"), nullable=True)
    owner_id = _user_fk()
    due_date = Column(Date, nullable=True)


class ProjectChange(Base, _Stamped):
    __tablename__ = "project_changes"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    impact_scope = Column(Text, nullable=True)
    impact_cost = Column(Numeric(16, 2), nullable=True)
    impact_days = Column(Integer, nullable=True)
    status = Column(String(12), nullable=False, default="draft", index=True)
    requested_by = _user_fk()
    decided_by = _user_fk()
    decided_at = Column(DateTime, nullable=True)
    decision_note = Column(Text, nullable=True)


class ProjectDeliverable(Base, _Stamped):
    __tablename__ = "project_deliverables"

    id = Column(Integer, primary_key=True)
    project_id = _pid()
    name = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    wbs_id = Column(Integer, ForeignKey("project_wbs.id", ondelete="SET NULL"), nullable=True)
    expected_date = Column(Date, nullable=True)
    obtained_date = Column(Date, nullable=True)
    status = Column(String(12), nullable=False, default="expected", index=True)
    evidence_url = Column(String(500), nullable=True)
    media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    validated_by = _user_fk()
    validated_at = Column(DateTime, nullable=True)


class ProjectEvaluation(Base, _Stamped):
    """Évaluation d'impact : une par projet."""
    __tablename__ = "project_evaluations"

    id = Column(Integer, primary_key=True)
    project_id = Column(Integer, ForeignKey("projects.id", ondelete="CASCADE"), nullable=False, unique=True)
    objectives_achievement = Column(Integer, nullable=True)
    effects = Column(Text, nullable=True)
    benefits = Column(Text, nullable=True)
    conclusions = Column(Text, nullable=True)
    evaluated_at = Column(Date, nullable=True)
    evaluated_by = _user_fk()


class ProjectClosure(Base, _Stamped):
    """Clôture : une par projet."""
    __tablename__ = "project_closures"

    id = Column(Integer, primary_key=True)
    project_id = Column(Integer, ForeignKey("projects.id", ondelete="CASCADE"), nullable=False, unique=True)
    report = Column(Text, nullable=True)
    final_acceptance_date = Column(Date, nullable=True)
    financial_closed = Column(Boolean, nullable=False, default=False)
    archived = Column(Boolean, nullable=False, default=False)
    lessons_learned = Column(Text, nullable=True)
    closed_at = Column(DateTime, nullable=True)
    closed_by = _user_fk()
