"""Schémas de l'authentification : sessions, profil courant, erreurs."""
from datetime import date, datetime
from enum import Enum
from typing import Any, Dict, Optional

from pydantic import BaseModel, EmailStr, Field, field_validator, model_validator


class UserRoleSchema(str, Enum):
    USER = "user"
    ADMIN = "admin"
    SUPER_ADMIN = "super_admin"
    AI_OPERATOR = "ai_operator"
    SUPPORT = "support"
    VIEWER = "viewer"


class TokenSchema(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"
    expires_in: int


class UserUpdate(BaseModel):
    full_name: Optional[str] = None


class UserResponse(BaseModel):
    id: int
    # Un compte Pokou naît d'un numéro de téléphone : l'email est facultatif.
    email: Optional[EmailStr] = None
    phone: Optional[str] = None
    full_name: Optional[str] = None
    role: UserRoleSchema
    is_active: bool
    created_at: datetime
    updated_at: datetime
    terms_accepted_at: Optional[datetime] = None
    consent_analytics: bool = False
    consent_marketing: bool = False
    #: Vrai tant que le profil (nom affiché) ou les conditions manquent :
    #: l'application présente alors les étapes 3 et 4 de l'inscription.
    needs_onboarding: bool = False
    #: La date de naissance est lue pour calculer la tranche d'âge, puis
    #: écartée de la réponse (`exclude`) : elle n'est affichée à personne.
    birth_date: Optional[date] = Field(None, exclude=True)
    birth_date_corrections: int = Field(0, exclude=True)
    #: `unknown` (compte ancien, date jamais donnée), `adult`, `teen` (13 à 17
    #: ans), `child` (moins de 13 ans).
    age_group: str = "unknown"
    #: Vrai tant que la date de naissance manque : l'application la demande
    #: avant d'ouvrir un module réservé aux 18 ans.
    needs_birth_date: bool = False
    #: Une seule correction est permise ; ensuite, le support, sur pièce.
    can_correct_birth_date: bool = False

    class Config:
        from_attributes = True

    @model_validator(mode="after")
    def _onboarding(self):
        from app.services.parental.service import age_group_of

        self.needs_onboarding = not self.full_name or self.terms_accepted_at is None
        self.needs_birth_date = self.birth_date is None
        self.can_correct_birth_date = self.birth_date is not None and (self.birth_date_corrections or 0) < 1
        # age_group_of lit `birth_date` : un objet minimal suffit.
        self.age_group = age_group_of(self)  # type: ignore[arg-type]
        return self

    @field_validator("role", mode="before")
    def _normalize_role(cls, v):
        try:
            return str(v.value).lower()
        except Exception:
            if isinstance(v, str):
                return v.lower()
            return v


class LoginResponse(TokenSchema):
    user: UserResponse


class ErrorResponse(BaseModel):
    error_code: str
    message: str
    trace_id: str
    details: Optional[Dict[str, Any]] = None
