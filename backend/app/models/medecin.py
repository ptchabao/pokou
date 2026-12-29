"""Honam Médecin — l'agenda du médecin et la réservation du patient (lot 2).

Cahier v4.0, section 11.13 ; maquette du 28 déc., section 35 (Rendez-vous 0a
à M3) et section 40 (Tablette 2).

Ce que ces tables NE contiennent PAS, et c'est voulu (MED-05) : aucun motif
de consultation, aucun diagnostic, aucune ordonnance. Un rendez-vous chez un
médecin révèle déjà une donnée de santé ; on n'y ajoute rien. Le patient
réserve un créneau, le cabinet voit son nom et une partie de son numéro,
l'appel passe par Pokou.

L'heure d'un rendez-vous est l'heure du CABINET : `starts_at` est rangé en
UTC (sans fuseau, comme le reste de la base) et le décalage du pays du
cabinet (`utc_offset_minutes`) sert à l'afficher et à construire les
créneaux. Les pays d'Afrique de l'Ouest et du Centre n'ont pas d'heure
d'été : un décalage fixe suffit.
"""
from datetime import datetime

from sqlalchemy import JSON, Boolean, Column, DateTime, Float, ForeignKey, Integer, String, UniqueConstraint

from app.core.database import Base


class MedecinDoctor(Base):
    """Un médecin dont l'agenda a été ouvert par un commercial Pokou.

    Jamais d'inscription libre (MED-04) : la ligne naît dans la console,
    après que le commercial a vu la carte de l'Ordre au cabinet. Tant
    qu'elle n'existe pas — ou qu'elle n'est pas ACTIVE —, « Espace médecin »
    n'apparaît pas et les routes du médecin répondent 404.
    """
    __tablename__ = "medecin_doctors"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    #: Pays du cabinet. Afrique seulement (hébergement HDS exigé en France).
    country = Column(String(2), nullable=False, index=True)
    utc_offset_minutes = Column(Integer, nullable=False, default=0)
    #: « Dr Sélom Agbéko », tel qu'il apparaît dans la recherche.
    display_name = Column(String(120), nullable=False)
    #: Code de spécialité (voir services/medecin/rules.SPECIALTIES).
    specialty = Column(String(24), nullable=False, index=True)
    #: Numéro d'inscription à l'Ordre (« TG-MED-04127 »).
    ordre_number = Column(String(40), nullable=False)
    #: Carte de l'Ordre vue sur place : quand, par quel compte d'équipe, et
    #: le nom du commercial présent au cabinet (« Kossi »).
    ordre_verified_at = Column(DateTime, nullable=False)
    ordre_verified_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    commercial_name = Column(String(80), nullable=False)
    cabinet_name = Column(String(120), nullable=True)
    address = Column(String(255), nullable=False)
    quarter = Column(String(80), nullable=True)
    city = Column(String(80), nullable=False, index=True)
    latitude = Column(Float, nullable=True)
    longitude = Column(Float, nullable=True)
    #: Prix de la consultation, affiché aux patients, payé au cabinet. Pokou
    #: n'en prélève rien.
    consultation_price = Column(Integer, nullable=True)
    currency = Column(String(3), nullable=False, default="XOF")

    #: ACTIVE | SUSPENDED (désactivé par l'équipe, avec motif).
    status = Column(String(10), nullable=False, default="ACTIVE", index=True)
    status_reason = Column(String(280), nullable=True)
    status_changed_at = Column(DateTime, nullable=True)

    #: Horaires de la semaine, heure du cabinet :
    #: {"MON": [["08:00", "12:00"], ["15:00", "18:00"]], …, "SUN": []}.
    weekly_hours = Column(JSON, nullable=False, default=dict)
    #: Durée d'une consultation, en minutes (maquette M2 : 30 min).
    slot_minutes = Column(Integer, nullable=False, default=30)
    #: « Réserver jusqu'à » : combien de minutes avant le créneau la
    #: réservation en ligne se ferme (maquette M2 : 2 h avant).
    booking_cutoff_minutes = Column(Integer, nullable=False, default=120)
    #: Le médecin peut fermer la réservation en ligne (Tablette 2 :
    #: « Réservation en ligne ouverte »).
    online_booking_open = Column(Boolean, nullable=False, default=True)
    #: Première visite de l'espace (écran M0 vu, horaires enregistrés).
    onboarded_at = Column(DateTime, nullable=True)

    #: Abonnement (CGV C10) : 3 mois offerts, puis payé par un lien envoyé par
    #: le commercial. Aucun prix ni paiement dans l'application.
    trial_until = Column(DateTime, nullable=False)
    #: MONTHLY | YEARLY — la dernière formule payée.
    subscription_plan = Column(String(8), nullable=True)
    paid_until = Column(DateTime, nullable=True)
    #: Échéance couverte par chaque relance (J-7, J-1), pour ne pas la
    #: renvoyer à chaque passage.
    reminder_7d_for = Column(DateTime, nullable=True)
    reminder_1d_for = Column(DateTime, nullable=True)

    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class MedecinDoctorPiece(Base):
    """Une pièce versée au dossier du médecin par l'équipe (photo de la carte
    de l'Ordre, attestation…). Vue par l'équipe seule, jamais par les
    patients."""
    __tablename__ = "medecin_doctor_pieces"

    id = Column(Integer, primary_key=True, index=True)
    doctor_id = Column(Integer, ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False, index=True)
    media_asset_id = Column(Integer, ForeignKey("media_assets.id", ondelete="CASCADE"), nullable=False)
    #: ORDRE_CARD | OTHER
    kind = Column(String(16), nullable=False, default="ORDRE_CARD")
    note = Column(String(200), nullable=True)
    uploaded_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class MedecinAppointment(Base):
    """Un rendez-vous : réservé sur Pokou par un patient, ou ajouté par le
    médecin (pris par téléphone).

    `slot_key` (« <médecin>:<début> ») est UNIQUE tant que le rendez-vous
    tient, et vidé quand il est annulé : deux patients qui touchent le même
    créneau à la même seconde ne peuvent pas l'obtenir tous les deux
    (AC-MED-01). Plusieurs NULL sont permis, sous PostgreSQL comme SQLite.
    """
    __tablename__ = "medecin_appointments"
    __table_args__ = (UniqueConstraint("slot_key", name="uq_medecin_appointment_slot"),)

    id = Column(Integer, primary_key=True, index=True)
    doctor_id = Column(Integer, ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False, index=True)
    #: ONLINE (réservé sur Pokou) | PHONE (ajouté par le médecin).
    source = Column(String(8), nullable=False, default="ONLINE")
    #: Le compte qui a réservé (ONLINE). Vide pour un rendez-vous pris par
    #: téléphone.
    patient_user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=True, index=True)
    #: « Pour qui ? » : un proche. Son nom seul — rien d'autre sur lui.
    for_relative = Column(Boolean, nullable=False, default=False)
    relative_name = Column(String(80), nullable=True)
    #: Rendez-vous pris par téléphone : ce que le médecin a noté lui-même.
    contact_name = Column(String(80), nullable=True)
    contact_phone = Column(String(32), nullable=True)

    starts_at = Column(DateTime, nullable=False, index=True)
    ends_at = Column(DateTime, nullable=False)
    #: BOOKED | CANCELLED_PATIENT | CANCELLED_DOCTOR | NO_SHOW
    status = Column(String(18), nullable=False, default="BOOKED", index=True)
    slot_key = Column(String(48), nullable=True)
    #: « première visite » chez ce médecin (maquette M3), calculé à la
    #: réservation.
    first_visit = Column(Boolean, nullable=False, default=True)
    #: Vu par le médecin : tant que vide, le rendez-vous compte parmi les
    #: « nouveaux sur Pokou ».
    seen_by_doctor_at = Column(DateTime, nullable=True)
    moved_count = Column(Integer, nullable=False, default=0)
    #: Rappels envoyés (la veille, 2 h avant). Remis à zéro quand le
    #: rendez-vous est déplacé.
    reminder_eve_sent_at = Column(DateTime, nullable=True)
    reminder_2h_sent_at = Column(DateTime, nullable=True)
    cancelled_at = Column(DateTime, nullable=True)

    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class MedecinBlock(Base):
    """Un moment fermé par le médecin : « Bloquer un moment » (visite à
    domicile, formation) ou une absence (congés) qui ferme plusieurs jours."""
    __tablename__ = "medecin_blocks"

    id = Column(Integer, primary_key=True, index=True)
    doctor_id = Column(Integer, ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False, index=True)
    #: BLOCK | ABSENCE
    kind = Column(String(8), nullable=False, default="BLOCK")
    starts_at = Column(DateTime, nullable=False, index=True)
    ends_at = Column(DateTime, nullable=False)
    #: Ce que le médecin veut lire dans son agenda (« Visite à domicile »).
    #: Jamais montré aux patients : pour eux, le créneau n'existe pas.
    label = Column(String(80), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class MedecinConsent(Base):
    """L'accord exprès et horodaté du patient avant sa première réservation
    (cahier, section 20 : « consentement explicite et horodaté du patient
    avant […] la réservation d'un rendez-vous »). Retirable : un retrait
    empêche de nouvelles réservations, sans toucher aux rendez-vous pris."""
    __tablename__ = "medecin_consents"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    version = Column(String(16), nullable=False)
    consented_at = Column(DateTime, nullable=False)
    withdrawn_at = Column(DateTime, nullable=True)
