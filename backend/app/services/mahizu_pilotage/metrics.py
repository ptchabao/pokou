"""Le calcul des indicateurs agrégés envoyés à Mahizu.

AUCUNE donnée personnelle ne sort d'ici : ni numéro, ni nom, ni contenu, ni
adresse IP. Les adresses servent à compter les adresses DISTINCTES, dans
cette fonction, et ne sont jamais renvoyées. Les messages sont chiffrés de
bout en bout : on n'en compte que les lignes.

Toutes les dates sont en UTC (le Togo vit à l'heure UTC). Chaque fonction
reçoit une liste de périodes (début de jour ou d'heure) et charge ses
données UNE fois pour toute la plage, rattrapage de 30 jours compris.

Définitions :
- inscription : un compte (`users`) créé dans la période, hors robots
  Pokou Business, comptes de test et compte de revue des stores, et hors
  comptes d'équipe ; « web » si sa PREMIÈRE session (`tokens.client`) est
  « web », sinon « app » ;
- compte activé : nom affiché ET conditions acceptées (la règle
  `needs_onboarding` de /auth/me, comme la console « Codes de connexion »).
"""
from __future__ import annotations

from collections import defaultdict
from datetime import date, datetime, timedelta
from typing import Callable, Iterable, Optional

from sqlalchemy.orm import Session

from app.services.mahizu_pilotage import rules

HOUR = timedelta(hours=1)
DAY = timedelta(days=1)

#: Les canaux du journal qui passent par un SMS.
SMS_CHANNELS = {"verify-sms", "pokou-sms", "pokou-sms+whatsapp"}
CALL_CHANNELS = {"verify-call"}
#: Les fournisseurs de paiement suivis, colonne par colonne.
PAYMENT_PROVIDERS = ("paygate", "paydunya", "stripe", "app_store")
FCFA_CURRENCIES = {None, "", "XOF", "XAF", "FCFA"}


def day_start(value: datetime) -> datetime:
    return value.replace(hour=0, minute=0, second=0, microsecond=0)


def hour_start(value: datetime) -> datetime:
    return value.replace(minute=0, second=0, microsecond=0)


def _pct(part: float, whole: float, default: float) -> float:
    """Un pourcentage à une décimale ; `default` quand il n'y a rien à
    diviser (jamais vide : une case vide pourrait être lue comme 0 et
    déclencher une alerte)."""
    return round(100.0 * part / whole, 1) if whole else default


def _chunks(values: list, size: int = 500):
    for i in range(0, len(values), size):
        yield values[i:i + size]


# ── Chargement ──────────────────────────────────────────────────────────

class Signup:
    __slots__ = ("created_at", "web", "activated")

    def __init__(self, created_at: datetime, web: bool, activated: bool):
        self.created_at, self.web, self.activated = created_at, web, activated


def load_signups(db: Session, start: datetime, end: datetime) -> list[Signup]:
    from app.models import Token, User, UserRole

    rows = (
        db.query(User.id, User.created_at, User.full_name, User.terms_accepted_at)
        .filter(
            User.created_at >= start, User.created_at < end,
            User.is_bot.is_(False),
            User.is_test_account.is_(False),
            User.is_store_review_account.is_(False),
            User.role == UserRole.USER,
        )
        .all()
    )
    first_client: dict[int, Optional[str]] = {}
    ids = [r.id for r in rows]
    for part in _chunks(ids):
        for user_id, client in (
            db.query(Token.user_id, Token.client).filter(Token.user_id.in_(part)).order_by(Token.id.asc()).all()
        ):
            first_client.setdefault(user_id, client)
    return [
        Signup(
            r.created_at,
            first_client.get(r.id) == "web",
            bool((r.full_name or "").strip()) and r.terms_accepted_at is not None,
        )
        for r in rows
    ]


class OtpRow:
    __slots__ = ("created_at", "outcome", "channel", "refusal", "ip", "send_ok")

    def __init__(self, created_at, outcome, channel, refusal, ip, send_ok):
        self.created_at, self.outcome, self.channel = created_at, outcome, channel
        self.refusal, self.ip, self.send_ok = refusal, ip, send_ok


def load_otp(db: Session, start: datetime, end: datetime) -> list[OtpRow]:
    from app.models import OtpRequestLog as L

    return [
        OtpRow(*row)
        for row in db.query(L.created_at, L.outcome, L.channel_used, L.refusal_reason, L.ip, L.send_ok)
        .filter(L.created_at >= start, L.created_at < end)
        .all()
    ]


def _bucket(items: Iterable, key: Callable[[datetime], datetime]) -> dict[datetime, list]:
    out: dict[datetime, list] = defaultdict(list)
    for item in items:
        out[key(item.created_at)].append(item)
    return out


def _otp_counts(rows: list[OtpRow]) -> dict:
    accepted = [r for r in rows if r.outcome != "refused" and r.channel != "demo"]
    refused = [r for r in rows if r.outcome == "refused"]
    sms = [r for r in accepted if r.channel in SMS_CHANNELS]
    return {
        "codes_demandes": len(accepted),
        "codes_verifies": sum(1 for r in accepted if r.outcome == "verified"),
        "refus": len(refused),
        "refus_web_sans_compte": sum(1 for r in refused if r.refusal == "web_signup"),
        "refus_plafond_ip": sum(1 for r in refused if r.refusal == "ip_limit"),
        # Le NOMBRE d'adresses distinctes : les adresses elles-mêmes restent ici.
        "ips_distinctes_refusees": len({r.ip for r in refused if r.ip and r.ip != "inconnu"}),
        "sms_envoyes": sum(1 for r in sms if r.send_ok is not False),
        "sms_echoues": sum(1 for r in sms if r.send_ok is False),
        "appels_code": sum(1 for r in accepted if r.channel in CALL_CHANNELS),
    }


# ── Inscriptions et codes (jour) ────────────────────────────────────────

def inscriptions_jour(db: Session, days: list[datetime], now: datetime) -> list[dict]:
    if not days:
        return []
    start, end = min(days) - DAY, max(days) + DAY
    signups = _bucket(load_signups(db, start, end), day_start)
    otp = _bucket(load_otp(db, start, end), day_start)
    out = []
    for d in days:
        today = signups.get(d, [])
        cohort = signups.get(d - DAY, [])
        counts = _otp_counts(otp.get(d, []))
        web = sum(1 for s in today if s.web)
        non_active = sum(1 for s in cohort if not s.activated)
        rate_non_active = _pct(non_active, len(cohort), 0.0)
        rate_verify = _pct(counts["codes_verifies"], counts["codes_demandes"], 100.0)
        sms_total = counts["sms_envoyes"] + counts["sms_echoues"]
        rate_sms_fail = _pct(counts["sms_echoues"], sms_total, 0.0)
        out.append({
            "date": d.strftime("%Y-%m-%d"),
            "inscriptions_app": len(today) - web,
            "inscriptions_web": web,
            "comptes_actives": sum(1 for s in today if s.activated),
            "comptes_non_actives_24h": non_active,
            "cohorte_24h_date": (d - DAY).strftime("%Y-%m-%d"),
            "cohorte_24h_inscriptions": len(cohort),
            "taux_non_actives_24h": rate_non_active,
            "codes_demandes": counts["codes_demandes"],
            "codes_verifies": counts["codes_verifies"],
            "taux_verification": rate_verify,
            "refus_web_sans_compte": counts["refus_web_sans_compte"],
            "refus_plafond_ip": counts["refus_plafond_ip"],
            "ips_distinctes_refusees": counts["ips_distinctes_refusees"],
            "sms_envoyes": counts["sms_envoyes"],
            "sms_echoues": counts["sms_echoues"],
            "taux_sms_echoues": rate_sms_fail,
            "appels_code": counts["appels_code"],
            "alerte_non_actives": int(
                non_active > rules.NON_ACTIVATED_MIN and rate_non_active > rules.NON_ACTIVATED_RATE),
            "alerte_verification": int(
                counts["codes_demandes"] >= rules.VERIFY_MIN_REQUESTS and rate_verify < rules.VERIFY_RATE_MIN),
            "alerte_sms_echoues": int(sms_total >= rules.SMS_FAIL_MIN and rate_sms_fail > rules.SMS_FAIL_RATE),
        })
    return out


# ── Inscriptions (heure) ────────────────────────────────────────────────

def inscriptions_heure(db: Session, hours: list[datetime], now: datetime) -> list[dict]:
    if not hours:
        return []
    start, end = min(hours) - 7 * DAY, max(hours) + HOUR
    per_hour: dict[datetime, list[Signup]] = _bucket(load_signups(db, start, end), hour_start)
    otp = _bucket(load_otp(db, min(hours), end), hour_start)
    out = []
    for h in hours:
        signups = per_hour.get(h, [])
        web = sum(1 for s in signups if s.web)
        total = len(signups)
        history = [len(per_hour.get(h - k * DAY, [])) for k in range(1, 8)]
        average = round(sum(history) / 7.0, 2)
        counts = _otp_counts(otp.get(h, []))
        out.append({
            "datetime_heure": h.strftime("%Y-%m-%d %H:00:00"),
            "inscriptions_app": total - web,
            "inscriptions_web": web,
            "codes_demandes": counts["codes_demandes"],
            "refus": counts["refus"],
            "refus_plafond_ip": counts["refus_plafond_ip"],
            "refus_web_sans_compte": counts["refus_web_sans_compte"],
            "inscriptions_moyenne_7j": average,
            "alerte_pic_inscriptions": int(total > rules.PEAK_MIN and total > rules.PEAK_FACTOR * average),
        })
    return out


# ── Paiements (jour) ────────────────────────────────────────────────────

def paiements_jour(db: Session, days: list[datetime], now: datetime) -> list[dict]:
    """Par fournisseur, les paiements CRÉÉS dans la journée et ce qu'ils sont
    devenus (confirmés, échoués ; les autres sont encore en attente ou
    abandonnés). App Store : les abonnements Pokou certifié payés pour la
    première fois ce jour-là (Apple ne dit rien des achats refusés) ; montant
    au prix catalogue HT."""
    from app.models import CertifiedSubscription, MarketplacePayment, User

    if not days:
        return []
    start, end = min(days), max(days) + DAY
    stats: dict[datetime, dict[str, dict[str, int]]] = defaultdict(
        lambda: {p: {"crees": 0, "confirmes": 0, "echoues": 0, "montant": 0} for p in PAYMENT_PROVIDERS})
    for provider, status, amount, currency, created_at in (
        db.query(MarketplacePayment.provider, MarketplacePayment.status, MarketplacePayment.amount,
                 MarketplacePayment.currency, MarketplacePayment.created_at)
        .filter(MarketplacePayment.created_at >= start, MarketplacePayment.created_at < end,
                MarketplacePayment.provider.in_(("paygate", "paydunya", "stripe")))
        .all()
    ):
        bucket = stats[day_start(created_at)][provider]
        bucket["crees"] += 1
        state = (status or "").upper()
        if state == "CONFIRMED":
            bucket["confirmes"] += 1
            if currency in FCFA_CURRENCIES:
                bucket["montant"] += int(amount or 0)
        elif state == "FAILED":
            bucket["echoues"] += 1

    try:
        from app.api.v1.certified.certified import PLANS
    except Exception:  # noqa: BLE001
        PLANS = {}
    for plan, first_paid_at in (
        db.query(CertifiedSubscription.plan, CertifiedSubscription.first_paid_at)
        .join(User, User.id == CertifiedSubscription.user_id)
        .filter(
            CertifiedSubscription.app_store_original_transaction_id.isnot(None),
            CertifiedSubscription.first_paid_at >= start, CertifiedSubscription.first_paid_at < end,
            User.is_test_account.is_(False), User.is_store_review_account.is_(False),
        )
        .all()
    ):
        bucket = stats[day_start(first_paid_at)]["app_store"]
        bucket["crees"] += 1
        bucket["confirmes"] += 1
        bucket["montant"] += int((PLANS.get(plan) or {}).get("price_ht") or 0)

    out = []
    for d in days:
        day = stats[d]
        row: dict = {"date": d.strftime("%Y-%m-%d")}
        for p in PAYMENT_PROVIDERS:
            row[f"{p}_crees"] = day[p]["crees"]
            row[f"{p}_confirmes"] = day[p]["confirmes"]
            row[f"{p}_echoues"] = day[p]["echoues"]
            row[f"{p}_montant_fcfa"] = day[p]["montant"]
        created = sum(day[p]["crees"] for p in PAYMENT_PROVIDERS)
        confirmed = sum(day[p]["confirmes"] for p in PAYMENT_PROVIDERS)
        failed = sum(day[p]["echoues"] for p in PAYMENT_PROVIDERS)
        finished = confirmed + failed
        rate = _pct(failed, finished, 0.0)
        row.update({
            "total_crees": created,
            "total_confirmes": confirmed,
            "total_echoues": failed,
            "montant_confirme_fcfa": sum(day[p]["montant"] for p in PAYMENT_PROVIDERS),
            "taux_echec": rate,
            "alerte_echec_paiements": int(finished >= rules.PAYMENT_FAIL_MIN and rate > rules.PAYMENT_FAIL_RATE),
        })
        out.append(row)
    return out


# ── Activité (jour) ─────────────────────────────────────────────────────

def _is_last_closed_day(d: datetime, now: datetime) -> bool:
    """Le dernier jour terminé : seul jour dont les actifs (last_seen_at, qui
    ne garde que la dernière visite) et les statuts (effacés après 24 h) se
    comptent encore. Pour les jours plus anciens (rattrapage), ces deux
    colonnes partent vides."""
    return d + DAY <= now < d + 2 * DAY


def _count_by_day(db: Session, column, start: datetime, end: datetime, extra=None) -> dict[datetime, int]:
    query = db.query(column).filter(column >= start, column < end)
    if extra is not None:
        query = query.filter(extra)
    out: dict[datetime, int] = defaultdict(int)
    for (value,) in query.all():
        out[day_start(value)] += 1
    return out


def activite_jour(db: Session, days: list[datetime], now: datetime,
                  history: Optional[dict[str, Optional[int]]] = None) -> list[dict]:
    """`history` : les actifs déjà relevés, par date (« 2026-12-27 » → nombre),
    lus dans le registre des lignes envoyées — last_seen_at ne permet pas de
    les recompter après coup."""
    from app.models import CallLog, DirectMessage, Group, GroupMessage, Status, User

    if not days:
        return []
    start, end = min(days), max(days) + DAY
    direct = _count_by_day(db, DirectMessage.created_at, start, end)
    group = _count_by_day(db, GroupMessage.created_at, start, end)
    calls = _count_by_day(db, CallLog.created_at, start, end)
    groups = _count_by_day(db, Group.created_at, start, end)
    known = dict(history or {})
    out = []
    for d in sorted(days):
        actifs: Optional[int] = None
        statuts: Optional[int] = None
        if _is_last_closed_day(d, now):
            # last_seen_at garde la DERNIÈRE visite : un compte vu le jour
            # J et encore ce matin a sa date à J+1. « Vu depuis le début de
            # J » compte donc les actifs de J (et la poignée de premiers
            # visiteurs de J+1 avant l'envoi de 00 h 15).
            actifs = (
                db.query(User.id)
                .filter(User.last_seen_at >= d, User.is_bot.is_(False), User.is_active.is_(True))
                .count()
            )
            statuts = db.query(Status.id).filter(Status.created_at >= d, Status.created_at < d + DAY).count()
        previous = [known.get((d - k * DAY).strftime("%Y-%m-%d")) for k in range(1, 8)]
        previous = [v for v in previous if v is not None]
        average = round(sum(previous) / len(previous), 1) if len(previous) >= rules.ACTIVITY_MIN_DAYS else None
        drop = int(
            actifs is not None and average is not None and average >= rules.ACTIVITY_MIN_AVERAGE
            and actifs < average * rules.ACTIVITY_DROP_RATE / 100.0
        )
        key = d.strftime("%Y-%m-%d")
        if actifs is not None:
            known[key] = actifs
        out.append({
            "date": key,
            "utilisateurs_actifs_jour": actifs,
            "messages_envoyes": direct.get(d, 0) + group.get(d, 0),
            "appels": calls.get(d, 0),
            "statuts_publies": statuts,
            "nouveaux_groupes": groups.get(d, 0),
            "actifs_moyenne_7j": average,
            "alerte_baisse_activite": drop,
        })
    return out


# ── Twilio (jour) ───────────────────────────────────────────────────────

def twilio_jour(costs: dict[date, dict[str, float]], days: list[datetime], now: datetime,
                balance: Optional[float]) -> list[dict]:
    """`costs` : twilio_usage.daily_costs sur les jours voulus ET les 7
    précédents ; `balance` : le solde relu à l'envoi, porté seulement par la
    ligne du dernier jour terminé (vide pour les jours rattrapés)."""
    out = []
    for d in sorted(days):
        day = costs.get(d.date(), {})
        total = round(day.get("total", 0.0) or (day.get("sms", 0.0) + day.get("verify", 0.0)), 4)
        previous = []
        for k in range(1, 8):
            past = costs.get((d - k * DAY).date(), {})
            previous.append(past.get("total", 0.0) or (past.get("sms", 0.0) + past.get("verify", 0.0)))
        average = round(sum(previous) / 7.0, 4)
        solde = balance if _is_last_closed_day(d, now) else None
        out.append({
            "date": d.strftime("%Y-%m-%d"),
            "cout_sms_usd": round(day.get("sms", 0.0), 4),
            "cout_verify_usd": round(day.get("verify", 0.0), 4),
            "cout_total_usd": total,
            "cout_moyenne_7j_usd": average,
            "solde_usd": solde,
            "alerte_cout": int(
                total > rules.COST_MAX_USD
                or (total > rules.COST_FACTOR_MIN_USD and total > rules.COST_FACTOR * average)
            ),
            "alerte_solde_bas": int(solde is not None and solde < rules.BALANCE_LOW_USD),
            "alerte_solde_critique": int(solde is not None and solde < rules.BALANCE_CRITICAL_USD),
        })
    return out
