"""Honam Médecin — les règles qui ne dépendent pas d'une route.

Créneaux (MED-01, AC-MED-01), règle des 2 h (MED-02), abonnement du médecin
(CGV C10 : 3 mois offerts, puis payé par un lien du commercial), heure du
cabinet.
"""
import calendar
import re
from datetime import date, datetime, time, timedelta
from typing import Iterable, Optional

from sqlalchemy.orm import Session

from app.models import MedecinAppointment, MedecinBlock, MedecinDoctor

DAYS = ("MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN")

#: Spécialités proposées (maquette Rendez-vous 1 : Généraliste, Pédiatre,
#: Gynécologue, Dentiste, puis les autres).
SPECIALTIES = (
    "GENERALIST", "PEDIATRICIAN", "GYNECOLOGIST", "DENTIST",
    "OPHTHALMOLOGIST", "CARDIOLOGIST", "DERMATOLOGIST", "ENT", "OTHER",
)

#: Horaires proposés à l'ouverture (maquette M2) : du lundi au vendredi
#: 8 h – 12 h et 15 h – 18 h, le samedi matin, le dimanche fermé.
DEFAULT_HOURS = {
    **{d: [["08:00", "12:00"], ["15:00", "18:00"]] for d in DAYS[:5]},
    "SAT": [["08:00", "12:00"]],
    "SUN": [],
}

SLOT_CHOICES = (10, 15, 20, 30, 45, 60)
CUTOFF_CHOICES = (0, 30, 60, 120, 240, 1440)

#: MED-02 : le patient déplace ou annule jusqu'à 2 h avant.
PATIENT_CHANGE_CUTOFF = timedelta(hours=2)
#: Jusqu'où l'on peut réserver (hypothèse : 60 jours).
BOOKING_HORIZON_DAYS = 60
#: Jours parcourus pour trouver les « prochains créneaux libres » d'une fiche.
NEXT_SLOTS_SCAN_DAYS = 14
NEXT_SLOTS_COUNT = 3

#: CGV C10 : l'agenda est offert 3 mois.
TRIAL_MONTHS = 3
#: Hypothèse (comme les pharmacies, BM-02) : 7 jours de grâce après
#: l'échéance avant de sortir de la recherche des médecins.
SUBSCRIPTION_GRACE_DAYS = 7
#: CGV C10 — montants connus de la CONSOLE seulement (jamais de l'appli).
PLAN_PRICES_FCFA = {"MONTHLY": 10000, "YEARLY": 100000}
PLAN_MONTHS = {"MONTHLY": 1, "YEARLY": 12}

#: Conservation des rendez-vous (données de santé) : la politique de
#: confidentialité ne fixe pas encore de durée ; hypothèse prudente de
#: 12 mois après la date du rendez-vous, puis effacement.
RETENTION_DAYS = 365

#: Version du texte d'accord affiché avant la première réservation.
CONSENT_VERSION = "2026-12-28"

#: Décalage horaire des pays où l'agenda est permis (aucune heure d'été).
UTC_OFFSET_MINUTES = {
    "BJ": 60, "NE": 60, "NG": 60, "CV": -60,
    "CM": 60, "CF": 60, "TD": 60, "CG": 60, "GQ": 60, "GA": 60,
}

_HHMM = re.compile(r"^([01]\d|2[0-3]):([0-5]\d)$")


def add_months(value: datetime, months: int) -> datetime:
    month = value.month - 1 + months
    year = value.year + month // 12
    month = month % 12 + 1
    day = min(value.day, calendar.monthrange(year, month)[1])
    return value.replace(year=year, month=month, day=day)


def offset_for(country: str) -> int:
    return UTC_OFFSET_MINUTES.get((country or "").upper(), 0)


def to_local(doctor: MedecinDoctor, utc: datetime) -> datetime:
    return utc + timedelta(minutes=doctor.utc_offset_minutes or 0)


def to_utc(doctor: MedecinDoctor, local: datetime) -> datetime:
    return local - timedelta(minutes=doctor.utc_offset_minutes or 0)


def parse_local(value: str) -> datetime:
    """« 2026-12-15T09:30 » (heure du cabinet) → datetime sans fuseau."""
    try:
        parsed = datetime.fromisoformat(value.strip())
    except (ValueError, AttributeError) as exc:
        raise ValueError("Date et heure invalides") from exc
    if parsed.tzinfo is not None:
        raise ValueError("L'heure du cabinet s'écrit sans fuseau")
    return parsed.replace(second=0, microsecond=0)


def _minutes(hhmm: str) -> int:
    match = _HHMM.match(hhmm or "")
    if not match:
        raise ValueError(f"Heure invalide : {hhmm}")
    return int(match.group(1)) * 60 + int(match.group(2))


def validate_hours(hours: dict) -> dict:
    """Des plages « HH:MM » croissantes, sans chevauchement, par jour."""
    if not isinstance(hours, dict):
        raise ValueError("Horaires invalides")
    clean: dict[str, list] = {}
    for day in DAYS:
        ranges = hours.get(day) or []
        if not isinstance(ranges, list) or len(ranges) > 4:
            raise ValueError("Quatre plages au plus par jour")
        previous_end = -1
        out = []
        for item in sorted(ranges, key=lambda r: _minutes(r[0]) if isinstance(r, (list, tuple)) and r else 0):
            if not isinstance(item, (list, tuple)) or len(item) != 2:
                raise ValueError("Plage invalide")
            start, end = _minutes(item[0]), _minutes(item[1])
            if end <= start or start < previous_end:
                raise ValueError("Plages qui se chevauchent ou vides")
            previous_end = end
            out.append([item[0], item[1]])
        clean[day] = out
    return clean


def day_slot_starts(doctor: MedecinDoctor, day: date) -> list[datetime]:
    """Les débuts de créneau d'un jour, heure du cabinet, d'après les
    horaires (avant les rendez-vous et les blocages)."""
    hours = (doctor.weekly_hours or DEFAULT_HOURS).get(DAYS[day.weekday()]) or []
    step = max(5, int(doctor.slot_minutes or 30))
    out = []
    for start_s, end_s in hours:
        start, end = _minutes(start_s), _minutes(end_s)
        cursor = start
        while cursor + step <= end:
            out.append(datetime.combine(day, time(cursor // 60, cursor % 60)))
            cursor += step
    return out


def _overlaps(a_start: datetime, a_end: datetime, b_start: datetime, b_end: datetime) -> bool:
    return a_start < b_end and b_start < a_end


def busy_ranges(db: Session, doctor: MedecinDoctor, start_utc: datetime, end_utc: datetime) -> list[tuple]:
    """Ce qui occupe l'agenda entre deux instants (UTC) : rendez-vous tenus
    et moments bloqués."""
    appointments = (
        db.query(MedecinAppointment.starts_at, MedecinAppointment.ends_at)
        .filter(
            MedecinAppointment.doctor_id == doctor.id,
            MedecinAppointment.status.in_(("BOOKED", "NO_SHOW")),
            MedecinAppointment.starts_at < end_utc,
            MedecinAppointment.ends_at > start_utc,
        )
        .all()
    )
    blocks = (
        db.query(MedecinBlock.starts_at, MedecinBlock.ends_at)
        .filter(
            MedecinBlock.doctor_id == doctor.id,
            MedecinBlock.starts_at < end_utc,
            MedecinBlock.ends_at > start_utc,
        )
        .all()
    )
    return [tuple(r) for r in appointments] + [tuple(r) for r in blocks]


def free_slots(
    db: Session, doctor: MedecinDoctor, first_day: date, days: int, now: datetime,
    *, limit: Optional[int] = None, ignore_appointment_id: Optional[int] = None,
) -> list[datetime]:
    """Les créneaux libres et réservables en ligne, heure du cabinet.

    Un créneau est libre s'il figure dans les horaires, ne chevauche ni un
    rendez-vous ni un moment bloqué, et commence après le délai « Réserver
    jusqu'à » (2 h par défaut)."""
    step = timedelta(minutes=max(5, int(doctor.slot_minutes or 30)))
    cutoff_utc = now + timedelta(minutes=int(doctor.booking_cutoff_minutes or 0))
    horizon_utc = now + timedelta(days=BOOKING_HORIZON_DAYS)
    start_utc = to_utc(doctor, datetime.combine(first_day, time(0, 0)))
    end_utc = to_utc(doctor, datetime.combine(first_day + timedelta(days=days), time(0, 0)))
    busy = busy_ranges(db, doctor, start_utc, end_utc)
    if ignore_appointment_id is not None:
        own = db.get(MedecinAppointment, ignore_appointment_id)
        if own is not None:
            busy = [b for b in busy if not (b[0] == own.starts_at and b[1] == own.ends_at)]
    out: list[datetime] = []
    for offset in range(days):
        for local_start in day_slot_starts(doctor, first_day + timedelta(days=offset)):
            slot_utc = to_utc(doctor, local_start)
            if slot_utc < cutoff_utc or slot_utc > horizon_utc:
                continue
            if any(_overlaps(slot_utc, slot_utc + step, b0, b1) for b0, b1 in busy):
                continue
            out.append(local_start)
            if limit is not None and len(out) >= limit:
                return out
    return out


def slot_is_free(
    db: Session, doctor: MedecinDoctor, local_start: datetime, now: datetime,
    *, ignore_appointment_id: Optional[int] = None,
) -> bool:
    return local_start in free_slots(
        db, doctor, local_start.date(), 1, now, ignore_appointment_id=ignore_appointment_id,
    )


def slot_key(doctor_id: int, starts_at_utc: datetime) -> str:
    return f"{doctor_id}:{starts_at_utc.strftime('%Y%m%d%H%M')}"


def conflicts(
    db: Session, doctor: MedecinDoctor, start_utc: datetime, end_utc: datetime,
    *, ignore_appointment_id: Optional[int] = None, include_blocks: bool = True,
) -> bool:
    """Un rendez-vous tenu (ou un moment bloqué) chevauche-t-il cet intervalle ?"""
    query = db.query(MedecinAppointment.id).filter(
        MedecinAppointment.doctor_id == doctor.id,
        MedecinAppointment.status == "BOOKED",
        MedecinAppointment.starts_at < end_utc,
        MedecinAppointment.ends_at > start_utc,
    )
    if ignore_appointment_id is not None:
        query = query.filter(MedecinAppointment.id != ignore_appointment_id)
    if query.first() is not None:
        return True
    if include_blocks:
        return db.query(MedecinBlock.id).filter(
            MedecinBlock.doctor_id == doctor.id,
            MedecinBlock.starts_at < end_utc,
            MedecinBlock.ends_at > start_utc,
        ).first() is not None
    return False


def patient_can_change(appointment: MedecinAppointment, now: datetime) -> bool:
    """MED-02 / AC-MED-01 : plus de déplacement ni d'annulation à moins de
    2 h du rendez-vous."""
    return appointment.status == "BOOKED" and appointment.starts_at - now >= PATIENT_CHANGE_CUTOFF


# ── Abonnement (sans prix dans l'application) ──────────────────────────


def subscription_end(doctor: MedecinDoctor) -> datetime:
    ends = [d for d in (doctor.trial_until, doctor.paid_until) if d is not None]
    return max(ends)


def subscription_state(doctor: MedecinDoctor, now: datetime) -> str:
    """OFFERED (3 mois offerts) | ACTIVE (payé) | LATE (échéance passée)."""
    if doctor.trial_until and now < doctor.trial_until:
        return "OFFERED"
    if doctor.paid_until and now < doctor.paid_until:
        return "ACTIVE"
    return "LATE"


def is_listed(doctor: MedecinDoctor, now: datetime) -> bool:
    """La fiche apparaît dans la recherche : médecin actif, abonnement offert
    ou payé (ou dans les 7 jours de grâce). « Seuls les médecins abonnés
    apparaissent » (RDV-1)."""
    if doctor.status != "ACTIVE":
        return False
    return now < subscription_end(doctor) + timedelta(days=SUBSCRIPTION_GRACE_DAYS)


def extend_subscription(doctor: MedecinDoctor, plan: str, now: datetime) -> datetime:
    """Un paiement reçu prolonge l'abonnement d'un mois ou d'un an, à partir
    de l'échéance en cours si elle n'est pas passée."""
    if plan not in PLAN_MONTHS:
        raise ValueError("Formule inconnue")
    start = max(subscription_end(doctor), now)
    doctor.paid_until = add_months(start, PLAN_MONTHS[plan])
    doctor.subscription_plan = plan
    return doctor.paid_until


# ── Textes ──────────────────────────────────────────────────────────────

_MONTHS_FR = ("janvier", "février", "mars", "avril", "mai", "juin", "juillet",
              "août", "septembre", "octobre", "novembre", "décembre")
_DAYS_FR = ("lundi", "mardi", "mercredi", "jeudi", "vendredi", "samedi", "dimanche")


def hour_fr(local: datetime) -> str:
    """« 9 h 30 », « 15 h »."""
    return f"{local.hour} h" + (f" {local.minute:02d}" if local.minute else "")


def day_fr(local: datetime) -> str:
    """« mardi 15 décembre »."""
    return f"{_DAYS_FR[local.weekday()]} {local.day} {_MONTHS_FR[local.month - 1]}"


def mask_phone(phone: Optional[str]) -> Optional[str]:
    """« +228 •• •• •• 34 » : le cabinet reconnaît le patient sans voir son
    numéro (MED-03) ; l'appel passe par Pokou."""
    if not phone:
        return None
    digits = phone.strip()
    if len(digits) < 6:
        return "••"
    prefix = digits[:4] if digits.startswith("+") else ""
    return f"{prefix} •• •• •• {digits[-2:]}".strip()


def specialties_valid(values: Iterable[str]) -> bool:
    return all(v in SPECIALTIES for v in values)
