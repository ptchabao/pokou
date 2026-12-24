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
