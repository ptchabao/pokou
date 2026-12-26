"""Réglages système (`system_settings`), modifiables depuis la console.

Les identifiants Semoa (`semoa_login`, `semoa_api_key`…) ont été retirés le
26 déc. 2026 avec le fournisseur : PayDunya les remplace (voir
services/payments/paydunya_settings.py). Seul `semoa_webhook_secret` est
encore LU, par le webhook Semoa en sursis jusqu'au 25 janv. 2027.
"""
from datetime import datetime
from typing import Optional

from sqlalchemy.orm import Session

from app.models import SystemSetting


def get_setting(db: Session, key: str) -> Optional[str]:
    setting = db.query(SystemSetting).filter(SystemSetting.key == key).first()
    return setting.value if setting else None


def set_setting(db: Session, key: str, value: str, updated_by_admin_id: Optional[int] = None) -> None:
    setting = db.query(SystemSetting).filter(SystemSetting.key == key).first()
    if setting:
        setting.value = value
        setting.updated_at = datetime.utcnow()
        setting.updated_by_admin_id = updated_by_admin_id
    else:
        setting = SystemSetting(key=key, value=value, updated_by_admin_id=updated_by_admin_id)
        db.add(setting)
    db.commit()
