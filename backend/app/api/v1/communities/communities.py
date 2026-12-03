"""Pokou — communautés : un contenant qui regroupe plusieurs groupes autour
d'un même ensemble de personnes (une école, un quartier, une association).

Ce n'est pas un groupe géant. Une communauté n'a pas de conversation propre :
elle a un GROUPE D'ANNONCES, créé avec elle, où seuls ses administrateurs
écrivent et où tous ses membres lisent. C'est ce qui la distingue d'un simple
dossier de groupes, et c'est pour ça que rejoindre une communauté inscrit
d'office dans ce groupe.

Réutilise délibérément les groupes existants (messaging/groups.py) plutôt que
d'introduire un second type de conversation : un groupe de communauté est un
groupe normal, avec un `community_id`.

Règles de la maquette « Pokou – Communautés » (COM-1 à COM-25), en attendant
le cahier des charges :

- au plus 50 groupes et 2 000 membres par communauté ; nom de 50 caractères ;
- les administrateurs écrivent dans Annonces, ajoutent ou retirent des
  groupes, valident les entrées et les groupes proposés, gèrent le lien et
  nomment d'autres administrateurs ; personne ne retire le créateur ;
- seul le créateur désactive la communauté : les groupes restent, devenus
  indépendants, Annonces passe en lecture seule, le lien cesse de marcher ;
- le numéro d'un membre n'est montré qu'aux administrateurs (et aux membres
  de ses groupes, ce qui relève des groupes eux-mêmes) : partout ailleurs,
  son nom de profil — `nom_sans_numero`.

Chaque droit est vérifié ICI : le client masque les boutons, mais un bouton
masqué n'a jamais empêché personne d'appeler une route.
"""
import secrets
from datetime import datetime
from typing import Any, Dict, List, Optional

from fastapi import APIRouter, Depends, HTTPException
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.utils.identity import nom_sans_numero
from app.core.database import get_db
from app.models import (
    Community,
    CommunityGroupProposal,
    CommunityJoinRequest,
    CommunityMember,
    Contact,
    Group,
    GroupJoinRequest,
    GroupMember,
    MediaAsset,
    User,
)
from app.api.v1.messaging.ws import manager
from app.core.security import get_current_user
from app.utils.identity import nom_sans_numero, numero_masque

router = APIRouter(prefix="/communities", tags=["Pokou communities"])

MANAGER_ROLES = ("OWNER", "ADMIN")

ANNOUNCEMENTS_NAME = "Annonces"

#: Maquette, « À valider par l'équipe » : 50 groupes (hors Annonces) et
#: 2 000 membres. Au-delà, une communauté n'est plus un lieu où l'on se
#: connaît de vue, et le groupe d'annonces devient une liste de diffusion.
MAX_GROUPS = 50
MAX_MEMBERS = 2000
NAME_MAX_LENGTH = 50


class CommunityCreate(BaseModel):
    name: str = Field(..., min_length=1, max_length=NAME_MAX_LENGTH)
    description: Optional[str] = Field(None, max_length=2000)
    avatar_media_id: Optional[int] = None
    # Groupes existants à rattacher dès la création — on ne peut rattacher
    # que des groupes qu'on administre soi-même (voir _attach_group).
    group_ids: List[int] = Field(default_factory=list)
    join_approval: bool = True


class CommunityUpdate(BaseModel):
    name: Optional[str] = Field(None, min_length=1, max_length=NAME_MAX_LENGTH)
    description: Optional[str] = Field(None, max_length=2000)
    avatar_media_id: Optional[int] = None
    clear_avatar: bool = False
    join_approval: Optional[bool] = None
    members_propose_groups: Optional[bool] = None
    private_replies: Optional[bool] = None


class CommunityMemberRole(BaseModel):
    role: str = Field(..., pattern="^(ADMIN|MEMBER)$")


class CommunityGroupAdd(BaseModel):
    """Rattache un groupe existant, ou en crée un neuf si `name` est fourni."""
    group_id: Optional[int] = None
    name: Optional[str] = Field(None, min_length=1, max_length=255)


class GroupProposal(BaseModel):
    group_id: int


class Decision(BaseModel):
    approve: bool


# ─── Sérialisation ────────────────────────────────────────────────────────────

def _serialize_media(asset: MediaAsset) -> dict:
    return {
        "id": asset.id,
        "mime_type": asset.mime_type,
        "size_bytes": asset.size_bytes,
        "original_filename": asset.original_filename,
    }


def _serialize_group_summary(group: Group, viewer_id: Optional[int] = None, db: Optional[Session] = None) -> dict:
    payload = {
        "id": group.id,
        "name": group.name,
        "member_count": len(group.members),
        "is_announcement": group.is_announcement,
        "community_name": group.community.name if group.community else None,
        "avatar": _serialize_media(group.avatar_media) if group.avatar_media else None,
        # « sur demande » (COM-9, COM-19) : un administrateur du GROUPE
        # valide l'entrée, pas celui de la communauté.
        "join_approval": bool(group.join_approval),
    }
    if viewer_id is not None:
        mine = next((m for m in group.members if m.user_id == viewer_id), None)
        payload["is_member"] = mine is not None
        payload["my_role"] = mine.role if mine else None
        if group.is_announcement:
            payload["is_muted"] = bool(
                mine is not None and mine.muted_until is not None and mine.muted_until > datetime.utcnow()
            )
        payload["request_pending"] = bool(
            mine is None
            and db is not None
            and db.query(GroupJoinRequest)
            .filter(
                GroupJoinRequest.group_id == group.id,
                GroupJoinRequest.user_id == viewer_id,
                GroupJoinRequest.status == "PENDING",
            )
            .first()
            is not None
        )
    return payload


def _pending_count(db: Session, community_id: int) -> int:
    members = db.query(CommunityJoinRequest).filter(
        CommunityJoinRequest.community_id == community_id, CommunityJoinRequest.status == "PENDING"
    ).count()
    groups = db.query(CommunityGroupProposal).filter(
        CommunityGroupProposal.community_id == community_id, CommunityGroupProposal.status == "PENDING"
    ).count()
    return members + groups


def _serialize_community(
    community: Community, viewer_id: int, *, with_groups: bool = False, db: Optional[Session] = None
) -> dict:
    role = next((m.role for m in community.members if m.user_id == viewer_id), None)
    can_manage = role in MANAGER_ROLES and community.deactivated_at is None
    announcements = next((g for g in community.groups if g.is_announcement), None)
    payload: Dict[str, Any] = {
        "id": community.id,
        "name": community.name,
        "description": community.description,
        "avatar_media_id": community.avatar_media_id,
        "avatar": _serialize_media(community.avatar_media) if community.avatar_media else None,
        "created_by": community.created_by,
        # « créée par Komi T. » (COM-18, COM-23) : un nom, jamais un numéro.
        "creator_name": nom_sans_numero(community.creator),
        "created_at": community.created_at.isoformat(),
        "member_count": len(community.members),
        "admin_count": sum(1 for m in community.members if m.role in MANAGER_ROLES),
        "group_count": len(community.groups),
        "announcement_group_id": announcements.id if announcements else None,
        "my_role": role,
        "can_manage": can_manage,
        "is_owner": role == "OWNER",
        "is_active": community.deactivated_at is None,
        "join_approval": bool(community.join_approval),
        "members_propose_groups": bool(community.members_propose_groups),
        "private_replies": bool(community.private_replies),
        # Comme pour les groupes : le lien n'est visible que des
        # administrateurs, un membre simple ne doit pas faire entrer qui il
        # veut.
        "invite_code": community.invite_code if can_manage else None,
        "pending_count": _pending_count(db, community.id) if (can_manage and db is not None) else 0,
    }
    if with_groups:
        # Le groupe d'annonces d'abord : c'est le cœur de la communauté.
        groups = sorted(community.groups, key=lambda g: (not g.is_announcement, g.id))
        payload["groups"] = [_serialize_group_summary(group, viewer_id, db) for group in groups]
    return payload


# ─── Autorisation ─────────────────────────────────────────────────────────────

def _require_membership(db: Session, community_id: int, user_id: int) -> CommunityMember:
    membership = db.query(CommunityMember).filter(
        CommunityMember.community_id == community_id, CommunityMember.user_id == user_id
    ).first()
    if not membership:
        raise HTTPException(status_code=403, detail="Vous n'êtes pas membre de cette communauté")
    return membership


def _require_active(db: Session, community_id: int) -> Community:
    community = _get_community(db, community_id)
    if community.deactivated_at is not None:
        raise HTTPException(status_code=409, detail="Cette communauté a été désactivée")
    return community


def _require_manager(db: Session, community_id: int, user_id: int) -> CommunityMember:
    membership = _require_membership(db, community_id, user_id)
    if membership.role not in MANAGER_ROLES:
        raise HTTPException(
            status_code=403, detail="Seuls les administrateurs de la communauté peuvent faire cela"
        )
    return membership


def _get_community(db: Session, community_id: int) -> Community:
    community = db.query(Community).filter(Community.id == community_id).first()
    if not community:
        raise HTTPException(status_code=404, detail="Communauté introuvable")
    return community


def _announcement_group(db: Session, community_id: int, *, lock: bool = False) -> Optional[Group]:
    query = db.query(Group).filter(Group.community_id == community_id, Group.is_announcement.is_(True))
    if lock:
        query = query.with_for_update()
    return query.first()


def _add_to_announcements(db: Session, community_id: int, user_id: int, role: str = "MEMBER") -> None:
    """Tous les membres de la communauté lisent les annonces — c'est la
    raison d'être du groupe. Inscrire à part serait un oubli garanti."""
    group = _announcement_group(db, community_id, lock=True)
    if group is None:
        return
    existing = db.query(GroupMember).filter(
        GroupMember.group_id == group.id, GroupMember.user_id == user_id
    ).first()
    if existing is None:
        db.add(GroupMember(group_id=group.id, user_id=user_id, role=role))
        group.crypto_epoch += 1


def _add_member(db: Session, community: Community, user_id: int) -> bool:
    """Inscrit dans la communauté ET dans Annonces. Vrai si la personne n'y
    était pas encore."""
    existing = db.query(CommunityMember).filter(
        CommunityMember.community_id == community.id, CommunityMember.user_id == user_id
    ).first()
    if existing is not None:
        _add_to_announcements(db, community.id, user_id)
        return False
    count = db.query(CommunityMember).filter(CommunityMember.community_id == community.id).count()
    if count >= MAX_MEMBERS:
        raise HTTPException(
            status_code=409, detail=f"Une communauté compte au plus {MAX_MEMBERS} membres"
        )
    db.add(CommunityMember(community_id=community.id, user_id=user_id, role="MEMBER"))
    db.flush()
    _add_to_announcements(db, community.id, user_id)
    return True


def _new_invite_code() -> str:
    return secrets.token_urlsafe(12)[:16]


def _manager_ids(db: Session, community_id: int) -> List[int]:
    return [
        uid
        for (uid,) in db.query(CommunityMember.user_id).filter(
            CommunityMember.community_id == community_id, CommunityMember.role.in_(MANAGER_ROLES)
        )
    ]


async def _notify(user_ids, event: dict) -> None:
    for uid in set(user_ids):
        try:
            await manager.send_to_user(uid, event)
        except Exception:  # pragma: no cover - transport best-effort
            pass


# ─── Communautés ──────────────────────────────────────────────────────────────

@router.post("")
async def create_community(
    payload: CommunityCreate,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Crée la communauté ET son groupe d'annonces. Les deux vont ensemble :
    une communauté sans annonces n'aurait aucun moyen de s'adresser à tous
    ses membres, ce qui est son seul intérêt propre.

    Le lien d'invitation naît avec elle : l'écran « Ta communauté est
    prête » (COM-8) le montre aussitôt, prêt à partager."""
    user_id = current_user["user_id"]
    name = payload.name.strip()
    if not name:
        raise HTTPException(status_code=400, detail="Le nom de la communauté ne peut pas être vide")
    if len(payload.group_ids) > MAX_GROUPS:
        raise HTTPException(status_code=409, detail=f"Une communauté compte au plus {MAX_GROUPS} groupes")

    community = Community(
        name=name,
        description=(payload.description or "").strip() or None,
        created_by=user_id,
        join_approval=payload.join_approval,
        invite_code=_new_invite_code(),
    )
    if payload.avatar_media_id is not None:
        community.avatar_media_id = _owned_media(db, payload.avatar_media_id, user_id).id
    db.add(community)
    db.flush()
    db.add(CommunityMember(community_id=community.id, user_id=user_id, role="OWNER"))

    announcements = Group(
        name=ANNOUNCEMENTS_NAME,
        created_by=user_id,
        community_id=community.id,
        is_announcement=True,
    )
    db.add(announcements)
    db.flush()
    db.add(GroupMember(group_id=announcements.id, user_id=user_id, role="OWNER"))
    db.flush()

    joined: List[int] = []
    for group_id in dict.fromkeys(payload.group_ids):
        group = _attach_group(db, community, group_id, user_id)
        joined.extend(_enroll_group_members(db, community, group))

    db.commit()
    db.refresh(community)
    # « Les 112 membres sont prévenus » (COM-7) : chacun voit la communauté
    # apparaître sans relancer l'application.
    await _notify(
        joined,
        {"type": "community:member:added", "community_id": community.id, "member": None},
    )
    return _serialize_community(community, user_id, with_groups=True, db=db)


@router.get("")
async def list_my_communities(
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Mes communautés ACTIVES : une communauté désactivée n'existe plus que
    par l'historique de ses annonces, qui reste dans les discussions."""
    user_id = current_user["user_id"]
    community_ids = [
        row[0]
        for row in db.query(CommunityMember.community_id)
        .filter(CommunityMember.user_id == user_id)
        .all()
    ]
    communities = (
        db.query(Community)
        .filter(Community.id.in_(community_ids), Community.deactivated_at.is_(None))
        .order_by(Community.name)
        .all()
        if community_ids
        else []
    )
    return {"items": [_serialize_community(c, user_id, with_groups=True, db=db) for c in communities]}


@router.get("/{community_id}")
async def get_community(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    user_id = current_user["user_id"]
    _require_membership(db, community_id, user_id)
    return _serialize_community(_get_community(db, community_id), user_id, with_groups=True, db=db)


def _owned_media(db: Session, media_id: int, user_id: int) -> MediaAsset:
    asset = db.query(MediaAsset).filter(MediaAsset.id == media_id).first()
    if not asset:
        raise HTTPException(status_code=404, detail="Image introuvable")
    # L'image devient visible par toute la communauté : on ne rattache
    # pas la pièce jointe d'un tiers en devinant son identifiant.
    if asset.uploader_id != user_id:
        raise HTTPException(status_code=403, detail="Cette image ne vous appartient pas")
    return asset


@router.patch("/{community_id}")
async def update_community(
    community_id: int,
    payload: CommunityUpdate,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Nom, photo, description et réglages : « Réservé aux administrateurs »
    (COM-11)."""
    user_id = current_user["user_id"]
    _require_manager(db, community_id, user_id)
    community = _require_active(db, community_id)

    if payload.name is not None:
        name = payload.name.strip()
        if not name:
            raise HTTPException(status_code=400, detail="Le nom de la communauté ne peut pas être vide")
        community.name = name
    if payload.description is not None:
        community.description = payload.description.strip() or None

    if payload.clear_avatar:
        community.avatar_media_id = None
    elif payload.avatar_media_id is not None:
        community.avatar_media_id = _owned_media(db, payload.avatar_media_id, user_id).id

    if payload.join_approval is not None:
        community.join_approval = payload.join_approval
    if payload.members_propose_groups is not None:
        community.members_propose_groups = payload.members_propose_groups
    if payload.private_replies is not None:
        community.private_replies = payload.private_replies

    db.commit()
    db.refresh(community)
    return _serialize_community(community, user_id, with_groups=True, db=db)


@router.post("/{community_id}/deactivate")
async def deactivate_community(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Désactiver (COM-17) — le créateur seul, et c'est définitif.

    Les groupes ne disparaissent pas : seule la communauté qui les relie
    s'arrête. Ils redeviennent des groupes indépendants, avec leurs membres
    et leurs messages. Annonces garde son historique mais passe en lecture
    seule (voir groups._require_can_post), et le lien cesse de marcher."""
    user_id = current_user["user_id"]
    membership = _require_membership(db, community_id, user_id)
    if membership.role != "OWNER":
        raise HTTPException(
            status_code=403, detail="Seul le créateur peut désactiver la communauté"
        )
    community = _require_active(db, community_id)

    for group in list(community.groups):
        if not group.is_announcement:
            group.community_id = None
    community.invite_code = None
    community.deactivated_at = datetime.utcnow()
    for model in (CommunityJoinRequest, CommunityGroupProposal):
        db.query(model).filter(
            model.community_id == community_id, model.status == "PENDING"
        ).update({"status": "REJECTED", "decided_by": user_id, "decided_at": datetime.utcnow()})
    member_ids = [m.user_id for m in community.members]
    db.commit()

    # « Les 186 membres sont prévenus. »
    await _notify(member_ids, {"type": "community:deactivated", "community_id": community_id})
    return {"deactivated": True, "community_id": community_id}


# ─── Groupes de la communauté ─────────────────────────────────────────────────

def _attach_group(db: Session, community: Community, group_id: int, requester_id: int) -> Group:
    """Rattache un groupe EXISTANT. On exige d'en être administrateur : sans
    ça, n'importe qui pourrait absorber le groupe d'autrui dans sa
    communauté, et en exposer le nom à tous ses membres."""
    group = _check_attachable(db, community, group_id, requester_id)
    current = db.query(Group).filter(
        Group.community_id == community.id, Group.is_announcement.is_(False)
    ).count()
    if group.community_id != community.id and current >= MAX_GROUPS:
        raise HTTPException(status_code=409, detail=f"Une communauté compte au plus {MAX_GROUPS} groupes")
    group.community_id = community.id
    return group


def _check_attachable(db: Session, community: Community, group_id: int, requester_id: int) -> Group:
    group = db.query(Group).filter(Group.id == group_id).first()
    if not group:
        raise HTTPException(status_code=404, detail="Groupe introuvable")

    membership = db.query(GroupMember).filter(
        GroupMember.group_id == group_id, GroupMember.user_id == requester_id
    ).first()
    if not membership or membership.role not in MANAGER_ROLES:
        raise HTTPException(
            status_code=403,
            detail="Vous devez être administrateur de ce groupe pour le rattacher",
        )
    if group.community_id is not None and group.community_id != community.id:
        raise HTTPException(status_code=409, detail="Ce groupe appartient déjà à une autre communauté")
    if group.is_announcement:
        raise HTTPException(status_code=400, detail="Un groupe d'annonces ne se rattache pas")
    return group


def _enroll_group_members(db: Session, community: Community, group: Group) -> List[int]:
    """« Tous les membres des groupes ajoutés reçoivent les annonces »
    (COM-6) : rattacher un groupe fait de ses membres des membres de la
    communauté. Renvoie ceux qui viennent d'y entrer."""
    added = []
    for member in list(group.members):
        if _add_member(db, community, member.user_id):
            added.append(member.user_id)
    return added


@router.post("/{community_id}/groups")
async def add_group_to_community(
    community_id: int,
    payload: CommunityGroupAdd,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Rattache un groupe existant (`group_id`) ou en crée un dans la
    communauté (`name`) — « Il naît directement dans la communauté »."""
    user_id = current_user["user_id"]
    _require_manager(db, community_id, user_id)
    community = _require_active(db, community_id)

    joined: List[int] = []
    if payload.group_id is not None:
        group = _attach_group(db, community, payload.group_id, user_id)
        joined = _enroll_group_members(db, community, group)
    elif payload.name and payload.name.strip():
        current = db.query(Group).filter(
            Group.community_id == community.id, Group.is_announcement.is_(False)
        ).count()
        if current >= MAX_GROUPS:
            raise HTTPException(
                status_code=409, detail=f"Une communauté compte au plus {MAX_GROUPS} groupes"
            )
        group = Group(name=payload.name.strip(), created_by=user_id, community_id=community.id)
        db.add(group)
        db.flush()
        db.add(GroupMember(group_id=group.id, user_id=user_id, role="OWNER"))
    else:
        raise HTTPException(status_code=400, detail="group_id ou name requis")

    db.query(CommunityGroupProposal).filter(
        CommunityGroupProposal.community_id == community_id,
        CommunityGroupProposal.group_id == group.id,
        CommunityGroupProposal.status == "PENDING",
    ).update({"status": "APPROVED", "decided_by": user_id, "decided_at": datetime.utcnow()})
    db.commit()
    db.refresh(group)
    await _notify(joined, {"type": "community:member:added", "community_id": community_id, "member": None})
    return _serialize_group_summary(group, user_id, db)


@router.delete("/{community_id}/groups/{group_id}")
async def remove_group_from_community(
    community_id: int,
    group_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Détache le groupe SANS le supprimer : « il redevient un groupe
    indépendant » (COM-12)."""
    user_id = current_user["user_id"]
    _require_manager(db, community_id, user_id)
    _require_active(db, community_id)

    group = db.query(Group).filter(Group.id == group_id, Group.community_id == community_id).first()
    if not group:
        raise HTTPException(status_code=404, detail="Ce groupe n'appartient pas à cette communauté")
    if group.is_announcement:
        raise HTTPException(
            status_code=400,
            detail="Le groupe d'annonces ne peut pas être détaché de sa communauté",
        )

    group.community_id = None
    db.commit()
    return {"detached": True, "group_id": group_id}


@router.get("/{community_id}/groups/{group_id}")
async def preview_community_group(
    community_id: int,
    group_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """L'aperçu d'un groupe avant de le rejoindre (COM-21) : sa taille, qui
    l'a créé, et lesquels de MES contacts y sont déjà. Ni la liste de ses
    membres ni leurs numéros : ils ne se montrent qu'une fois dedans."""
    user_id = current_user["user_id"]
    _require_membership(db, community_id, user_id)
    group = db.query(Group).filter(Group.id == group_id, Group.community_id == community_id).first()
    if not group:
        raise HTTPException(status_code=404, detail="Ce groupe n'appartient pas à cette communauté")

    member_ids = {m.user_id for m in group.members}
    contacts = (
        db.query(Contact)
        .filter(
            Contact.owner_user_id == user_id,
            Contact.contact_user_id.in_(member_ids or {-1}),
            Contact.is_blocked.is_(False),
        )
        .order_by(Contact.display_name)
        .all()
    )
    payload = _serialize_group_summary(group, user_id, db)
    payload["creator_name"] = nom_sans_numero(group.creator)
    # Les noms tels que JE les ai enregistrés : c'est mon carnet, rien de
    # ce que le groupe m'apprendrait.
    payload["contacts_in_group"] = [
        {"user_id": c.contact_user_id, "display_name": c.display_name} for c in contacts
    ]
    return payload


@router.post("/{community_id}/groups/{group_id}/join")
async def join_community_group(
    community_id: int,
    group_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Il rejoint librement les groupes ouverts et demande l'accès aux
    autres. » Un groupe « sur demande » reçoit une demande que SES
    administrateurs valident, comme une entrée par lien (groups.py)."""
    from app.api.v1.messaging.groups import _broadcast, _serialize_group

    user_id = current_user["user_id"]
    _require_membership(db, community_id, user_id)
    _require_active(db, community_id)
    group = (
        db.query(Group)
        .filter(Group.id == group_id, Group.community_id == community_id)
        .with_for_update()
        .first()
    )
    if not group:
        raise HTTPException(status_code=404, detail="Ce groupe n'appartient pas à cette communauté")
    if group.is_announcement:
        raise HTTPException(status_code=400, detail="Tu reçois déjà les annonces")

    existing = db.query(GroupMember).filter(
        GroupMember.group_id == group_id, GroupMember.user_id == user_id
    ).first()
    if existing:
        return _serialize_group_summary(group, user_id, db)

    if group.join_approval:
        request = db.query(GroupJoinRequest).filter(
            GroupJoinRequest.group_id == group_id, GroupJoinRequest.user_id == user_id
        ).first()
        if request is None:
            request = GroupJoinRequest(group_id=group_id, user_id=user_id)
            db.add(request)
        request.status = "PENDING"
        request.decided_by = None
        request.decided_at = None
        db.commit()
        admins = [m.user_id for m in group.members if m.role in MANAGER_ROLES]
        await _notify(admins, {"type": "group:join_request", "group_id": group_id})
        return JSONResponse(
            status_code=202,
            content={"pending_approval": True, "group_id": group_id, "name": group.name},
        )

    group.crypto_epoch += 1
    db.add(GroupMember(group_id=group_id, user_id=user_id, role="MEMBER"))
    db.commit()
    db.refresh(group)
    joiner = db.query(User).filter(User.id == user_id).first()
    await _broadcast(
        db,
        group_id,
        {
            "type": "group:member:added",
            "group_id": group_id,
            "group": _serialize_group(group),
            "member": {"user_id": user_id, "display_name": nom_sans_numero(joiner), "role": "MEMBER"},
        },
    )
    return _serialize_group_summary(group, user_id, db)


@router.post("/{community_id}/proposals")
async def propose_group(
    community_id: int,
    payload: GroupProposal,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Proposer un de ses groupes (« Les membres proposent, un admin
    valide »). Un administrateur de la communauté, lui, n'a rien à
    proposer : son groupe est rattaché tout de suite."""
    user_id = current_user["user_id"]
    membership = _require_membership(db, community_id, user_id)
    community = _require_active(db, community_id)
    group = _check_attachable(db, community, payload.group_id, user_id)
    if group.community_id == community_id:
        raise HTTPException(status_code=409, detail="Ce groupe fait déjà partie de la communauté")

    if membership.role in MANAGER_ROLES:
        _attach_group(db, community, group.id, user_id)
        joined = _enroll_group_members(db, community, group)
        db.commit()
        await _notify(joined, {"type": "community:member:added", "community_id": community_id, "member": None})
        return {"status": "APPROVED", "group_id": group.id}

    if not community.members_propose_groups:
        raise HTTPException(
            status_code=403, detail="Seuls les administrateurs ajoutent des groupes à cette communauté"
        )
    proposal = db.query(CommunityGroupProposal).filter(
        CommunityGroupProposal.community_id == community_id,
        CommunityGroupProposal.group_id == group.id,
    ).first()
    if proposal is None:
        proposal = CommunityGroupProposal(community_id=community_id, group_id=group.id, proposed_by=user_id)
        db.add(proposal)
    proposal.status = "PENDING"
    proposal.proposed_by = user_id
    proposal.decided_by = None
    proposal.decided_at = None
    db.commit()
    await _notify(
        _manager_ids(db, community_id), {"type": "community:request", "community_id": community_id}
    )
    return JSONResponse(status_code=202, content={"status": "PENDING", "group_id": group.id})


# ─── Demandes en attente ──────────────────────────────────────────────────────

@router.get("/{community_id}/requests")
async def list_requests(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Nouveaux membres et groupes proposés (COM-13), aux administrateurs
    seuls. Des noms de profil, pas de numéros : la personne n'est pas
    encore entrée."""
    _require_manager(db, community_id, current_user["user_id"])
    members = (
        db.query(CommunityJoinRequest)
        .filter(CommunityJoinRequest.community_id == community_id, CommunityJoinRequest.status == "PENDING")
        .order_by(CommunityJoinRequest.created_at)
        .all()
    )
    proposals = (
        db.query(CommunityGroupProposal)
        .filter(
            CommunityGroupProposal.community_id == community_id,
            CommunityGroupProposal.status == "PENDING",
        )
        .order_by(CommunityGroupProposal.created_at)
        .all()
    )
    return {
        "members": [
            {
                "id": r.id,
                "user_id": r.user_id,
                "display_name": nom_sans_numero(r.user),
                "created_at": r.created_at.isoformat(),
            }
            for r in members
        ],
        "groups": [
            {
                "id": p.id,
                "group_id": p.group_id,
                "name": p.group.name if p.group else "",
                "member_count": len(p.group.members) if p.group else 0,
                "avatar": _serialize_media(p.group.avatar_media) if p.group and p.group.avatar_media else None,
                "proposed_by_name": nom_sans_numero(p.proposer),
                "created_at": p.created_at.isoformat(),
            }
            for p in proposals
        ],
    }


@router.post("/{community_id}/requests/{request_id}")
async def decide_member_request(
    community_id: int,
    request_id: str,
    payload: Decision,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    admin_id = current_user["user_id"]
    _require_manager(db, community_id, admin_id)
    community = _require_active(db, community_id)
    request = db.query(CommunityJoinRequest).filter(
        CommunityJoinRequest.id == request_id, CommunityJoinRequest.community_id == community_id
    ).first()
    if request is None or request.status != "PENDING":
        raise HTTPException(status_code=404, detail="Demande introuvable")
    request.status = "APPROVED" if payload.approve else "REJECTED"
    request.decided_by = admin_id
    request.decided_at = datetime.utcnow()
    if payload.approve:
        _add_member(db, community, request.user_id)
    db.commit()

    if payload.approve:
        await _announce_arrival(db, community, request.user_id)
    else:
        # « Demande non acceptée » — ni qui, ni pourquoi.
        await _notify(
            [request.user_id],
            {"type": "community:request:rejected", "community_id": community_id},
        )
    return {"status": request.status}


@router.post("/{community_id}/proposals/{proposal_id}")
async def decide_group_proposal(
    community_id: int,
    proposal_id: str,
    payload: Decision,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    admin_id = current_user["user_id"]
    _require_manager(db, community_id, admin_id)
    community = _require_active(db, community_id)
    proposal = db.query(CommunityGroupProposal).filter(
        CommunityGroupProposal.id == proposal_id, CommunityGroupProposal.community_id == community_id
    ).first()
    if proposal is None or proposal.status != "PENDING":
        raise HTTPException(status_code=404, detail="Proposition introuvable")

    joined: List[int] = []
    if payload.approve:
        group = proposal.group
        if group is None or (group.community_id is not None and group.community_id != community_id):
            raise HTTPException(status_code=409, detail="Ce groupe appartient déjà à une autre communauté")
        current = db.query(Group).filter(
            Group.community_id == community_id, Group.is_announcement.is_(False)
        ).count()
        if current >= MAX_GROUPS:
            raise HTTPException(
                status_code=409, detail=f"Une communauté compte au plus {MAX_GROUPS} groupes"
            )
        # Le droit de rattacher a été vérifié À LA PROPOSITION, sur celui qui
        # administre le groupe ; l'admin de la communauté ne l'administre
        # pas forcément.
        group.community_id = community_id
        joined = _enroll_group_members(db, community, group)
    proposal.status = "APPROVED" if payload.approve else "REJECTED"
    proposal.decided_by = admin_id
    proposal.decided_at = datetime.utcnow()
    db.commit()
    await _notify(joined, {"type": "community:member:added", "community_id": community_id, "member": None})
    return {"status": proposal.status}


# ─── Membres ──────────────────────────────────────────────────────────────────

@router.get("/{community_id}/members")
async def list_community_members(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Membres et administrateurs (COM-14), pour les administrateurs.

    « Tu vois les numéros parce que tu es administratrice » : un numéro
    MASQUÉ, de quoi distinguer deux homonymes — pas de quoi composer le
    numéro de 2 000 personnes."""
    viewer_id = current_user["user_id"]
    _require_manager(db, community_id, viewer_id)
    community = _get_community(db, community_id)
    groups = [g for g in community.groups if not g.is_announcement]
    group_names_by_user: Dict[int, List[str]] = {}
    for group in groups:
        for member in group.members:
            group_names_by_user.setdefault(member.user_id, []).append(group.name)

    order = {"OWNER": 0, "ADMIN": 1, "MEMBER": 2}
    members = sorted(
        community.members,
        key=lambda m: (order.get(m.role, 3), nom_sans_numero(m.user).lower()),
    )
    return {
        "items": [
            {
                "user_id": m.user_id,
                "display_name": nom_sans_numero(m.user),
                "phone_masked": numero_masque(m.user.phone) if m.user else None,
                "role": m.role,
                "joined_at": m.joined_at.isoformat(),
                "groups": group_names_by_user.get(m.user_id, []),
            }
            for m in members
        ]
    }


@router.put("/{community_id}/members/{user_id}/role")
async def set_community_member_role(
    community_id: int,
    user_id: int,
    payload: CommunityMemberRole,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Nommer administrateur de la communauté » (COM-15) : les
    administrateurs nomment d'autres administrateurs. Personne ne touche au
    rôle du créateur."""
    requester_id = current_user["user_id"]
    _require_manager(db, community_id, requester_id)
    _require_active(db, community_id)

    if user_id == requester_id:
        raise HTTPException(status_code=400, detail="Tu ne peux pas changer ton propre rôle")

    membership = db.query(CommunityMember).filter(
        CommunityMember.community_id == community_id, CommunityMember.user_id == user_id
    ).first()
    if not membership:
        raise HTTPException(status_code=404, detail="Cette personne n'est pas membre de la communauté")
    if membership.role == "OWNER":
        raise HTTPException(status_code=403, detail="Le rôle du créateur ne change pas")

    membership.role = payload.role
    # Un administrateur de communauté doit pouvoir écrire les annonces :
    # sinon son rôle serait purement décoratif là où il compte le plus.
    announcements = _announcement_group(db, community_id, lock=True)
    if announcements is not None:
        group_membership = db.query(GroupMember).filter(
            GroupMember.group_id == announcements.id, GroupMember.user_id == user_id
        ).first()
        if group_membership is not None and group_membership.role != "OWNER":
            group_membership.role = "ADMIN" if payload.role == "ADMIN" else "MEMBER"

    db.commit()
    return {"user_id": user_id, "role": membership.role}


@router.delete("/{community_id}/members/{user_id}")
async def leave_community(
    community_id: int,
    user_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Quitter (COM-24), ou retirer quelqu'un (COM-15, administrateurs).

    Dans les deux cas, la personne quitte AUSSI les groupes de la
    communauté : « Kafui K. quitte aussi ses groupes de la communauté ». Ses
    groupes lui venaient de la communauté ; y rester ferait d'elle un membre
    à moitié parti, qui voit encore les numéros de ses voisins de groupe.

    « Seuls les administrateurs sont prévenus » : pas d'annonce publique du
    départ."""
    from app.api.v1.messaging.groups import _broadcast

    requester_id = current_user["user_id"]
    requester = _require_membership(db, community_id, requester_id)
    if user_id != requester_id and requester.role not in MANAGER_ROLES:
        raise HTTPException(
            status_code=403, detail="Seuls les administrateurs peuvent retirer un autre membre"
        )

    target = db.query(CommunityMember).filter(
        CommunityMember.community_id == community_id, CommunityMember.user_id == user_id
    ).first()
    if not target:
        raise HTTPException(status_code=404, detail="Cette personne n'est pas membre de la communauté")
    if target.role == "OWNER":
        if user_id != requester_id:
            raise HTTPException(status_code=403, detail="Le créateur ne peut pas être retiré")
        community = _get_community(db, community_id)
        if community.deactivated_at is None:
            # Sans créateur, personne ne pourrait plus la désactiver.
            raise HTTPException(
                status_code=400,
                detail="Le créateur ne quitte pas sa communauté : il peut la désactiver",
            )

    left_groups: List[int] = []
    groups = db.query(Group).filter(Group.community_id == community_id).with_for_update().all()
    for group in groups:
        removed = db.query(GroupMember).filter(
            GroupMember.group_id == group.id, GroupMember.user_id == user_id
        ).delete()
        if removed:
            group.crypto_epoch += 1
            left_groups.append(group.id)

    db.delete(target)
    db.commit()

    for group_id in left_groups:
        await _broadcast(
            db,
            group_id,
            {"type": "group:member:removed", "group_id": group_id, "user_id": user_id},
            extra_user_ids=[user_id],
        )
    await _notify(
        [uid for uid in _manager_ids(db, community_id) if uid != requester_id],
        {"type": "community:member:removed", "community_id": community_id, "user_id": user_id},
    )
    if user_id != requester_id:
        # « Tu ne fais plus partie de cette communauté. »
        await _notify(
            [user_id],
            {"type": "community:member:removed", "community_id": community_id, "user_id": user_id},
        )
    return {"removed": True, "community_id": community_id, "user_id": user_id, "left_groups": left_groups}


# ─── Lien d'invitation ────────────────────────────────────────────────────────

@router.post("/{community_id}/invite-link")
async def create_community_invite_link(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Crée ou RÉINITIALISE le lien : « L'ancien lien et l'ancien code ne
    marchent plus » (COM-16)."""
    user_id = current_user["user_id"]
    _require_manager(db, community_id, user_id)
    community = _require_active(db, community_id)
    community.invite_code = _new_invite_code()
    db.commit()
    return {"invite_code": community.invite_code}


@router.delete("/{community_id}/invite-link")
async def revoke_community_invite_link(
    community_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    user_id = current_user["user_id"]
    _require_manager(db, community_id, user_id)
    community = _get_community(db, community_id)
    community.invite_code = None
    db.commit()
    return {"revoked": True}


def _community_by_code(db: Session, invite_code: str) -> Community:
    community = db.query(Community).filter(Community.invite_code == invite_code).first()
    if not community or community.deactivated_at is not None:
        raise HTTPException(status_code=404, detail="Ce lien d'invitation n'est plus valide")
    return community


@router.get("/invite/{invite_code}")
async def preview_community_invite(
    invite_code: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """L'aperçu que montre le lien (COM-18) : « nom, description, créateur,
    groupes ». Les NOMS des groupes et leur taille, pour qu'on sache où l'on
    entre — jamais leurs membres : la composition ne se révèle qu'à
    l'intérieur."""
    user_id = current_user["user_id"]
    community = _community_by_code(db, invite_code)

    already_member = db.query(CommunityMember).filter(
        CommunityMember.community_id == community.id,
        CommunityMember.user_id == user_id,
    ).first() is not None
    request = db.query(CommunityJoinRequest).filter(
        CommunityJoinRequest.community_id == community.id, CommunityJoinRequest.user_id == user_id
    ).first()
    groups = sorted(community.groups, key=lambda g: (not g.is_announcement, g.id))
    return {
        "id": community.id,
        "name": community.name,
        "description": community.description,
        "avatar": _serialize_media(community.avatar_media) if community.avatar_media else None,
        "creator_name": nom_sans_numero(community.creator),
        "member_count": len(community.members),
        "group_count": len(community.groups),
        "join_approval": bool(community.join_approval),
        "groups": [
            {
                "id": g.id,
                "name": g.name,
                "member_count": len(g.members),
                "is_announcement": g.is_announcement,
                "join_approval": bool(g.join_approval),
                "avatar": _serialize_media(g.avatar_media) if g.avatar_media else None,
            }
            for g in groups
        ],
        "already_member": already_member,
        "request_status": request.status if request else None,
    }


async def _announce_arrival(db: Session, community: Community, user_id: int) -> None:
    joiner = db.query(User).filter(User.id == user_id).first()
    # Jamais de numéro : les autres membres ne voient que le nom de profil.
    member = {"user_id": user_id, "display_name": nom_sans_numero(joiner), "role": "MEMBER"}
    event = {"type": "community:member:added", "community_id": community.id, "member": member}
    db.refresh(community)
    await _notify([m.user_id for m in community.members], event)


@router.post("/invite/{invite_code}/join")
async def join_community_by_invite(
    invite_code: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Rejoindre inscrit dans la communauté ET dans son groupe d'annonces —
    mais dans AUCUN autre groupe : les rejoindre reste un choix, un par un.

    Si la communauté approuve les nouveaux membres, le lien dépose une
    demande (202) qu'un administrateur valide (COM-13)."""
    user_id = current_user["user_id"]
    community = _community_by_code(db, invite_code)

    existing = db.query(CommunityMember).filter(
        CommunityMember.community_id == community.id, CommunityMember.user_id == user_id
    ).first()
    if existing is None and community.join_approval:
        request = db.query(CommunityJoinRequest).filter(
            CommunityJoinRequest.community_id == community.id, CommunityJoinRequest.user_id == user_id
        ).first()
        if request is None:
            request = CommunityJoinRequest(community_id=community.id, user_id=user_id)
            db.add(request)
        request.status = "PENDING"
        request.decided_by = None
        request.decided_at = None
        request.created_at = datetime.utcnow()
        db.commit()
        await _notify(
            _manager_ids(db, community.id), {"type": "community:request", "community_id": community.id}
        )
        return JSONResponse(
            status_code=202,
            content={"pending_approval": True, "community_id": community.id, "name": community.name},
        )

    added = _add_member(db, community, user_id)
    db.commit()
    db.refresh(community)
    if added:
        await _announce_arrival(db, community, user_id)
    return _serialize_community(community, user_id, with_groups=True, db=db)
