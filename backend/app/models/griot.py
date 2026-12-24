"""Griot — les séries Pokou en vidéo, pour tous les âges.

Une SÉRIE regroupe des ÉPISODES (« Grandes figures », « Nos langues »,
« Contes »…). Un épisode se lit depuis YouTube (c'est ce que montre la
maquette : « Les épisodes sont sur YouTube ») ou depuis une vidéo téléversée
dans Pokou. Tout vient de la console : rien n'est codé dans l'application,
et tant qu'aucun épisode n'est publié, Griot n'apparaît nulle part.
"""
from datetime import datetime

from sqlalchemy import Boolean, Column, DateTime, ForeignKey, Integer, String, Text
from sqlalchemy.orm import relationship

from app.core.database import Base


class GriotSeries(Base):
    __tablename__ = "griot_series"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String(80), nullable=False)
    description = Column(String(400), nullable=True)
    thumbnail_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    position = Column(Integer, nullable=False, default=0)
    is_published = Column(Boolean, nullable=False, default=False)
    created_by = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)

    thumbnail = relationship("MediaAsset", foreign_keys=[thumbnail_media_id])
    episodes = relationship(
        "GriotEpisode", back_populates="series", cascade="all, delete-orphan",
        order_by="GriotEpisode.position",
    )


class GriotEpisode(Base):
    __tablename__ = "griot_episodes"

    id = Column(Integer, primary_key=True, index=True)
    series_id = Column(Integer, ForeignKey("griot_series.id", ondelete="CASCADE"), nullable=False, index=True)
    title = Column(String(120), nullable=False)
    description = Column(Text, nullable=True)
    thumbnail_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    #: Lien YouTube (`https://www.youtube.com/watch?v=…`, `https://youtu.be/…`).
    youtube_url = Column(String(300), nullable=True)
    #: Ou une vidéo téléversée dans Pokou.
    video_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    duration_seconds = Column(Integer, nullable=True)
    #: Numéro d'ordre dans la série (« épisode 1 »).
    position = Column(Integer, nullable=False, default=1)
    is_published = Column(Boolean, nullable=False, default=False)
    published_at = Column(DateTime, nullable=True)
    created_by = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)

    series = relationship("GriotSeries", back_populates="episodes")
    thumbnail = relationship("MediaAsset", foreign_keys=[thumbnail_media_id])
    video = relationship("MediaAsset", foreign_keys=[video_media_id])
