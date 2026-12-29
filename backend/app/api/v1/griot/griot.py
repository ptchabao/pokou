"""Griot — les séries Pokou en vidéo, pour tous les âges.

Deux routeurs :

- `/griot` — l'application : les séries et épisodes PUBLIÉS, et le dernier
  épisode pour la carte de l'accueil.
- `/admin/griot` — la console : séries et épisodes, vignette et vidéo
  téléversées (ou lien YouTube). Permissions `griot.view` / `griot.manage`.

Rien n'est codé dans l'application : sans épisode publié, Griot n'apparaît
nulle part (ni carte sur l'accueil, ni écran).

Évolutions 2 à 6 (maquette du 28 déc.) : catégories, langue, mots-clés et
nombre de vues des épisodes ; reprise de la lecture, « Vu » et « Ma liste »
par personne (`griot_progress`, `griot_list_items`). Derrière l'interrupteur
`griot_v2` (réglage système, ALLUMÉ par défaut) : éteint depuis la console,
l'application revient à Griot 1 et les routes de progression répondent 404.
"""
import re
from datetime import datetime
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Request
from pydantic import BaseModel, Field, field_validator
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.permissions import require_permission
from app.core.security import get_current_user
from app.models import AuditLog, GriotEpisode, GriotListItem, GriotProgress, GriotSeries, MediaAsset, User
from app.services.parental import service as parental
from app.services.settings_service import get_setting, set_setting

#: Le réglage système de l'interrupteur Griot 2 à 6.
V2_SETTING = "griot_v2"
#: Au-delà de 90 % de la durée, l'épisode est « Vu ».
WATCHED_RATIO = 0.9

router = APIRouter(prefix="/griot", tags=["Griot"])
admin_router = APIRouter(prefix="/admin/griot", tags=["Administration"])

_YOUTUBE = re.compile(
    r"^https://(www\.|m\.)?(youtube\.com/(watch\?(.*&)?v=|embed/|shorts/|live/)|youtu\.be/)[\w-]{6,}",
    re.IGNORECASE,
)


def _media(asset: Optional[MediaAsset]) -> Optional[dict]:
    if asset is None:
        return None
    return {
        "id": asset.id,
        "mime_type": asset.mime_type,
        "size_bytes": asset.size_bytes,
        "original_filename": asset.original_filename,
    }


def v2_enabled(db: Session) -> bool:
    """Griot 2 à 6 : allumé sauf si la console a éteint `griot_v2`."""
    value = get_setting(db, V2_SETTING)
    return value is None or value.strip().lower() not in ("0", "false", "off", "non", "no")


def _keywords(raw: Optional[str]) -> list[str]:
    return [k.strip() for k in (raw or "").split(",") if k.strip()]


def _category(series: Optional[GriotSeries]) -> Optional[str]:
    if series is None:
        return None
    return (series.category or "").strip() or series.title


def _episode_json(ep: GriotEpisode, progress: Optional[GriotProgress] = None, in_list: Optional[bool] = None) -> dict:
    data = {
        "id": ep.id,
        "series_id": ep.series_id,
        "series_title": ep.series.title if ep.series else None,
        "number": ep.position,
        "title": ep.title,
        "description": ep.description,
        "thumbnail": _media(ep.thumbnail) or _media(ep.series.thumbnail if ep.series else None),
        "youtube_url": ep.youtube_url,
        "video": _media(ep.video),
        "duration_seconds": ep.duration_seconds,
        "published_at": ep.published_at.isoformat() if ep.published_at else None,
        # Griot 2 à 6 (champs ignorés par les anciennes versions).
        "category": _category(ep.series),
        "language": ep.language,
        "keywords": _keywords(ep.keywords),
        "views_count": int(ep.views_count or 0),
    }
    if progress is not None or in_list is not None:
        data["progress"] = (
            {"position_seconds": progress.position_seconds, "completed": bool(progress.completed),
             "updated_at": progress.updated_at.isoformat() if progress.updated_at else None}
            if progress is not None else None
        )
        data["in_my_list"] = bool(in_list)
    return data


def _published_episodes(db: Session):
    return (
        db.query(GriotEpisode)
        .join(GriotSeries, GriotSeries.id == GriotEpisode.series_id)
        .filter(GriotEpisode.is_published.is_(True), GriotSeries.is_published.is_(True))
    )


def is_griot_media(db: Session, media_id: int) -> bool:
    """La vignette ou la vidéo d'un épisode PUBLIÉ (et la vignette d'une série
    publiée) se lit par tout utilisateur connecté, comme une bannière en
    cours. Un brouillon reste privé."""
    if _published_episodes(db).filter(
        (GriotEpisode.thumbnail_media_id == media_id) | (GriotEpisode.video_media_id == media_id)
    ).first():
        return True
    return db.query(GriotSeries.id).filter(
        GriotSeries.thumbnail_media_id == media_id, GriotSeries.is_published.is_(True)
    ).first() is not None


def _griot_allowed(db: Session, user_id: int) -> bool:
    rules = parental.restrictions(db, user_id)
    return rules is None or bool(rules["griot"])


# ── Application ─────────────────────────────────────────────────────────


@router.get("")
def my_griot(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Les séries publiées et leurs épisodes, du plus récent au plus ancien."""
    if not _griot_allowed(db, current_user["user_id"]):
        raise parental.forbid("parental_restricted", "Griot est fermé sur ce compte par le contrôle parental.", service="griot")
    episodes = (
        _published_episodes(db)
        .order_by(GriotEpisode.published_at.desc(), GriotEpisode.id.desc())
        .all()
    )
    counts: dict[int, int] = {}
    for ep in episodes:
        counts[ep.series_id] = counts.get(ep.series_id, 0) + 1
    series = (
        db.query(GriotSeries)
        .filter(GriotSeries.is_published.is_(True), GriotSeries.id.in_(list(counts) or [0]))
        .order_by(GriotSeries.position.asc(), GriotSeries.id.asc())
        .all()
    )
    v2 = v2_enabled(db)
    user_id = current_user["user_id"]
    progress: dict[int, GriotProgress] = {}
    listed: set[int] = set()
    if v2:
        progress = {p.episode_id: p for p in db.query(GriotProgress).filter(GriotProgress.user_id == user_id)}
        listed = {i.episode_id for i in db.query(GriotListItem.episode_id).filter(GriotListItem.user_id == user_id)}
    return {
        # Griot 2 à 6 : `false` ramène l'application à Griot 1.
        "v2": v2,
        "series": [
            {
                "id": s.id, "title": s.title, "description": s.description,
                "thumbnail": _media(s.thumbnail), "episodes_count": counts.get(s.id, 0),
                "category": _category(s),
            }
            for s in series
        ],
        "episodes": [
            _episode_json(e, progress.get(e.id), e.id in listed) if v2 else _episode_json(e) for e in episodes
        ],
        "continue": _continue(db, episodes, progress) if v2 else None,
        "my_list": [i.episode_id for i in db.query(GriotListItem).filter(GriotListItem.user_id == user_id)
                    .order_by(GriotListItem.created_at.desc())] if v2 else [],
    }


def _continue(db: Session, episodes: list[GriotEpisode], progress: dict[int, GriotProgress]) -> Optional[dict]:
    """« Reprendre » (Griot 2) : le dernier épisode commencé s'il n'est pas
    fini ; fini, l'épisode suivant de sa série qui n'est pas « Vu »."""
    published = {e.id: e for e in episodes}
    recent = sorted((p for p in progress.values() if p.episode_id in published),
                    key=lambda p: p.updated_at or datetime.min, reverse=True)
    if not recent:
        return None
    last = recent[0]
    episode = published[last.episode_id]
    if not last.completed:
        return {"episode_id": episode.id, "position_seconds": last.position_seconds}
    following = sorted(
        (e for e in episodes if e.series_id == episode.series_id and e.position > episode.position
         and not (progress.get(e.id) and progress[e.id].completed)),
        key=lambda e: (e.position, e.id),
    )
    return {"episode_id": following[0].id, "position_seconds": 0} if following else None


def _require_v2(db: Session, user_id: int) -> None:
    if not v2_enabled(db):
        raise HTTPException(status_code=404, detail="Not Found")
    if not _griot_allowed(db, user_id):
        raise parental.forbid("parental_restricted", "Griot est fermé sur ce compte par le contrôle parental.", service="griot")


def _published_or_404(db: Session, episode_id: int) -> GriotEpisode:
    ep = _published_episodes(db).filter(GriotEpisode.id == episode_id).first()
    if ep is None:
        raise HTTPException(status_code=404, detail="Épisode introuvable")
    return ep


class ProgressBody(BaseModel):
    position_seconds: int = Field(0, ge=0, le=6 * 3600)
    #: « Vu » sans attendre la fin (épisode YouTube ouvert hors de l'appli).
    completed: bool = False


@router.post("/episodes/{episode_id}/progress")
def save_progress(
    episode_id: int, body: ProgressBody,
    current_user: dict = Depends(get_current_user), db: Session = Depends(get_db),
):
    """La reprise de la lecture et « Vu » (Griot 4 et 6). La première
    lecture d'une personne compte une vue (« Plus regardés »)."""
    user_id = current_user["user_id"]
    _require_v2(db, user_id)
    ep = _published_or_404(db, episode_id)
    row = db.query(GriotProgress).filter(GriotProgress.user_id == user_id, GriotProgress.episode_id == ep.id).first()
    if row is None:
        row = GriotProgress(user_id=user_id, episode_id=ep.id, position_seconds=0, completed=False)
        db.add(row)
        ep.views_count = int(ep.views_count or 0) + 1
    position = body.position_seconds
    if ep.duration_seconds:
        position = min(position, ep.duration_seconds)
    done = body.completed or bool(ep.duration_seconds and position >= ep.duration_seconds * WATCHED_RATIO)
    # « Vu » ne se perd pas en relisant le début.
    row.completed = bool(row.completed or done)
    row.position_seconds = 0 if done else position
    row.updated_at = datetime.utcnow()
    db.commit()
    return {"episode_id": ep.id, "position_seconds": row.position_seconds, "completed": row.completed,
            "views_count": int(ep.views_count or 0)}


@router.put("/episodes/{episode_id}/my-list")
def add_to_my_list(episode_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Ma liste » (Griot 6)."""
    user_id = current_user["user_id"]
    _require_v2(db, user_id)
    ep = _published_or_404(db, episode_id)
    exists = db.query(GriotListItem).filter(GriotListItem.user_id == user_id, GriotListItem.episode_id == ep.id).first()
    if exists is None:
        db.add(GriotListItem(user_id=user_id, episode_id=ep.id))
        db.commit()
    return {"episode_id": ep.id, "in_my_list": True}


@router.delete("/episodes/{episode_id}/my-list")
def remove_from_my_list(episode_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    _require_v2(db, user_id)
    db.query(GriotListItem).filter(GriotListItem.user_id == user_id, GriotListItem.episode_id == episode_id).delete()
    db.commit()
    return {"episode_id": episode_id, "in_my_list": False}


@router.get("/latest")
def latest_episode(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Le dernier épisode publié, pour la carte ocre de l'accueil. `null`
    tant que rien n'est publié (ou si le parent a fermé Griot) : la carte
    n'apparaît alors pas."""
    if not _griot_allowed(db, current_user["user_id"]):
        return {"episode": None}
    ep = _published_episodes(db).order_by(GriotEpisode.published_at.desc(), GriotEpisode.id.desc()).first()
    return {"episode": _episode_json(ep) if ep else None}


@router.get("/episodes/{episode_id}")
def get_episode(episode_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    if not _griot_allowed(db, current_user["user_id"]):
        raise parental.forbid("parental_restricted", "Griot est fermé sur ce compte par le contrôle parental.", service="griot")
    ep = _published_episodes(db).filter(GriotEpisode.id == episode_id).first()
    if ep is None:
        raise HTTPException(status_code=404, detail="Épisode introuvable")
    return _episode_json(ep)


# ── Console ─────────────────────────────────────────────────────────────


class SeriesBody(BaseModel):
    title: str = Field(..., min_length=1, max_length=80)
    description: Optional[str] = Field(None, max_length=400)
    #: Griot 2 : la catégorie (vide : la série sert de catégorie).
    category: Optional[str] = Field(None, max_length=60)
    thumbnail_media_id: Optional[int] = None
    position: int = Field(0, ge=0, le=999)
    is_published: bool = False

    @field_validator("description", "category", mode="before")
    @classmethod
    def _blank(cls, value):
        return (value.strip() or None) if isinstance(value, str) else value


class EpisodeBody(BaseModel):
    title: str = Field(..., min_length=1, max_length=120)
    description: Optional[str] = Field(None, max_length=2000)
    thumbnail_media_id: Optional[int] = None
    youtube_url: Optional[str] = Field(None, max_length=300)
    video_media_id: Optional[int] = None
    duration_seconds: Optional[int] = Field(None, ge=1, le=6 * 3600)
    #: Griot 3 et 5 : la langue et les mots-clés (séparés par des virgules).
    language: Optional[str] = Field(None, max_length=40)
    keywords: Optional[str] = Field(None, max_length=300)
    position: int = Field(1, ge=1, le=9999)
    is_published: bool = False

    @field_validator("description", "youtube_url", "language", "keywords", mode="before")
    @classmethod
    def _blank(cls, value):
        return (value.strip() or None) if isinstance(value, str) else value

    @field_validator("youtube_url")
    @classmethod
    def _youtube(cls, value):
        if value is not None and not _YOUTUBE.match(value):
            raise ValueError("Lien YouTube https:// attendu (youtube.com ou youtu.be)")
        return value


def _audit(db: Session, actor: User, action: str, entity: str, entity_id: Optional[int], changes: dict, request: Request) -> None:
    db.add(AuditLog(
        user_id=actor.id, action=action, entity_type=entity, entity_id=entity_id, changes=changes,
        ip_address=(request.client.host if request.client else None),
        user_agent=request.headers.get("user-agent", "")[:500],
    ))


def _check_media(db: Session, media_id: Optional[int], prefix: str, label: str) -> None:
    if media_id is None:
        return
    asset = db.get(MediaAsset, media_id)
    if asset is None or not asset.mime_type.startswith(prefix):
        raise HTTPException(status_code=400, detail=f"{label} introuvable")


def _series_admin(s: GriotSeries) -> dict:
    return {
        "id": s.id, "title": s.title, "description": s.description, "category": s.category,
        "thumbnail": _media(s.thumbnail), "thumbnail_media_id": s.thumbnail_media_id,
        "position": s.position, "is_published": s.is_published,
        "episodes": [_episode_admin(e) for e in s.episodes],
        "created_at": s.created_at.isoformat() if s.created_at else None,
    }


def _episode_admin(e: GriotEpisode) -> dict:
    return {
        "id": e.id, "series_id": e.series_id, "number": e.position, "position": e.position,
        "title": e.title, "description": e.description,
        "thumbnail": _media(e.thumbnail), "thumbnail_media_id": e.thumbnail_media_id,
        "youtube_url": e.youtube_url, "video": _media(e.video), "video_media_id": e.video_media_id,
        "duration_seconds": e.duration_seconds, "is_published": e.is_published,
        "published_at": e.published_at.isoformat() if e.published_at else None,
        "language": e.language, "keywords": e.keywords, "views_count": int(e.views_count or 0),
    }


class GriotSettingsBody(BaseModel):
    #: Griot 2 à 6 (recherche, reprise, séries, tri, Ma liste) ; `false`
    #: ramène l'application à Griot 1, tel qu'en production le 28 déc.
    v2: bool


@admin_router.get("/settings")
def griot_settings(user: User = Depends(require_permission("griot.view")), db: Session = Depends(get_db)):
    return {"v2": v2_enabled(db)}


@admin_router.put("/settings")
def update_griot_settings(
    body: GriotSettingsBody, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    _audit(db, user, "griot_settings_update", "system_setting", None, {V2_SETTING: body.v2}, request)
    set_setting(db, V2_SETTING, "true" if body.v2 else "false", updated_by_admin_id=user.id)
    return {"v2": v2_enabled(db)}


@admin_router.get("/series")
def list_series(user: User = Depends(require_permission("griot.view")), db: Session = Depends(get_db)):
    rows = db.query(GriotSeries).order_by(GriotSeries.position.asc(), GriotSeries.id.asc()).all()
    return {"items": [_series_admin(s) for s in rows], "total": len(rows)}


@admin_router.post("/series")
def create_series(
    body: SeriesBody, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    _check_media(db, body.thumbnail_media_id, "image/", "Image")
    series = GriotSeries(created_by=user.id, **body.model_dump())
    db.add(series)
    db.flush()
    _audit(db, user, "griot_series_create", "griot_series", series.id, {"title": series.title}, request)
    db.commit()
    db.refresh(series)
    return _series_admin(series)


@admin_router.put("/series/{series_id}")
def update_series(
    series_id: int, body: SeriesBody, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    series = db.get(GriotSeries, series_id)
    if series is None:
        raise HTTPException(status_code=404, detail="Série introuvable")
    _check_media(db, body.thumbnail_media_id, "image/", "Image")
    for field, value in body.model_dump().items():
        setattr(series, field, value)
    _audit(db, user, "griot_series_update", "griot_series", series.id, {"title": series.title, "is_published": series.is_published}, request)
    db.commit()
    db.refresh(series)
    return _series_admin(series)


@admin_router.delete("/series/{series_id}")
def delete_series(
    series_id: int, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    series = db.get(GriotSeries, series_id)
    if series is None:
        raise HTTPException(status_code=404, detail="Série introuvable")
    _audit(db, user, "griot_series_delete", "griot_series", series.id, {"title": series.title}, request)
    db.delete(series)
    db.commit()
    return {"deleted": True}


def _apply_episode(db: Session, episode: GriotEpisode, body: EpisodeBody) -> None:
    _check_media(db, body.thumbnail_media_id, "image/", "Image")
    _check_media(db, body.video_media_id, "video/", "Vidéo")
    if body.is_published and not (body.youtube_url or body.video_media_id):
        raise HTTPException(status_code=400, detail="Un épisode publié a besoin d'un lien YouTube ou d'une vidéo")
    was_published = episode.is_published
    for field, value in body.model_dump().items():
        setattr(episode, field, value)
    if episode.is_published and (not was_published or episode.published_at is None):
        episode.published_at = datetime.utcnow()


@admin_router.post("/series/{series_id}/episodes")
def create_episode(
    series_id: int, body: EpisodeBody, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    series = db.get(GriotSeries, series_id)
    if series is None:
        raise HTTPException(status_code=404, detail="Série introuvable")
    episode = GriotEpisode(series_id=series.id, created_by=user.id)
    if body.position == 1:
        # Numéro suivant par défaut.
        body.position = (db.query(func.max(GriotEpisode.position)).filter(GriotEpisode.series_id == series.id).scalar() or 0) + 1
    _apply_episode(db, episode, body)
    db.add(episode)
    db.flush()
    _audit(db, user, "griot_episode_create", "griot_episode", episode.id, {"title": episode.title, "series": series.title}, request)
    db.commit()
    db.refresh(episode)
    return _episode_admin(episode)


@admin_router.put("/episodes/{episode_id}")
def update_episode(
    episode_id: int, body: EpisodeBody, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    episode = db.get(GriotEpisode, episode_id)
    if episode is None:
        raise HTTPException(status_code=404, detail="Épisode introuvable")
    _apply_episode(db, episode, body)
    _audit(db, user, "griot_episode_update", "griot_episode", episode.id, {"title": episode.title, "is_published": episode.is_published}, request)
    db.commit()
    db.refresh(episode)
    return _episode_admin(episode)


@admin_router.delete("/episodes/{episode_id}")
def delete_episode(
    episode_id: int, request: Request,
    user: User = Depends(require_permission("griot.manage")), db: Session = Depends(get_db),
):
    episode = db.get(GriotEpisode, episode_id)
    if episode is None:
        raise HTTPException(status_code=404, detail="Épisode introuvable")
    _audit(db, user, "griot_episode_delete", "griot_episode", episode.id, {"title": episode.title}, request)
    db.delete(episode)
    db.commit()
    return {"deleted": True}
