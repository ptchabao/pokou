"""Pilotage Mahizu : les alertes reçues et le registre des lignes envoyées.

Voir services/mahizu_pilotage et docs/mahizu-pilotage.md. Rien ici ne
désigne une personne : les lignes envoyées sont des comptes agrégés (jour ou
heure), les alertes viennent de Mahizu, qui ne reçoit que ces comptes.
"""
from datetime import datetime

from sqlalchemy import JSON, Column, DateTime, Float, ForeignKey, Integer, String, Text, UniqueConstraint

from app.core.database import Base


class MahizuSignal(Base):
    """Une alerte (« signal ») levée par une surveillance Mahizu.

    Reçue par le webhook signé `POST /api/v1/webhooks/mahizu` ou rattrapée
    par la relecture `GET /mahizu/signals` depuis la console. `mahizu_id`
    est unique : c'est lui qui rend le webhook idempotent (Mahizu n'envoie
    qu'une fois, mais une relecture peut ramener une alerte déjà reçue)."""

    __tablename__ = "mahizu_signals"

    id = Column(Integer, primary_key=True, index=True)
    mahizu_id = Column(String(64), nullable=False, unique=True, index=True)
    #: LOW, MEDIUM, HIGH, CRITICAL.
    severity = Column(String(16), nullable=False, default="LOW", index=True)
    signal_type = Column(String(64), nullable=True)
    title = Column(String(255), nullable=False, default="")
    description = Column(Text, nullable=True)
    #: La source de données Mahizu et la surveillance qui ont levé l'alerte.
    datasource_id = Column(String(64), nullable=True, index=True)
    monitor_id = Column(String(64), nullable=True, index=True)
    #: Le statut chez Mahizu : NOTIFIED, MUTED, DETECTED, RESOLVED.
    mahizu_status = Column(String(16), nullable=True)
    confidence = Column(Float, nullable=True)
    mahizu_created_at = Column(DateTime, nullable=True)
    #: « webhook » ou « relecture ».
    received_via = Column(String(16), nullable=False, default="webhook")
    received_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    #: Les administrateurs prévenus (HIGH, CRITICAL) : quand.
    notified_at = Column(DateTime, nullable=True)
    handled_at = Column(DateTime, nullable=True, index=True)
    handled_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    handled_note = Column(String(500), nullable=True)
    #: L'objet `data` tel que reçu (champs de l'alerte, jamais de donnée
    #: personnelle : Mahizu n'en a reçu aucune).
    payload = Column(JSON, nullable=True)


class MahizuPilotageRow(Base):
    """Une ligne d'indicateurs déjà remise à une source Mahizu.

    Le registre sert à trois choses : ne renvoyer que ce qui manque
    (rattrapage après une panne, 30 jours au premier lancement), compter les
    lignes de chaque source (plafond de 10 000 en plan gratuit) et relire
    l'historique des valeurs qui ne se recalculent pas après coup (actifs du
    jour, solde Twilio) pour les moyennes sur 7 jours."""

    __tablename__ = "mahizu_pilotage_rows"
    __table_args__ = (UniqueConstraint("datasource_id", "row_id", name="uq_mahizu_pilotage_row"),)

    id = Column(Integer, primary_key=True, index=True)
    #: La clé de la source côté Pokou : inscriptions_jour, inscriptions_heure,
    #: paiements_jour, activite_jour, twilio_jour.
    source_key = Column(String(32), nullable=False, index=True)
    #: L'identifiant de la source chez Mahizu.
    datasource_id = Column(String(64), nullable=False, index=True)
    #: L'identifiant stable de la ligne (« inscriptions-2026-12-27 »).
    row_id = Column(String(80), nullable=False)
    period_start = Column(DateTime, nullable=False, index=True)
    #: « uploaded » (la première ligne, celle du CSV de création) ou « sent »
    #: (ajoutée par /rows ; Mahizu ignore une ligne qu'il avait déjà).
    outcome = Column(String(12), nullable=False, default="sent")
    row_values = Column(JSON, nullable=True)
    sent_at = Column(DateTime, default=datetime.utcnow, nullable=False)
