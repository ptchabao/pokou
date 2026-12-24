"""Photo de profil choisie pendant l'inscription, avant le nom."""
import re
import struct
import zlib
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.services.auth import otp_service

engine = create_engine("sqlite:///./test_pokou_avatar_inscription.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def _override():
    db = Session()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture()
def client():
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _override
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    Base.metadata.drop_all(bind=engine)


def _png(side=8):
    def chunk(kind, data):
        body = kind + data
        return struct.pack(">I", len(data)) + body + struct.pack(">I", zlib.crc32(body))
    raw = b"".join(b"\x00" + b"\xff\x80\x00\xff" * side for _ in range(side))
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", side, side, 8, 6, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b""))


def test_new_user_can_set_avatar_before_name(client):
    phone = "+22890123499"
    with patch.object(otp_service.sms_service, "send_sms", return_value=True) as sent:
        client.post("/api/v1/auth/phone/request-otp", json={"phone": phone})
    code = re.search(r"\b(\d{6})\b", sent.call_args.args[2]).group(1)
    r = client.post("/api/v1/auth/phone/verify-otp", json={"phone": phone, "code": code,
                                                           "accept_terms": True, "age_confirmed": True})
    assert r.status_code == 200, r.text
    h = {"Authorization": f"Bearer {r.json()['access_token']}"}
    up = client.post("/api/v1/media/upload", headers=h, data={"message_type": "IMAGE"},
                     files={"file": ("photo.jpg.png", _png(), "image/png")})
    assert up.status_code == 200, up.text
    put = client.put("/api/v1/users/me/profile", headers=h,
                     json={"full_name": None, "about": None, "avatar_media_id": up.json()["id"]})
    assert put.status_code == 200, put.text
    assert put.json()["avatar"] is not None
    me = client.get("/api/v1/users/me/profile", headers=h).json()
    assert me["avatar_media_id"] == up.json()["id"]
    # La photo reste lisible par son auteur (l'inscription la réaffiche).
    assert client.get(f"/api/v1/media/{up.json()['id']}", headers=h).status_code == 200
