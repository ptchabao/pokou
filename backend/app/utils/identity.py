"""Identité d'un compte Pokou — ce qui le désigne partout pareil."""

from datetime import datetime
from typing import Optional


def est_certifie(user) -> bool:
    """Le compte porte-t-il le ✓ à côté de son nom ?

    Une SEULE fonction pour toute l'API. Recopier `user.is_verified` dans
    chaque route garantirait qu'au neuvième écran le badge manque — et un
    badge d'identité qui apparaît par intermittence est pire qu'absent : il
    apprend à ne pas s'y fier.

    **À ne pas confondre avec [est_vendeur_verifie].** Ce ✓ répond à « est-ce
    bien cette personne ? ». Il se lit dans une conversation, un groupe, un
    statut, une chaîne — partout où quelqu'un est désigné.
    """
    return bool(getattr(user, "is_verified", False))


def forme_du_badge(user) -> Optional[str]:
    """La forme du badge à côté du nom : "PRO" (hexagone), "CERTIFIED"
    (rosette) ou `None`.

    Mêmes droits, même vérification d'identité : seule la forme dit ce qui
    est derrière le nom, une personne ou une activité (maquette « Deux
    badges, deux formes »). À renvoyer à côté de `is_verified`, partout où
    celui-ci l'est, pour la même raison qu'`est_certifie` existe."""
    if not est_certifie(user):
        return None
    return "PRO" if bool(getattr(user, "is_pro_badge", False)) else "CERTIFIED"


def est_vendeur_verifie(user) -> bool:
    """Le VENDEUR est-il vérifié sur le marché ?

    Question tout à fait différente : « puis-je lui acheter quelque
    chose ? ». Elle n'a de sens que sur une annonce ou une fiche vendeur,
    elle se paie 5 000 FCFA et l'équipe examine une pièce d'identité.

    Les deux ont failli n'en faire qu'une. Le ✓ à côté d'un nom dans une
    conversation aurait alors voulu dire « vendeur payant », ce que personne
    ne devine — un ✓ à côté d'un nom se lit universellement comme « c'est
    bien cette personne ».
    """
    if not bool(getattr(user, "is_certified_seller", False)):
        return False
    expires_at = getattr(user, "certified_seller_until", None)
    return expires_at is None or expires_at > datetime.utcnow()


def nom_certifie(user) -> Optional[str]:
    """Le nom qu'un compte CERTIFIÉ s'est donné, ou `None`.

    `None` aussi pour un compte certifié sans nom : il n'y a alors rien à
    imposer, et l'appelant retombe sur le carnet ou le numéro."""
    if user is None or not est_certifie(user):
        return None
    if getattr(user, "badge_display", "NAME") != "PSEUDO":
        verifie = (getattr(user, "verified_name", None) or "").strip()
        if verifie:
            return verifie
    nom = (getattr(user, "full_name", None) or "").strip()
    return nom or None


#: Ce qu'on montre d'une personne sans nom de profil, chez qui n'a ni son
#: nom dans son carnet ni le droit de voir son numéro. Un libellé neutre
#: plutôt qu'un numéro, même masqué : quatre chiffres sur huit suffisent
#: souvent à retrouver quelqu'un dans un quartier ou une famille.
MEMBRE_NEUTRE = "Membre Pokou"


def nom_affiche(
    user,
    nom_du_carnet: Optional[str] = None,
    repli: str = MEMBRE_NEUTRE,
    *,
    numero_visible: bool = False,
) -> str:
    """LE nom sous lequel quelqu'un apparaît, partout.

    1. Compte certifié qui a un nom : CE nom, toujours — y compris chez qui
       l'a enregistré autrement, et chez qui n'a pas son numéro. Le ✓ dit
       « c'est bien cette personne » ; il serait contredit par un surnom
       local qui la désigne autrement à côté du badge.
    2. Sinon, le nom de MON carnet : c'est sous lui que je connais la
       personne.
    3. Sinon, le nom qu'elle s'est choisi.
    4. Sinon son numéro — SEULEMENT si `numero_visible` (l'appelant a vérifié
       le réglage « Mon numéro de téléphone », ou le numéro vient de mon
       propre carnet). Par défaut : un libellé neutre. Le repli sur le numéro
       en clair partait jadis dans les invitations d'appel de groupe et le
       journal d'appels, chez des membres qui ne devaient jamais le voir.

    Une seule fonction, pour la même raison que `est_certifie` : recopiée
    route par route, la règle finirait par différer d'un écran à l'autre."""
    certifie = nom_certifie(user)
    if certifie:
        return certifie
    if nom_du_carnet and nom_du_carnet.strip():
        return nom_du_carnet
    if user is None:
        return repli
    nom = (user.full_name or "").strip()
    if nom:
        return nom
    if numero_visible and user.phone:
        return user.phone
    return repli


def nom_pour(
    db,
    user,
    spectateur_id: Optional[int],
    nom_du_carnet: Optional[str] = None,
    repli: str = MEMBRE_NEUTRE,
) -> str:
    """`nom_affiche` vu par UN spectateur : le numéro n'y apparaît que si la
    règle de visibilité du numéro le permet (privacy_service.peut_voir_numero).

    La règle n'est interrogée que lorsqu'on en aurait besoin (personne sans
    nom ni nom de carnet) : un journal d'appels de cinquante lignes ne paie
    pas cinquante requêtes pour des gens qui ont un nom."""
    besoin_du_numero = (
        user is not None
        and not nom_certifie(user)
        and not (nom_du_carnet and nom_du_carnet.strip())
        and not (user.full_name or "").strip()
        and bool(user.phone)
    )
    visible = False
    if besoin_du_numero:
        # Import tardif : le service de confidentialité importe les modèles,
        # et ce module est importé par eux de proche en proche.
        from app.services.privacy import privacy_service

        visible = privacy_service.peut_voir_numero(db, user.id, spectateur_id, cible=user)
    return nom_affiche(user, nom_du_carnet, repli, numero_visible=visible)


def numero_masque(phone: Optional[str]) -> Optional[str]:
    """« +228 9• •• •• 41 » — forme masquée d'un numéro. Même forme que
    conversations.py::masked_phone. Ne sert plus dans les groupes (voir
    `nom_sans_numero`)."""
    if not phone:
        return None
    digits = phone.lstrip("+")
    if len(digits) < 7:
        return "•• ••"
    return f"+{digits[:3]} {digits[3]}• •• •• {digits[-2:]}"


def nom_sans_numero(user, repli: str = MEMBRE_NEUTRE) -> str:
    """Le nom d'une personne là où son numéro ne doit JAMAIS sortir — un
    groupe, ses aperçus, ses indicateurs de frappe, une chaîne, une
    communauté, une diffusion à plusieurs. Le même objet part à N personnes :
    impossible d'y appliquer le carnet ou le réglage du numéro de chacune.

    Un compte sans nom de profil y montrait d'abord son numéro complet, puis
    une forme masquée (« +228 9• •• •• 41 ») ; il y apparaît désormais sous
    un libellé neutre. Le carnet de chacun est appliqué chez lui, par
    l'application, qui connaît `sender_id`."""
    if not user:
        return repli
    nom = (user.full_name or "").strip()
    return nom or repli
