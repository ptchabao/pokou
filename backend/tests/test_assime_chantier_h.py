"""Assimé, chantier H : publication avec 5 photos (stockage objet compris),
extrait des candidats à l'achat (ANN-18), une notification d'alerte par jour
(ASM-13) et rappel d'expiration à 3 jours (ASM-10)."""
from datetime import datetime, timedelta
from unittest.mock import patch

from moto import mock_aws

from app.core.config import Settings
from app.models import MarketplaceAlert, MarketplaceProduct, ServiceNotification
from app.services.marketplace.listing_reminders import send_due_expiry_reminders
from app.services.media import object_storage
from tests.test_assime_maquette import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _publish,
    _signup,
    client,
    stub_mobile_money,
)

BUCKET = "pokou-media-chantier-h"


def _s3_settings(**overrides):
    values = {
        "s3_endpoint_url": "https://s3.amazonaws.com",
        "s3_access_key": "test-access-key",
        "s3_secret_key": "test-secret-key",
        "s3_bucket": BUCKET,
        "s3_region": "us-east-1",
    }
    values.update(overrides)
    return Settings(**values)


def _photo(client, headers, n):
    response = client.post(
        "/api/v1/media/upload",
        data={"message_type": "IMAGE"},
        files={"file": (f"photo{n}.jpg", b"\xff\xd8\xff" + bytes([n]) * 400, "image/jpeg")},
        headers=headers,
    )
    assert response.status_code == 200, response.text
    return response.json()["id"]


def _publish_with_five_photos(client, seller):
    ids = [_photo(client, seller, n) for n in range(5)]
    # Ce que l'application envoie : la couverture, puis les quatre autres.
    product = _publish(client, seller, image_media_id=ids[0], gallery_media_ids=ids[1:])
    return ids, product


def test_publication_avec_cinq_photos_sur_disque(client):
    seller, _ = _signup(client, "+22890700001")
    buyer, _ = _signup(client, "+22890700002")
    ids, product = _publish_with_five_photos(client, seller)
    assert product["image"]["id"] == ids[0]
    assert [g["id"] for g in product["gallery"]] == ids[1:]
    # Les acheteurs lisent chacune des cinq photos d'une annonce en ligne.
    for media_id in ids:
        assert client.get(f"/api/v1/media/{media_id}", headers=buyer).status_code == 200


def test_publication_avec_cinq_photos_sur_stockage_objet(client):
    settings = _s3_settings()
    patchers = [
        patch("app.services.media.object_storage.get_settings", return_value=settings),
        patch("app.core.config.get_settings", return_value=settings),
    ]
    with mock_aws():
        object_storage.reset_client_cache()
        for p in patchers:
            p.start()
        try:
            seller, _ = _signup(client, "+22890700011")
            buyer, _ = _signup(client, "+22890700012")
            ids, product = _publish_with_five_photos(client, seller)
            assert [product["image"]["id"]] + [g["id"] for g in product["gallery"]] == ids
            for n, media_id in enumerate(ids):
                got = client.get(f"/api/v1/media/{media_id}", headers=buyer)
                assert got.status_code == 200, got.text
                # L'octet reçu est l'octet déposé : aucune enveloppe de
                # découpage (aws-chunked) n'est restée dans l'objet.
                assert got.content == b"\xff\xd8\xff" + bytes([n]) * 400
        finally:
            for p in patchers:
                p.stop()
            object_storage.reset_client_cache()


def test_le_client_s3_ne_demande_pas_de_somme_de_controle_superflue():
    """SeaweedFS / MinIO anciens refusent le trailer CRC32 que boto3 >= 1.36
    ajoute par défaut : la photo d'une annonce n'arrivait pas à partir."""
    settings = _s3_settings(s3_endpoint_url="http://pokou-minio:80")
    with patch("app.services.media.object_storage.get_settings", return_value=settings):
        object_storage.reset_client_cache()
        try:
            config = object_storage._client().meta.config
            assert config.request_checksum_calculation == "when_required"
            assert config.response_checksum_validation == "when_required"
        finally:
            object_storage.reset_client_cache()


def test_candidats_a_l_achat_avec_l_extrait_du_dernier_message(client):
    seller, _ = _signup(client, "+22890700021")
    buyer, buyer_id = _signup(client, "+22890700022")
    product = _publish(client, seller)
    thread = client.post("/api/v1/assime/threads", json={"product_id": product["id"]}, headers=buyer).json()
    for body in ("Toujours disponible ?", "Je passe à 11 h"):
        client.post(f"/api/v1/assime/threads/{thread['id']}/messages", json={"body": body}, headers=buyer)
    items = client.get(f"/api/v1/marketplace/{product['id']}/buyer-candidates", headers=seller).json()["items"]
    assert items[0]["user_id"] == buyer_id
    assert items[0]["last_message"] == "Je passe à 11 h"


def test_une_alerte_ne_notifie_qu_une_fois_par_jour(client):
    seller, _ = _signup(client, "+22890700031")
    buyer, buyer_id = _signup(client, "+22890700032")
    client.post("/api/v1/marketplace/alerts", json={"query": "pagne"}, headers=buyer)
    with patch("app.api.v1.marketplace.assime.send_push") as push:
        _publish(client, seller, name="Pagne wax premier")
        _publish(client, seller, name="Pagne wax second")
        assert push.call_count == 1
        # Le lendemain, la suivante part.
        with TestingSessionLocal() as db:
            alert = db.query(MarketplaceAlert).filter_by(user_id=buyer_id).first()
            alert.last_notified_at = datetime.utcnow() - timedelta(days=1, minutes=1)
            db.commit()
        _publish(client, seller, name="Pagne wax troisième")
        assert push.call_count == 2
    with TestingSessionLocal() as db:
        # Les correspondances restent toutes comptées.
        assert db.query(MarketplaceAlert).filter_by(user_id=buyer_id).first().matches_count == 3


def test_rappel_d_expiration_a_trois_jours_une_fois_par_echeance(client):
    seller, seller_id = _signup(client, "+22890700041")
    soon = _publish(client, seller, name="Sac bientôt expiré")
    later = _publish(client, seller, name="Sac tout frais")
    with TestingSessionLocal() as db:
        db.query(MarketplaceProduct).filter_by(id=soon["id"]).update(
            {"expires_at": datetime.utcnow() + timedelta(days=2, hours=20)}
        )
        db.commit()
    with TestingSessionLocal() as db:
        assert send_due_expiry_reminders(db) == 1
        assert send_due_expiry_reminders(db) == 0  # pas de doublon
        rows = db.query(ServiceNotification).filter_by(user_id=seller_id, service="assime").all()
        assert [r.title for r in rows] == ["Sac bientôt expiré"]
        assert rows[0].route == "assime/mine"
    # Renouvelé, puis de nouveau proche de l'échéance : un nouveau rappel.
    assert client.post(f"/api/v1/marketplace/{soon['id']}/renew", headers=seller).status_code == 200
    with TestingSessionLocal() as db:
        db.query(MarketplaceProduct).filter_by(id=soon["id"]).update(
            {"expires_at": datetime.utcnow() + timedelta(days=2)}
        )
        db.commit()
        assert send_due_expiry_reminders(db) == 1
    assert later["id"] != soon["id"]
