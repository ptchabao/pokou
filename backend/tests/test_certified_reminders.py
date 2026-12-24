"""Pokou certifié : rappels de fin d'essai, de renouvellement et de pause."""
from datetime import datetime, timedelta
from unittest.mock import patch

import pytest
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base
from app.models import ServiceNotification, User
from app.models.certified import CertifiedSubscription
from app.services.certified.reminders import send_due_certified_reminders

engine = create_engine("sqlite:///./test_pokou_certified_reminders.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)

NOW = datetime(2026, 12, 24, 10, 0)


@pytest.fixture()
def db():
    Base.metadata.create_all(bind=engine)
    session = Session()
    user = User(phone="+22890000001", full_name="Afi Koffi")
    session.add(user)
    session.commit()
    with patch("app.services.notifications.inbox.send_push"):
        yield session
    session.close()
    Base.metadata.drop_all(bind=engine)


def _sub(db, **fields):
    user = db.query(User).first()
    sub = CertifiedSubscription(user_id=user.id, **fields)
    db.add(sub)
    db.commit()
    return sub


def _bodies(db):
    return [n.body for n in db.query(ServiceNotification).order_by(ServiceNotification.id).all()]


def test_trial_three_days_before_end_once(db):
    _sub(db, status="TRIAL", trial_ends_at=NOW + timedelta(days=2, hours=20))
    assert send_due_certified_reminders(db, NOW) == {"trial_j3": 1}
    assert send_due_certified_reminders(db, NOW + timedelta(hours=3)) == {}
    assert "3 jours" in _bodies(db)[0]
    assert db.query(ServiceNotification).first().route == "certified"


def test_trial_far_from_end_sends_nothing(db):
    _sub(db, status="TRIAL", trial_ends_at=NOW + timedelta(days=20))
    assert send_due_certified_reminders(db, NOW) == {}
    assert _bodies(db) == []


def test_renewal_j7_then_j1_then_new_period_reopens_steps(db):
    sub = _sub(db, status="ACTIVE", current_period_end=NOW + timedelta(days=6, hours=12))
    assert send_due_certified_reminders(db, NOW) == {"renew_j7": 1}
    assert send_due_certified_reminders(db, NOW + timedelta(days=1)) == {}
    assert send_due_certified_reminders(db, NOW + timedelta(days=5, hours=14)) == {"renew_j1": 1}
    # Le renouvellement repousse l'échéance : les étapes se rouvrent.
    sub.current_period_end = NOW + timedelta(days=36)
    db.commit()
    assert send_due_certified_reminders(db, NOW + timedelta(days=30)) == {"renew_j7": 1}


def test_grace_then_pause_removes_badge_and_warns_once(db):
    user = db.query(User).first()
    user.is_verified = True
    sub = _sub(db, status="ACTIVE", current_period_end=NOW - timedelta(days=2), badge_granted=True)
    assert send_due_certified_reminders(db, NOW) == {"grace": 1}
    later = NOW + timedelta(days=8)
    assert send_due_certified_reminders(db, later) == {"paused": 1}
    assert send_due_certified_reminders(db, later + timedelta(days=1)) == {}
    db.refresh(sub)
    db.refresh(user)
    assert sub.status == "PAUSED"
    assert user.is_verified is False


def test_la_piece_d_identite_est_supprimee_30_jours_apres_la_decision(db):
    from app.models import MediaAsset
    from app.models.certified import CertifiedIdentity
    from app.services.certified.reminders import purge_identity_documents

    user = db.query(User).first()
    assets = [
        MediaAsset(uploader_id=user.id, original_filename="p.jpg", mime_type="image/jpeg",
                   size_bytes=10, storage_path="introuvable")
        for _ in range(2)
    ]
    db.add_all(assets)
    db.commit()
    identity = CertifiedIdentity(
        user_id=user.id, document_type="CNI", name_read="Afi Koffi", consent_at=NOW, status="APPROVED",
        submitted_at=NOW - timedelta(days=32), review_due_at=NOW, reviewed_at=NOW - timedelta(days=29),
        front_media_id=assets[0].id, back_media_id=assets[1].id,
    )
    db.add(identity)
    db.commit()
    # 29 jours après la décision : la pièce est encore là.
    assert purge_identity_documents(db, NOW) == 0
    # Le 30e jour, les photos disparaissent ; le nom vérifié et la date restent.
    assert purge_identity_documents(db, NOW + timedelta(days=1)) == 1
    db.refresh(identity)
    assert identity.front_media_id is None and identity.back_media_id is None
    assert identity.documents_purged_at is not None and identity.name_read == "Afi Koffi"
    assert db.query(MediaAsset).count() == 0
    assert purge_identity_documents(db, NOW + timedelta(days=2)) == 0
