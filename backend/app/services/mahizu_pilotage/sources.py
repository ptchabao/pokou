"""Les cinq sources de données Mahizu alimentées par Pokou.

Chaque source garde un NOM stable : c'est par lui qu'elle est retrouvée
chez Mahizu (si l'identifiant mémorisé dans les réglages système se perd),
et c'est à elle que les surveillances sont attachées.

Identifiants de ligne stables (`inscriptions-2026-12-27`,
`inscriptions-h-2026-12-27T14`…) : Mahizu ignore une ligne dont l'`id`
existe déjà. Un renvoi ne crée donc jamais de doublon — et une ligne ne se
met jamais à jour : un jour ou une heure ne part qu'une fois TERMINÉ.

Plafond de 10 000 lignes par source (plan gratuit). Les sources par jour
prennent 365 lignes par an (27 ans de marge). La source par heure en prend
8 760 : elle tourne chaque année, une nouvelle source datée
(« Pokou · Inscriptions (heure) · 2028 ») est créée à la première heure du
1er janvier. La première, « · 2027 », reçoit aussi le rattrapage de
décembre 2026 (720 heures + 8 760 = 9 480 lignes). Voir
docs/mahizu-pilotage.md : les surveillances de la source par heure sont à
recopier sur la nouvelle source chaque 1er janvier.
"""
from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timedelta
from typing import Optional

HOUR = timedelta(hours=1)
DAY = timedelta(days=1)

#: La première année de la source par heure (lancement fin décembre 2026).
FIRST_HOURLY_YEAR = 2027


@dataclass(frozen=True)
class SourceDef:
    key: str
    name: str
    period: str  # "day" | "hour"
    id_prefix: str
    columns: tuple[str, ...]
    #: Délai après la fin de la période avant l'envoi.
    delay: timedelta
    #: Une source par année (source par heure seulement).
    yearly: bool = False
    description: str = ""

    def slot(self, period_start: datetime) -> Optional[int]:
        if not self.yearly:
            return None
        return max(period_start.year, FIRST_HOURLY_YEAR)

    def name_for(self, slot: Optional[int]) -> str:
        return f"{self.name} · {slot}" if slot is not None else self.name

    def setting_key(self, slot: Optional[int]) -> str:
        return f"mahizu_pilotage_ds_{self.key}" + (f"_{slot}" if slot is not None else "")

    def row_id(self, period_start: datetime) -> str:
        if self.period == "hour":
            return f"{self.id_prefix}-{period_start:%Y-%m-%dT%H}"
        return f"{self.id_prefix}-{period_start:%Y-%m-%d}"

    @property
    def length(self) -> timedelta:
        return HOUR if self.period == "hour" else DAY


_PAYMENT_COLUMNS = tuple(
    f"{p}_{c}" for p in ("paygate", "paydunya", "stripe", "app_store")
    for c in ("crees", "confirmes", "echoues", "montant_fcfa")
)

SOURCES: tuple[SourceDef, ...] = (
    SourceDef(
        key="inscriptions_heure",
        name="Pokou · Inscriptions (heure)",
        period="hour",
        id_prefix="inscriptions-h",
        columns=(
            "datetime_heure", "inscriptions_app", "inscriptions_web", "codes_demandes", "refus",
            "refus_plafond_ip", "refus_web_sans_compte", "inscriptions_moyenne_7j", "alerte_pic_inscriptions",
        ),
        delay=timedelta(minutes=2),
        yearly=True,
        description="Chaque heure terminée : détecte un robot d'inscription dans l'heure.",
    ),
    SourceDef(
        key="inscriptions_jour",
        name="Pokou · Inscriptions et codes (jour)",
        period="day",
        id_prefix="inscriptions",
        columns=(
            "date", "inscriptions_app", "inscriptions_web", "comptes_actives", "comptes_non_actives_24h",
            "cohorte_24h_date", "cohorte_24h_inscriptions", "taux_non_actives_24h",
            "codes_demandes", "codes_verifies", "taux_verification", "refus_web_sans_compte",
            "refus_plafond_ip", "ips_distinctes_refusees", "sms_envoyes", "sms_echoues", "taux_sms_echoues",
            "appels_code", "alerte_non_actives", "alerte_verification", "alerte_sms_echoues",
        ),
        delay=timedelta(minutes=15),
        description="Chaque jour à 00 h 15 UTC, pour la veille.",
    ),
    SourceDef(
        key="paiements_jour",
        name="Pokou · Paiements (jour)",
        period="day",
        id_prefix="paiements",
        columns=("date",) + _PAYMENT_COLUMNS + (
            "total_crees", "total_confirmes", "total_echoues", "montant_confirme_fcfa", "taux_echec",
            "alerte_echec_paiements",
        ),
        delay=timedelta(minutes=15),
        description="Chaque jour à 00 h 15 UTC, pour la veille.",
    ),
    SourceDef(
        key="activite_jour",
        name="Pokou · Activité (jour)",
        period="day",
        id_prefix="activite",
        columns=(
            "date", "utilisateurs_actifs_jour", "messages_envoyes", "appels", "statuts_publies",
            "nouveaux_groupes", "actifs_moyenne_7j", "alerte_baisse_activite",
        ),
        delay=timedelta(minutes=15),
        description="Chaque jour à 00 h 15 UTC, pour la veille.",
    ),
    SourceDef(
        key="twilio_jour",
        name="Pokou · Twilio (jour)",
        period="day",
        id_prefix="twilio",
        columns=(
            "date", "cout_sms_usd", "cout_verify_usd", "cout_total_usd", "cout_moyenne_7j_usd", "solde_usd",
            "alerte_cout", "alerte_solde_bas", "alerte_solde_critique",
        ),
        delay=timedelta(hours=2),
        description="Chaque jour à 2 h UTC, pour la veille (les relevés Twilio se complètent avec retard).",
    ),
)

BY_KEY = {s.key: s for s in SOURCES}
