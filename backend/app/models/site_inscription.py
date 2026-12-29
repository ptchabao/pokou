"""Les inscriptions laissées sur le site pokou.app (« Me prévenir de la sortie »,
« Inscrire ma pharmacie », « Devenir coursier »).

Trois données seulement : l'adresse, d'où vient l'inscription et quand. Ni
adresse IP, ni navigateur, ni compte : le plafond par adresse IP de la route
(api/public/inscription.py) compte une empreinte de l'IP, en mémoire ou dans
Redis, jamais en base. Une adresse déjà inscrite pour la même source n'est
pas enregistrée deux fois.
"""
from datetime import datetime

from sqlalchemy import Column, DateTime, Integer, String, UniqueConstraint

from app.core.database import Base


class SiteInscription(Base):
    __tablename__ = "site_inscriptions"
    __table_args__ = (UniqueConstraint("email", "source", name="uq_site_inscription_email_source"),)

    id = Column(Integer, primary_key=True, index=True)
    #: En minuscules, telle que validée (254 caractères au plus).
    email = Column(String(254), nullable=False, index=True)
    #: Le formulaire : accueil (haut de page), bandeau (bas de page),
    #: pharmacie, coursier.
    source = Column(String(32), nullable=False, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
