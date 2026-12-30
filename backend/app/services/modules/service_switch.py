"""Les interrupteurs des services des lots 2 et 3 (Honam Médecin, Honam
Livraison…).

Chaque service a sa ligne dans `app_modules` (catégorie SERVICE), FERMÉE par
défaut et ouverte depuis la console (Modules). Contrairement aux modules de
la galerie, il n'y a pas d'activation par personne : le service est ouvert
ou il ne l'est pas, pour tous les comptes des pays où il est permis.

Fermé, un service est INVISIBLE : ses routes répondent 404 (comme
`require_module`), et l'application ne montre ni tuile, ni écran, ni
« bientôt » (règle des stores). C'est `/config/services` qui dit à
l'application ce qui est ouvert.

Une ligne absente vaut « fermé » : un service dont la migration n'est pas
passée ne s'ouvre pas par accident.
"""
from typing import Optional

from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.core.countries import country_of_phone
from app.models import AppModule, User
from app.services.honam.rules import CEDEAO, CEMAC

#: La catégorie des lignes `app_modules` qui sont des services : la galerie
#: des modules ne les montre pas (on n'« active » pas Honam Médecin pour soi).
SERVICE_CATEGORY = "SERVICE"

#: Honam Médecin : les AGENDAS des médecins, partout sauf en Europe — y
#: héberger des données de santé exige une certification HDS, que notre
#: hébergeur n'a pas (cahier v4.0, sections 11.13 et 20 ; CGV C10). Les
#: patients, eux, réservent depuis n'importe quel pays (30 déc. 2026,
#: décision du propriétaire : services ouverts dans tous les pays).
from app.core.countries import EU_VAT_RATES, world  # noqa: E402

EUROPE_HDS = frozenset(EU_VAT_RATES) | frozenset({"GB", "CH", "NO", "IS", "LI", "MC", "AD", "SM", "VA"})
MEDECIN_COUNTRIES = frozenset(code for code in world() if code not in EUROPE_HDS) | frozenset(CEDEAO + CEMAC)

#: Les pays où chaque service est permis (`None` : partout).
#:
#: `honam_livraison` est déclaré ici pour l'onglet Honam à trois tuiles
#: (Pharmacie, Médecin, Livraison) : sa tuile n'apparaît que si ce module est
#: ouvert. Le chantier Honam Livraison en est propriétaire (ligne en base,
#: pays, écrans) ; tant que sa ligne n'existe pas, il est fermé.
SERVICE_COUNTRIES: dict[str, Optional[frozenset]] = {
    "honam_medecin": None,
    "honam_livraison": None,
}


def _enabled(db: Session, slug: str) -> bool:
    row = db.query(AppModule.is_enabled).filter(AppModule.slug == slug).first()
    return bool(row and row[0])


def service_open(db: Session, slug: str, country: Optional[str]) -> bool:
    """Le service est ouvert par l'équipe ET permis dans ce pays."""
    if slug not in SERVICE_COUNTRIES or not _enabled(db, slug):
        return False
    allowed = SERVICE_COUNTRIES[slug]
    return allowed is None or (country or "").upper() in allowed


def open_services(db: Session, phone: Optional[str]) -> list[str]:
    country = country_of_phone(phone)
    return [slug for slug in SERVICE_COUNTRIES if service_open(db, slug, country)]


def require_service_module(db: Session, user_id: int, slug: str) -> User:
    """404 quand le service est fermé ou pas permis dans le pays du compte.

    404 et non 403 : un refus distinct révélerait l'existence d'un service
    non publié."""
    user = db.get(User, user_id)
    if user is None or not service_open(db, slug, country_of_phone(user.phone)):
        raise HTTPException(status_code=404, detail="Service indisponible")
    return user
