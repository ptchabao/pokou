"""Google Maps (migration 0070) : cartes, itinéraires et lieux des courses.

Google est TOUJOURS simulé (transport httpx factice, jamais de réseau).
Couvert : la configuration (console d'abord, variable d'environnement en
repli, interrupteur), la session de tuiles (clé des tuiles seulement, repli
OSM si Google refuse), le tracé d'une course (coursier de la course et
client seulement, 404 pour les autres, rien hors course), ce qui part chez
Google (des coordonnées, jamais un nom ni un numéro, clé dans l'en-tête),
le repli en ligne droite (sans clé, erreur Google, plafond atteint), le
cache qui ne compte pas, les lieux (Google puis OpenStreetMap), la console
(clé masquée, champ vide conservé, audit sans valeur, droits, « Tester »)
et l'absence de la clé dans les journaux.
"""
import json
import logging
from datetime import datetime
from types import SimpleNamespace
from unittest.mock import patch

import httpx
import pytest
from fastapi import Response
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.api.v1.auth.auth import _issue_session
from app.core.database import Base, get_db
from app.main import app
from app.models import (
    AppModule, AuditLog, CourierProfile, GroceryOrder, GroceryStore, HonamOrder, LivraisonShipment, MapsUsage,
    Pharmacy, SystemSetting, User, UserRole,
)
from app.services.maps import config as maps_config
from app.services.maps import google
from tests.helpers import console_bearer

engine = create_engine("sqlite:///./test_pokou_google_maps.db", connect_args={"check_same_thread": False})
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)

SERVER_KEY = "AIzaSyServerKey0123456789abcdefSRV1"
TILES_KEY = "AIzaSyTilesKey0123456789abcdefTIL2"
PHARMACY = (6.1300, 1.2200)
HOME = (6.1580, 1.2340)
COURIER = (6.1400, 1.2250)
POLYLINE = "_p~iF~ps|U_ulLnnqC_mqNvxq`@"


def _db():
    db = Session()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client():
    Base.metadata.create_all(bind=engine)
    with Session() as db:
        db.add(SystemSetting(key="country.TG", value=json.dumps(
            {"modules": ["discussions", "honam", "honam_livraison", "grocery"]})))
        for slug in ("honam_livraison", "grocery"):
            db.add(AppModule(slug=slug, name=slug, tagline="t", description="d", icon="extension",
                             category="SERVICE", is_enabled=True))
        db.commit()
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _db
    google.reset_sessions()
    with patch("app.services.notifications.inbox.send_push"):
        yield TestClient(app)
    if previous is None:
        app.dependency_overrides.pop(get_db, None)
    else:
        app.dependency_overrides[get_db] = previous
    google._TRANSPORT = None
    google.reset_sessions()
    Base.metadata.drop_all(bind=engine)


@pytest.fixture(autouse=True)
def no_env_key(monkeypatch):
    """Aucune clé dans l'environnement, sauf si un test en pose une."""
    env = SimpleNamespace(google_maps_api_key="", google_maps_tiles_key="")
    monkeypatch.setattr(maps_config, "get_settings", lambda: env)
    return env


class FakeGoogle:
    """Google simulé : enregistre chaque requête, répond selon l'URL."""

    def __init__(self):
        self.requests: list[httpx.Request] = []
        self.fail: set[str] = set()

    def __call__(self, request: httpx.Request) -> httpx.Response:
        self.requests.append(request)
        url = str(request.url)
        for part in self.fail:
            if part in url:
                return httpx.Response(403, json={"error": {"status": "PERMISSION_DENIED",
                                                           "message": "API key not valid."}})
        if "createSession" in url:
            return httpx.Response(200, json={"session": "SESSION123", "expiry": str(int(datetime.utcnow().timestamp())
                                                                                     + 14 * 86400),
                                             "tileWidth": 512, "tileHeight": 512, "imageFormat": "png"})
        if "viewport" in url:
            return httpx.Response(200, json={"copyright": "Map data ©2026 Google", "maxZoomRects": []})
        if "computeRoutes" in url:
            return httpx.Response(200, json={"routes": [{"distanceMeters": 4321, "duration": "612s",
                                                         "polyline": {"encodedPolyline": POLYLINE}}]})
        if "places:autocomplete" in url:
            return httpx.Response(200, json={"suggestions": [{"placePrediction": {
                "placeId": "ChIJplaceBe123", "text": {"text": "Bè Kpota, Lomé, Togo"},
                "structuredFormat": {"mainText": {"text": "Bè Kpota"}, "secondaryText": {"text": "Lomé, Togo"}}}}]})
        if "/places/" in url:
            return httpx.Response(200, json={
                "id": "ChIJplaceBe123", "formattedAddress": "Bè Kpota, Lomé, Togo", "shortFormattedAddress": "Bè Kpota",
                "location": {"latitude": 6.131, "longitude": 1.229},
                "addressComponents": [{"longText": "Togo", "shortText": "TG", "types": ["country", "political"]}]})
        return httpx.Response(404, json={})

    def calls(self, part: str) -> list[httpx.Request]:
        return [r for r in self.requests if part in str(r.url)]


@pytest.fixture
def fake():
    stub = FakeGoogle()
    google._TRANSPORT = httpx.MockTransport(stub)
    return stub


_n = [0]


def _user(name="Afi Koffi", role=UserRole.USER):
    _n[0] += 1
    with Session() as db:
        u = User(phone=f"+2289072{_n[0]:04d}", full_name=name, role=role, is_active=True,
                 email=f"maps{_n[0]}@test.pokou")
        db.add(u)
        db.commit()
        if role != UserRole.USER:
            return console_bearer(Session, u.id), u.id
        access, _, _ = _issue_session(db, Response(), u)
        return {"Authorization": f"Bearer {access}"}, u.id


def _set(**values):
    with Session() as db:
        for key, value in values.items():
            row = db.query(SystemSetting).filter(SystemSetting.key == key).first()
            if row:
                row.value = value
            else:
                db.add(SystemSetting(key=key, value=value))
        db.commit()


def _keys(server=True, tiles=False):
    values = {}
    if server:
        values["google_maps_server_key"] = SERVER_KEY
    if tiles:
        values["google_maps_tiles_key"] = TILES_KEY
    _set(**values)


def _courier(uid, transport="MOTO"):
    with Session() as db:
        db.add(CourierProfile(user_id=uid, country="TG", status="MEMBER", transport=transport,
                              wallet_phone="+22890777777", available=True, validated_at=datetime.utcnow()))
        db.commit()


def _honam_ride(status="IN_DELIVERY", with_position=True):
    patient_h, patient_id = _user("Afi Patiente")
    courier_h, courier_id = _user("Kodjo Coursier")
    _courier(courier_id)
    with Session() as db:
        pharmacy = Pharmacy(country="TG", name="Pharmacie du Bè", address="Bè", phone="+22822000000",
                            latitude=PHARMACY[0], longitude=PHARMACY[1])
        db.add(pharmacy)
        db.flush()
        order = HonamOrder(patient_id=patient_id, pharmacy_id=pharmacy.id, delivery_address="Hédzranawoé",
                           delivery_latitude=HOME[0], delivery_longitude=HOME[1], status=status,
                           courier_id=courier_id)
        if with_position:
            order.courier_latitude, order.courier_longitude = COURIER
            order.courier_location_at = datetime.utcnow()
        db.add(order)
        db.commit()
        return order.id, (patient_h, patient_id), (courier_h, courier_id)


def _route(client, headers, kind, ride_id, origin=None):
    body = {"kind": kind, "id": ride_id}
    if origin:
        body["origin"] = {"lat": origin[0], "lng": origin[1]}
    return client.post("/api/v1/maps/route", json=body, headers=headers)


# ── Configuration de la carte ────────────────────────────────────────────


def test_config_without_key_keeps_openstreetmap(client, fake):
    headers, _ = _user()
    data = client.get("/api/v1/maps/config", headers=headers).json()
    assert data == {"google": False, "routes": False, "places": False, "tiles": None, "provider": "osm"}
    assert fake.requests == []


def test_env_key_is_the_fallback_and_switch_turns_it_off(client, fake, no_env_key):
    headers, _ = _user()
    no_env_key.google_maps_api_key = SERVER_KEY
    assert client.get("/api/v1/maps/config", headers=headers).json()["google"] is True
    assert maps_config.load().sources["server_key"] == "env"
    _set(google_maps_enabled="0")
    assert client.get("/api/v1/maps/config", headers=headers).json()["google"] is False


def test_server_key_only_gives_routes_but_osm_tiles(client, fake):
    headers, _ = _user()
    _keys(server=True, tiles=False)
    data = client.get("/api/v1/maps/config", headers=headers).json()
    assert data["google"] is True and data["tiles"] is None and data["provider"] == "osm"
    # La clé serveur ne part jamais vers l'appli.
    assert SERVER_KEY not in json.dumps(data)


def test_tiles_key_gives_google_session_with_app_headers(client, fake):
    headers, _ = _user()
    _keys(server=True, tiles=True)
    _set(google_maps_android_cert="AB:CD:EF:01:23:45:67:89:AB:CD:EF:01:23:45:67:89:AB:CD:EF:01")
    data = client.get("/api/v1/maps/config?platform=android", headers=headers).json()
    tiles = data["tiles"]
    assert data["provider"] == "google"
    assert tiles["session"] == "SESSION123" and tiles["key"] == TILES_KEY
    assert tiles["url_template"].startswith("https://tile.googleapis.com/v1/2dtiles/{z}/{x}/{y}")
    assert tiles["headers"]["X-Android-Package"] == "com.pokou.pokou"
    assert tiles["headers"]["X-Android-Cert"].startswith("AB:CD")
    assert SERVER_KEY not in json.dumps(data)
    session_call = fake.calls("createSession")[0]
    assert json.loads(session_call.content)["mapType"] == "roadmap"
    assert session_call.headers["X-Goog-Api-Key"] == TILES_KEY
    assert "key=" not in str(session_call.url)
    # La session est réutilisée : un seul createSession pour deux appareils.
    client.get("/api/v1/maps/config?platform=ios", headers=headers)
    assert len(fake.calls("createSession")) == 1


def test_tile_session_refused_falls_back_to_osm(client, fake):
    headers, _ = _user()
    _keys(server=True, tiles=True)
    fake.fail.add("createSession")
    data = client.get("/api/v1/maps/config", headers=headers).json()
    assert data["tiles"] is None and data["provider"] == "osm" and data["google"] is True


# ── Tracé d'une course ───────────────────────────────────────────────────


def test_courier_gets_google_route_with_only_coordinates(client, fake):
    _keys()
    order_id, _, (courier_h, _) = _honam_ride(status="READY")
    data = _route(client, courier_h, "honam", order_id, origin=(6.1401, 1.2251)).json()
    assert data["provider"] == "google" and data["polyline"] == POLYLINE
    assert data["distance_m"] == 4321 and data["duration_s"] == 612
    assert data["role"] == "courier"
    # Avant le retrait : la pharmacie d'abord, puis la patiente.
    assert [s["kind"] for s in data["stops"]] == ["courier", "pickup", "dropoff"]
    assert data["next"]["kind"] == "pickup"
    call = fake.calls("computeRoutes")[0]
    body = json.loads(call.content)
    assert call.headers["X-Goog-Api-Key"] == SERVER_KEY and "key=" not in str(call.url)
    assert body["origin"]["location"]["latLng"] == {"latitude": 6.1401, "longitude": 1.2251}
    assert body["intermediates"][0]["location"]["latLng"]["latitude"] == PHARMACY[0]
    assert body["travelMode"] == "DRIVE" and body["routingPreference"] == "TRAFFIC_UNAWARE"
    sent = call.content.decode()
    for private in ("Afi", "Kodjo", "+228", "Hédzranawoé", "Pharmacie du Bè"):
        assert private not in sent


def test_two_wheeler_switch_and_bike(client, fake):
    _keys()
    _set(google_maps_two_wheeler="1")
    order_id, _, (courier_h, _) = _honam_ride()
    _route(client, courier_h, "honam", order_id, origin=COURIER)
    assert json.loads(fake.calls("computeRoutes")[0].content)["travelMode"] == "TWO_WHEELER"
    assert google.travel_mode("VELO", True) == "BICYCLE"
    assert google.travel_mode("PIED", False) == "WALK"
    assert google.travel_mode("MOTO", False) == "DRIVE"


def test_patient_gets_route_from_courier_to_home(client, fake):
    _keys()
    order_id, (patient_h, _), _ = _honam_ride(status="IN_DELIVERY")
    # L'origine donnée par un client est ignorée : c'est la position du coursier.
    data = _route(client, patient_h, "honam", order_id, origin=(0.0, 0.0)).json()
    assert data["role"] == "client" and data["provider"] == "google"
    assert data["path"] == [list(COURIER), list(HOME)]
    assert data["next"] is None


def test_stranger_and_finished_ride_get_404(client, fake):
    _keys()
    order_id, _, _ = _honam_ride()
    other_h, _ = _user("Inconnu")
    assert _route(client, other_h, "honam", order_id).status_code == 404
    delivered_id, (patient_h, _), (courier_h, _) = _honam_ride(status="DELIVERED")
    assert _route(client, courier_h, "honam", delivered_id).status_code == 404
    assert _route(client, patient_h, "honam", delivered_id).status_code == 404
    assert fake.calls("computeRoutes") == []


def test_minor_is_refused(client, fake):
    from datetime import date

    order_id, (patient_h, patient_id), _ = _honam_ride()
    with Session() as db:
        db.get(User, patient_id).birth_date = date.today().replace(year=date.today().year - 15)
        db.commit()
    assert _route(client, patient_h, "honam", order_id).status_code == 403


def test_without_key_straight_line_with_distance(client, fake):
    order_id, (patient_h, _), _ = _honam_ride()
    data = _route(client, patient_h, "honam", order_id).json()
    assert data["provider"] == "straight" and data["reason"] == "disabled"
    assert data["polyline"] is None and data["path"] == [list(COURIER), list(HOME)]
    assert data["distance_m"] > 1000 and data["duration_s"] > 0
    assert fake.requests == []


def test_google_error_falls_back_to_straight(client, fake):
    _keys()
    fake.fail.add("computeRoutes")
    order_id, (patient_h, _), _ = _honam_ride()
    data = _route(client, patient_h, "honam", order_id).json()
    assert data["provider"] == "straight" and data["reason"] == "error"


def test_daily_cap_per_user_and_cache_does_not_count(client, fake):
    _keys()
    _set(google_maps_routes_per_user="1")
    order_id, _, (courier_h, courier_id) = _honam_ride()
    first = _route(client, courier_h, "honam", order_id, origin=COURIER).json()
    assert first["provider"] == "google"
    # Quelques mètres plus loin : même tracé en cache, ni appel ni compteur.
    again = _route(client, courier_h, "honam", order_id, origin=(COURIER[0] + 0.0001, COURIER[1])).json()
    assert again["provider"] == "google" and len(fake.calls("computeRoutes")) == 1
    moved = _route(client, courier_h, "honam", order_id, origin=(6.1450, 1.2300)).json()
    assert moved["provider"] == "straight" and moved["reason"] == "cap"
    assert len(fake.calls("computeRoutes")) == 1
    with Session() as db:
        rows = {(r.user_id, r.kind): r.count for r in db.query(MapsUsage).all()}
    assert rows == {(0, "route"): 1, (courier_id, "route"): 1}


def test_daily_total_cap(client, fake):
    _keys()
    _set(google_maps_routes_per_day="0")
    order_id, (patient_h, _), _ = _honam_ride()
    assert _route(client, patient_h, "honam", order_id).json()["reason"] == "cap"
    assert fake.requests == []


# ── Honam Livraison et Grocery ───────────────────────────────────────────


def _shipment(status="PICKED_UP"):
    sender_h, sender_id = _user("Ama Expéditrice")
    recipient_h, recipient_id = _user("Yao Destinataire")
    courier_h, courier_id = _user("Kossi Coursier")
    _courier(courier_id, transport="VELO")
    with Session() as db:
        s = LivraisonShipment(country="TG", sender_id=sender_id, payer_id=sender_id, recipient_id=recipient_id,
                              courier_id=courier_id, pickup_address="Bè", status=status,
                              pickup_latitude=PHARMACY[0], pickup_longitude=PHARMACY[1],
                              dropoff_latitude=HOME[0], dropoff_longitude=HOME[1],
                              courier_latitude=COURIER[0], courier_longitude=COURIER[1],
                              courier_location_at=datetime.utcnow())
        db.add(s)
        db.commit()
        return s.id, sender_h, recipient_h, courier_h


def test_livraison_sender_never_sees_recipient_address(client, fake):
    _keys()
    sid, sender_h, recipient_h, courier_h = _shipment("PICKED_UP")
    sender = _route(client, sender_h, "livraison", sid).json()
    assert [s["kind"] for s in sender["stops"]] == ["courier"] and sender["provider"] == "none"
    assert str(HOME[0]) not in json.dumps(sender)
    recipient = _route(client, recipient_h, "livraison", sid).json()
    assert recipient["path"] == [list(COURIER), list(HOME)] and recipient["provider"] == "google"
    courier = _route(client, courier_h, "livraison", sid, origin=COURIER).json()
    assert courier["next"]["kind"] == "dropoff"
    assert json.loads(fake.calls("computeRoutes")[-1].content)["travelMode"] == "BICYCLE"


def test_livraison_recipient_before_pickup_sees_no_pickup(client, fake):
    sid, sender_h, recipient_h, _ = _shipment("ASSIGNED")
    recipient = _route(client, recipient_h, "livraison", sid).json()
    assert {s["kind"] for s in recipient["stops"]} == {"courier", "dropoff"} and recipient["path"] == []
    sender = _route(client, sender_h, "livraison", sid).json()
    assert sender["path"] == [list(COURIER), list(PHARMACY)]


def test_livraison_closed_module_is_404(client, fake):
    sid, _, recipient_h, _ = _shipment()
    with Session() as db:
        db.query(AppModule).filter(AppModule.slug == "honam_livraison").update({"is_enabled": False})
        db.commit()
    assert _route(client, recipient_h, "livraison", sid).status_code == 404


def _grocery(status="IN_DELIVERY"):
    owner_h, owner_id = _user("Magasin")
    client_h, client_id = _user("Akosua Cliente")
    courier_h, courier_id = _user("Edem Coursier")
    _courier(courier_id)
    with Session() as db:
        store = GroceryStore(owner_id=owner_id, name="Épicerie", country="TG", city="Lomé", address="Bè",
                             latitude=PHARMACY[0], longitude=PHARMACY[1], free_until=datetime(2027, 6, 1).date())
        db.add(store)
        db.flush()
        order = GroceryOrder(client_id=client_id, store_id=store.id, delivery_address="Hédzranawoé",
                             delivery_latitude=HOME[0], delivery_longitude=HOME[1], status=status,
                             courier_id=courier_id)
        db.add(order)
        db.commit()
        return order.id, client_h, courier_h, client_id


def test_grocery_courier_route_and_ride_fields(client, fake):
    _keys()
    oid, client_h, courier_h, client_id = _grocery()
    data = _route(client, courier_h, "grocery", oid, origin=COURIER).json()
    assert data["provider"] == "google" and data["next"]["kind"] == "dropoff"
    rides = client.get("/api/v1/grocery/courier/rides", headers=courier_h).json()
    mine = rides["mine"][0]
    assert mine["delivery_latitude"] == HOME[0] and mine["contact_user_id"] == client_id
    # Le client : son adresse seulement (pas de suivi Grocery).
    assert _route(client, client_h, "grocery", oid).json()["provider"] == "none"


def test_grocery_delivered_hides_position(client, fake):
    oid, _, courier_h, _ = _grocery(status="DELIVERED")
    mine = client.get("/api/v1/grocery/courier/rides", headers=courier_h).json()["mine"][0]
    assert mine["delivery_latitude"] is None and mine["contact_user_id"] is None
    assert _route(client, courier_h, "grocery", oid).status_code == 404


# ── Lieux ────────────────────────────────────────────────────────────────


def test_places_google_autocomplete_then_details(client, fake):
    _keys()
    headers, _ = _user()
    data = client.get("/api/v1/maps/places/autocomplete?q=Bè%20Kpo&session=abcdefgh123",
                      headers=headers).json()
    assert data["provider"] == "google"
    assert data["items"][0] == {"place_id": "ChIJplaceBe123", "label": "Bè Kpota", "secondary": "Lomé, Togo",
                                "text": "Bè Kpota, Lomé, Togo"}
    body = json.loads(fake.calls("places:autocomplete")[0].content)
    assert body["sessionToken"] == "abcdefgh123" and body["includedRegionCodes"] == ["tg"]
    place = client.get("/api/v1/maps/places/ChIJplaceBe123?session=abcdefgh123", headers=headers).json()
    assert place["lat"] == 6.131 and place["country_code"] == "TG"
    details = fake.calls("/places/ChIJ")[0]
    assert details.headers["X-Goog-FieldMask"] == google.PLACE_FIELD_MASK
    assert "displayName" not in google.PLACE_FIELD_MASK  # champ Pro : jamais demandé


def test_places_without_key_use_openstreetmap(client, fake):
    headers, _ = _user()

    async def fake_search(query, country, lang="fr"):
        return [{"label": "Bè", "display": "Bè, Lomé", "lat": 6.13, "lng": 1.22, "country_code": "TG"}]

    with patch("app.api.v1.config.geo.search", fake_search):
        data = client.get("/api/v1/maps/places/autocomplete?q=Bè%20centre", headers=headers).json()
    assert data["provider"] == "osm" and data["items"][0]["lat"] == 6.13
    assert fake.requests == []
    assert client.get("/api/v1/maps/places/ChIJplaceBe123", headers=headers).status_code == 404


def test_places_details_cap(client, fake):
    _keys()
    _set(google_maps_places_per_user="0")
    headers, _ = _user()
    assert client.get("/api/v1/maps/places/ChIJplaceBe123", headers=headers).status_code == 429


# ── Console ──────────────────────────────────────────────────────────────


def test_console_masks_keeps_empty_and_audits_without_value(client, fake):
    admin_h, _ = _user("Admin", role=UserRole.ADMIN)
    empty = client.get("/api/v1/admin/maps/settings", headers=admin_h).json()
    assert empty["active"] is False and empty["fields"]["server_key"]["configured"] is False
    r = client.put("/api/v1/admin/maps/settings", headers=admin_h,
                   json={"server_key": SERVER_KEY, "tiles_key": TILES_KEY, "routes_per_user": 50, "enabled": True})
    assert r.status_code == 200, r.text
    data = r.json()
    assert data["fields"]["server_key"]["last4"] == "••••SRV1"
    assert data["fields"]["tiles_key"]["source"] == "console"
    assert data["limits"]["routes_per_user"] == 50 and data["tiles_active"] is True
    assert SERVER_KEY not in r.text and TILES_KEY not in r.text
    # Champ vide : la clé est conservée.
    r = client.put("/api/v1/admin/maps/settings", headers=admin_h, json={"server_key": "", "two_wheeler": True})
    assert r.json()["fields"]["server_key"]["last4"] == "••••SRV1" and r.json()["two_wheeler"] is True
    with Session() as db:
        logs = db.query(AuditLog).filter(AuditLog.action == "google_maps_settings_update").all()
        assert len(logs) == 2
        assert logs[0].changes["replaced"] == ["server_key", "tiles_key"]
        dumped = json.dumps([log.changes for log in logs])
        assert SERVER_KEY not in dumped and TILES_KEY not in dumped
    # Effacer la clé de la console : retour à l'environnement (vide ici).
    r = client.put("/api/v1/admin/maps/settings", headers=admin_h, json={"clear": ["tiles_key"]})
    assert r.json()["fields"]["tiles_key"]["configured"] is False


def test_console_rejects_bad_key_and_cert(client, fake):
    admin_h, _ = _user("Admin", role=UserRole.ADMIN)
    assert client.put("/api/v1/admin/maps/settings", headers=admin_h,
                      json={"server_key": "trop court"}).status_code == 422
    assert client.put("/api/v1/admin/maps/settings", headers=admin_h,
                      json={"android_cert": "pas-une-empreinte"}).status_code == 422


def test_console_permission(client, fake):
    support_h, _ = _user("Support", role=UserRole.SUPPORT)
    assert client.get("/api/v1/admin/maps/settings", headers=support_h).status_code == 403
    assert client.post("/api/v1/admin/maps/test", headers=support_h).status_code == 403
    user_h, _ = _user()
    assert client.get("/api/v1/admin/maps/settings", headers=user_h).status_code in (401, 403)


def test_console_test_button(client, fake):
    admin_h, _ = _user("Admin", role=UserRole.ADMIN)
    none = client.post("/api/v1/admin/maps/test", headers=admin_h).json()
    assert none["ok"] is False and fake.requests == []
    _keys(server=True, tiles=True)
    data = client.post("/api/v1/admin/maps/test", headers=admin_h).json()
    assert data["ok"] is True and data["routes"]["distance_m"] == 4321
    assert "©2026 Google" in data["tiles"]["copyright"]
    fake.fail.add("computeRoutes")
    google.reset_sessions()
    bad = client.post("/api/v1/admin/maps/test", headers=admin_h)
    assert bad.status_code == 200 and bad.json()["routes"]["ok"] is False
    assert "PERMISSION_DENIED" in bad.json()["routes"]["message"]
    with Session() as db:
        assert db.query(AuditLog).filter(AuditLog.action == "google_maps_test").count() == 3


def test_keys_never_in_logs(client, fake, caplog):
    _keys(server=True, tiles=True)
    caplog.set_level(logging.DEBUG)
    headers, _ = _user()
    order_id, (patient_h, _), _ = _honam_ride()
    client.get("/api/v1/maps/config", headers=headers)
    _route(client, patient_h, "honam", order_id)
    fake.fail.add("computeRoutes")
    google.reset_sessions()
    _route(client, patient_h, "honam", order_id)
    assert SERVER_KEY not in caplog.text and TILES_KEY not in caplog.text
    assert SERVER_KEY not in repr(maps_config.load())


def test_maps_manage_is_given_to_admins():
    from app.core.permissions import ALL, ROLE_PERMISSIONS

    assert "maps.manage" in ALL
    assert "maps.manage" in ROLE_PERMISSIONS[UserRole.ADMIN]
    assert "maps.manage" not in ROLE_PERMISSIONS[UserRole.SUPPORT]
