"""Dépendances et utilitaires communs aux routes de la comptabilité."""
from __future__ import annotations

from typing import Annotated, Optional

from fastapi import Depends, Request, Response
from pydantic import Field
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import User
from app.services.accounting import ledger

#: Montant entier strict : un nombre à virgule est refusé (jamais de float).
Amt = Annotated[int, Field(strict=True, ge=0, le=10**13)]
PosAmt = Annotated[int, Field(strict=True, gt=0, le=10**13)]


def gate(permission: str):
    """Permission de console + amorçage idempotent (plan, journaux, exercice)."""
    check = require_permission(permission)

    async def dep(user: User = Depends(check), db: Session = Depends(get_db)) -> User:
        ledger.ensure_bootstrap(db)
        return user
    return dep


def done(db: Session, user: User, action: str, entity_type: str, entity_id: Optional[int], changes=None,
         request: Optional[Request] = None) -> None:
    """Trace l'action au journal d'audit puis valide la transaction."""
    ledger.audit(db, user, action, entity_type, entity_id, changes, request)
    db.commit()


def csv_response(text: str, filename: str) -> Response:
    return Response(content=text, media_type="text/csv; charset=utf-8",
                    headers={"Content-Disposition": f'attachment; filename="{filename}"'})
