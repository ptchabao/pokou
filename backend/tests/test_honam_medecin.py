"""Honam Médecin — rendez-vous (cahier v4.0, section 11.13 ; maquette du
28 déc., section 35).

Ce que ces tests tiennent :
- l'interrupteur : module fermé (par défaut) → tout est 404 et rien n'est
  annoncé ; Europe → 404 (HDS) ; mineur → 403 ;
- MED-01 / AC-MED-01 : un créneau réservé disparaît aussitôt, un second
  patient ne peut pas l'obtenir ; à moins de 2 h, plus de déplacement ni
  d'annulation (MED-02) ;
- MED-03 / MED-05 : le cabinet voit un nom et un numéro masqué, aucun motif ;
  la console ne voit aucun patient ;
- MED-04 : l'espace médecin n'existe que pour un compte ouvert par la
  console, carte de l'Ordre vue ;
- l'abonnement : 3 mois offerts, état sans prix dans l'appli, prolongé à la
  confirmation du paiement ;
- les rappels (la veille, 2 h avant), une fois chacun, sans nom de médecin.
"""
from datetime import date, datetime, timedelta
from itertools import count
from types import SimpleNamespace
from unittest.mock import patch

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models import (
    AppModule, AuditLog, MedecinAppointment, MedecinDoctor, ServiceNotification, User, UserRole,
)
from app.services.medecin import jobs, rules
from tests.helpers import bearer_for_email

engine = create_engine("sqlite:///./test_honam_medecin.db", connect_args={"check_same_thread": False})
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client():
    Base.metadata.drop_all(bind=engine)
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = override_get_db
    yield TestClient(app)
    if previous is not None:
        app.dependency_overrides[get_db] = previous
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)


_n = count(1)


def _person(phone=None, *, name="Afi Kossi", role=UserRole.USER, birth=None):
    n = next(_n)
    email = f"p{n}@example.com"
    with TestingSessionLocal() as db:
        user = User(phone=phone or f"+2289071{n:04d}", email=email, full_name=name, role=role,
                    is_active=True, birth_date=birth)
        db.add(user)
        db.commit()
        uid = user.id
    return bearer_for_email(TestingSessionLocal, email), uid


def _module(enabled=True):
    with TestingSessionLocal() as db:
        db.add(AppModule(slug="honam_medecin", name="Honam Médecin", tagline="…", description="…",
                         category="SERVICE", is_enabled=enabled))
        db.commit()


def _admin(role=UserRole.ADMIN):
    headers, _ = _person(name="Équipe", role=role)
    return headers


def _open_doctor(client, admin, phone="+22890990001", **extra):
    body = {
        "phone": phone, "display_name": "Dr Sélom Agbéko", "specialty": "GENERALIST",
        "ordre_number": "TG-MED-04127", "ordre_card_seen": True, "commercial_name": "Kossi",
        "cabinet_name": "Cabinet de Bè-Klikamé", "address": "Rue des Cocotiers", "quarter": "Bè-Klikamé",
        "city": "Lomé", "country": "TG", "latitude": 6.13, "longitude": 1.22, "consultation_price": 10000,
        **extra,
    }
    return client.post("/api/v1/admin/medecin/doctors", json=body, headers=admin)


def _doctor_with_account(client):
    _module()
    doctor_headers, doctor_uid = _person("+22890990001", name="Sélom Agbéko")
    response = _open_doctor(client, _admin())
    assert response.status_code == 201, response.text
    return doctor_headers, response.json()["id"]


def _consent(client, headers):
    assert client.post("/api/v1/medecin/consent", json={"accept": True}, headers=headers).status_code == 200


def _first_free_slot(client, headers, doctor_id):
    page = client.get(f"/api/v1/medecin/doctors/{doctor_id}?days=14", headers=headers).json()
    for day in page["days"]:
        if day["slots"]:
            return f"{day['date']}T{day['slots'][0]}"
    raise AssertionError("aucun créneau libre")


# ── Interrupteur, pays, âge ──────────────────────────────────────────────


def test_module_ferme_par_defaut_tout_est_invisible(client):
    _module(enabled=False)
    headers, _ = _person()
    assert client.get("/api/v1/medecin/status", headers=headers).status_code == 404
    assert client.get("/api/v1/medecin/doctors", headers=headers).status_code == 404
    assert client.get("/api/v1/medecin/doctor/me", headers=headers).status_code == 404
    assert client.get("/api/v1/config/services", headers=headers).json() == {"open": []}


def test_sans_ligne_de_module_le_service_est_ferme(client):
    headers, _ = _person()
    assert client.get("/api/v1/medecin/status", headers=headers).status_code == 404
    assert "honam_medecin" not in client.get("/api/v1/config/services", headers=headers).json()["open"]


def test_module_ouvert_dans_tous_les_pays_sans_agenda_en_europe(client):
    """Depuis le 30 déc. 2026, le service s'ouvre aux patients de tous les
    pays ; les agendas restent hors d'Europe (hébergement HDS)."""
    _module()
    togo, _ = _person("+22890001111")
    france, _ = _person("+33612345678")
    for headers in (togo, france):
        assert client.get("/api/v1/medecin/status", headers=headers).status_code == 200
        assert "honam_medecin" in client.get("/api/v1/config/services", headers=headers).json()["open"]
    from app.services.modules.service_switch import MEDECIN_COUNTRIES

    assert "TG" in MEDECIN_COUNTRIES and "NG" in MEDECIN_COUNTRIES
    assert "FR" not in MEDECIN_COUNTRIES and "DE" not in MEDECIN_COUNTRIES


def test_la_galerie_des_modules_ne_montre_pas_le_service(client):
    _module()
    headers, _ = _person()
    catalogue = client.get("/api/v1/modules", headers=headers).json()
    assert catalogue == {"mine": [], "recommended": [], "popular": []}
    assert client.post("/api/v1/modules/honam_medecin/activate", headers=headers).status_code == 404


def test_un_mineur_est_refuse(client):
    _module()
    headers, _ = _person(birth=date.today().replace(year=date.today().year - 15))
    response = client.get("/api/v1/medecin/status", headers=headers)
    assert response.status_code == 403
    assert response.json()["detail"]["code"] == "age_restricted"


# ── Ouverture par la console (MED-04) ───────────────────────────────────


def test_ouverture_exige_la_carte_de_l_ordre_et_l_afrique(client):
    _module()
    _person("+22890990001")
    _person("+33699999999")
    admin = _admin()
    assert _open_doctor(client, admin, ordre_card_seen=False).status_code == 422
    assert _open_doctor(client, admin, phone="+33699999999", country="FR").status_code == 422
    assert _open_doctor(client, admin, phone="+22890999999").status_code == 404  # pas de compte Pokou
    created = _open_doctor(client, admin)
    assert created.status_code == 201
    assert created.json()["subscription_state"] == "OFFERED"
    assert _open_doctor(client, admin).status_code == 409
    with TestingSessionLocal() as db:
        doctor = db.get(MedecinDoctor, created.json()["id"])
        # 3 mois offerts (CGV C10).
        assert 89 <= (doctor.trial_until - doctor.created_at).days <= 92
        assert db.query(AuditLog).filter(AuditLog.action == "medecin_doctor_activate").count() == 1


def test_espace_medecin_seulement_pour_un_compte_ouvert(client):
    doctor_headers, _ = _doctor_with_account(client)
    patient, _ = _person()
    assert client.get("/api/v1/medecin/doctor/me", headers=patient).status_code == 404
    assert client.get("/api/v1/medecin/status", headers=patient).json()["is_doctor"] is False
    me = client.get("/api/v1/medecin/doctor/me", headers=doctor_headers)
    assert me.status_code == 200
    body = me.json()
    assert body["ordre_number"] == "TG-MED-04127"
    # L'état de l'abonnement, jamais un prix.
    assert body["subscription"]["state"] == "OFFERED"
    assert "price" not in str(body["subscription"]).lower()
    assert "10000" not in str(body["subscription"])


def test_un_support_voit_mais_n_ouvre_pas(client):
    _module()
    _person("+22890990001")
    support = _admin(UserRole.SUPPORT)
    assert client.get("/api/v1/admin/medecin/doctors", headers=support).status_code == 200
    assert _open_doctor(client, support).status_code == 403
    patient, _ = _person()
    assert client.get("/api/v1/admin/medecin/doctors", headers=patient).status_code == 403


def test_desactiver_retire_la_fiche_et_previent_les_patients(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, patient_id = _person()
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    assert client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                       headers=patient).status_code == 201
    admin = _admin()
    response = client.post(f"/api/v1/admin/medecin/doctors/{doctor_id}/deactivate",
                           json={"reason": "Carte de l'Ordre expirée"}, headers=admin)
    assert response.status_code == 200
    assert response.json()["cancelled_appointments"] == 1
    assert client.get("/api/v1/medecin/doctors", headers=patient).json()["items"] == []
    assert client.get("/api/v1/medecin/doctor/me", headers=doctor_headers).status_code == 404
    with TestingSessionLocal() as db:
        notes = db.query(ServiceNotification).filter(ServiceNotification.user_id == patient_id).all()
        assert any("annulé" in n.body for n in notes)
        assert all("Agbéko" not in n.body for n in notes)


# ── Réservation (MED-01, AC-MED-01) ─────────────────────────────────────


def test_consentement_exprès_avant_la_premiere_reservation(client):
    _, doctor_id = _doctor_with_account(client)
    patient, _ = _person()
    slot = _first_free_slot(client, patient, doctor_id)
    response = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                           headers=patient)
    assert response.status_code == 403
    assert response.json()["detail"]["code"] == "consent_required"
    _consent(client, patient)
    assert client.get("/api/v1/medecin/status", headers=patient).json()["consent"] is True
    assert client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                       headers=patient).status_code == 201
    client.delete("/api/v1/medecin/consent", headers=patient)
    assert client.get("/api/v1/medecin/status", headers=patient).json()["consent"] is False


def test_un_creneau_reserve_disparait_pour_les_autres(client):
    _, doctor_id = _doctor_with_account(client)
    ama, _ = _person(name="Ama")
    kofi, _ = _person(name="Kofi")
    _consent(client, ama)
    _consent(client, kofi)
    slot = _first_free_slot(client, ama, doctor_id)
    booked = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                         headers=ama)
    assert booked.status_code == 201
    assert booked.json()["status"] == "BOOKED"
    # Sans validation du médecin, et le créneau n'est plus proposé.
    assert _first_free_slot(client, kofi, doctor_id) != slot
    again = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                        headers=kofi)
    assert again.status_code == 409


def test_recherche_par_specialite_ville_et_distance(client):
    _, doctor_id = _doctor_with_account(client)
    admin = _admin()
    _person("+22890990002")
    _open_doctor(client, admin, phone="+22890990002", display_name="Dr Enyonam Dossou", specialty="PEDIATRICIAN",
                 latitude=6.20, longitude=1.20, ordre_number="TG-MED-1")
    patient, _ = _person()
    items = client.get("/api/v1/medecin/doctors?lat=6.13&lng=1.22", headers=patient).json()["items"]
    assert [i["name"] for i in items] == ["Dr Sélom Agbéko", "Dr Enyonam Dossou"]
    assert items[0]["distance_km"] is not None and len(items[0]["next_slots"]) == 3
    assert items[0]["consultation_price"] == 10000
    pediatres = client.get("/api/v1/medecin/doctors?specialty=PEDIATRICIAN", headers=patient).json()["items"]
    assert [i["name"] for i in pediatres] == ["Dr Enyonam Dossou"]
    assert client.get("/api/v1/medecin/doctors?q=pediatre", headers=patient).json()["items"][0]["name"] == "Dr Enyonam Dossou"
    assert client.get("/api/v1/medecin/doctors?city=Kara", headers=patient).json()["items"] == []


def test_deplacer_et_annuler_jusqu_a_2_h_avant(client):
    _, doctor_id = _doctor_with_account(client)
    patient, _ = _person()
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    appointment = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                              headers=patient).json()
    other = _first_free_slot(client, patient, doctor_id)
    moved = client.post(f"/api/v1/medecin/appointments/{appointment['id']}/move", json={"starts_at": other},
                        headers=patient)
    assert moved.status_code == 200
    assert f"{moved.json()['date']}T{moved.json()['time']}" == other
    # À moins de 2 h : ni déplacement ni annulation.
    with TestingSessionLocal() as db:
        row = db.get(MedecinAppointment, appointment["id"])
        row.starts_at = datetime.utcnow() + timedelta(minutes=90)
        row.ends_at = row.starts_at + timedelta(minutes=30)
        db.commit()
    late = client.post(f"/api/v1/medecin/appointments/{appointment['id']}/cancel", headers=patient)
    assert late.status_code == 409
    assert late.json()["detail"]["code"] == "too_late"
    assert client.post(f"/api/v1/medecin/appointments/{appointment['id']}/move", json={"starts_at": slot},
                       headers=patient).status_code == 409
    listing = client.get("/api/v1/medecin/appointments", headers=patient).json()
    assert listing["upcoming"][0]["can_change"] is False


def test_annuler_libere_le_creneau_et_previent_le_medecin(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, _ = _person()
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    appointment = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                              headers=patient).json()
    assert client.post(f"/api/v1/medecin/appointments/{appointment['id']}/cancel", headers=patient).status_code == 200
    assert _first_free_slot(client, patient, doctor_id) == slot
    with TestingSessionLocal() as db:
        doctor = db.get(MedecinDoctor, doctor_id)
        bodies = [n.body for n in db.query(ServiceNotification).filter(ServiceNotification.user_id == doctor.user_id)]
    assert any("Nouveau rendez-vous" in b for b in bodies) and any("annulé" in b for b in bodies)


def test_un_autre_patient_ne_touche_pas_mon_rendez_vous(client):
    _, doctor_id = _doctor_with_account(client)
    ama, _ = _person()
    kofi, _ = _person()
    _consent(client, ama)
    slot = _first_free_slot(client, ama, doctor_id)
    appointment = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                              headers=ama).json()
    assert client.post(f"/api/v1/medecin/appointments/{appointment['id']}/cancel", headers=kofi).status_code == 404


# ── Ce que voit le cabinet (MED-03, MED-05) ─────────────────────────────


def test_le_cabinet_voit_un_nom_et_un_numero_masque_sans_motif(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, patient_id = _person("+22890123434", name="Afi Kossi")
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    booked = client.post("/api/v1/medecin/appointments",
                         json={"doctor_id": doctor_id, "starts_at": slot, "for_relative": True, "relative_name": "Yawa"},
                         headers=patient).json()
    detail = client.get(f"/api/v1/medecin/doctor/appointments/{booked['id']}", headers=doctor_headers).json()
    assert detail["name"] == "Yawa"
    assert detail["phone"].endswith("34") and "90123434" not in detail["phone"]
    assert detail["first_visit"] is True
    assert detail["patient_user_id"] == patient_id
    assert not {"reason", "motif", "note", "diagnosis"} & set(detail)
    # Ouvert : il n'est plus « nouveau ».
    day = client.get(f"/api/v1/medecin/doctor/agenda?date={slot[:10]}", headers=doctor_headers).json()
    assert day["appointments"] == 1 and day["new_online"] == 0


def test_la_console_ne_voit_aucun_patient(client):
    _, doctor_id = _doctor_with_account(client)
    patient, _ = _person(name="Afi Kossi")
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot}, headers=patient)
    listing = client.get("/api/v1/admin/medecin/appointments", headers=_admin()).json()
    assert listing["total"] == 1
    row = listing["items"][0]
    assert row["doctor"] == "Dr Sélom Agbéko"
    assert "Afi" not in str(row) and "patient" not in str(row)


# ── Agenda du médecin ───────────────────────────────────────────────────


def test_horaires_rendez_vous_par_telephone_et_moments_bloques(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    hours = {**rules.DEFAULT_HOURS, "SAT": [], "SUN": []}
    saved = client.put("/api/v1/medecin/doctor/hours", headers=doctor_headers,
                       json={"weekly_hours": hours, "slot_minutes": 20, "booking_cutoff_minutes": 120})
    assert saved.status_code == 200 and saved.json()["onboarded"] is True
    bad = client.put("/api/v1/medecin/doctor/hours", headers=doctor_headers,
                     json={"weekly_hours": {"MON": [["12:00", "08:00"]]}, "slot_minutes": 20, "booking_cutoff_minutes": 120})
    assert bad.status_code == 422
    # Un jour ouvré dans une semaine.
    day = date.today() + timedelta(days=7)
    while day.weekday() >= 5:
        day += timedelta(days=1)
    phone = client.post("/api/v1/medecin/doctor/appointments", headers=doctor_headers,
                        json={"starts_at": f"{day}T09:00", "name": "Kossi M.", "phone": "90 00 00 00"})
    assert phone.status_code == 201 and phone.json()["source"] == "PHONE"
    assert client.post("/api/v1/medecin/doctor/appointments", headers=doctor_headers,
                       json={"starts_at": f"{day}T09:10", "name": "Autre"}).status_code == 409
    block = client.post("/api/v1/medecin/doctor/blocks", headers=doctor_headers,
                        json={"kind": "BLOCK", "starts_at": f"{day}T10:00", "ends_at": f"{day}T11:00",
                              "label": "Visite à domicile"})
    assert block.status_code == 201
    # Bloquer par-dessus un rendez-vous : refusé.
    assert client.post("/api/v1/medecin/doctor/blocks", headers=doctor_headers,
                       json={"kind": "BLOCK", "starts_at": f"{day}T09:00", "ends_at": f"{day}T09:20"}).status_code == 409
    agenda = client.get(f"/api/v1/medecin/doctor/agenda?date={day}", headers=doctor_headers).json()
    kinds = {e["time"]: e["kind"] for e in agenda["entries"]}
    assert kinds["09:00"] == "APPOINTMENT" and kinds["10:00"] == "BLOCKED" and kinds["08:00"] == "FREE"
    # Le patient ne voit ni le rendez-vous ni le moment bloqué.
    patient, _ = _person()
    page = client.get(f"/api/v1/medecin/doctors/{doctor_id}?start={day}&days=1", headers=patient).json()
    slots = page["days"][0]["slots"]
    assert "09:00" not in slots and "10:00" not in slots and "10:40" not in slots and "08:00" in slots
    week = client.get(f"/api/v1/medecin/doctor/week?start={day}", headers=doctor_headers).json()
    assert len(week["days"]) == 7


def test_une_absence_annule_et_previent_les_patients(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, patient_id = _person()
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot}, headers=patient)
    day = slot[:10]
    response = client.post("/api/v1/medecin/doctor/blocks", headers=doctor_headers,
                           json={"kind": "ABSENCE", "starts_at": f"{day}T00:00", "ends_at": f"{day}T23:59",
                                 "label": "Congés"})
    assert response.status_code == 201 and response.json()["cancelled_appointments"] == 1
    upcoming = client.get("/api/v1/medecin/appointments", headers=patient).json()["upcoming"]
    assert upcoming == []
    with TestingSessionLocal() as db:
        assert db.query(ServiceNotification).filter(ServiceNotification.user_id == patient_id,
                                                    ServiceNotification.body.like("%absent%")).count() == 1


def test_le_medecin_deplace_annule_et_marque_absent(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, patient_id = _person()
    _consent(client, patient)
    slot = _first_free_slot(client, patient, doctor_id)
    booked = client.post("/api/v1/medecin/appointments", json={"doctor_id": doctor_id, "starts_at": slot},
                         headers=patient).json()
    # Absent : seulement après l'heure.
    assert client.post(f"/api/v1/medecin/doctor/appointments/{booked['id']}/absent",
                       headers=doctor_headers).status_code == 409
    new_time = f"{date.fromisoformat(slot[:10]) + timedelta(days=1)}T07:00"
    moved = client.post(f"/api/v1/medecin/doctor/appointments/{booked['id']}/move", json={"starts_at": new_time},
                        headers=doctor_headers)
    assert moved.status_code == 200 and moved.json()["time"] == "07:00"
    assert client.post(f"/api/v1/medecin/doctor/appointments/{booked['id']}/cancel",
                       headers=doctor_headers).status_code == 200
    with TestingSessionLocal() as db:
        bodies = [n.body for n in db.query(ServiceNotification).filter(ServiceNotification.user_id == patient_id)]
    assert any("déplacé" in b for b in bodies) and any("annulé" in b for b in bodies)
    # Un autre médecin ne voit pas ce rendez-vous.
    admin = _admin()
    other_headers, _ = _person("+22890990003")
    _open_doctor(client, admin, phone="+22890990003", ordre_number="TG-MED-3")
    assert client.get(f"/api/v1/medecin/doctor/appointments/{booked['id']}", headers=other_headers).status_code == 404


# ── Rappels ─────────────────────────────────────────────────────────────


def test_rappels_la_veille_et_2_h_avant_une_seule_fois(client):
    _, doctor_id = _doctor_with_account(client)
    _, patient_id = _person()
    start = datetime(2027, 3, 9, 9, 30)  # heure du cabinet (Lomé, UTC+0)
    with TestingSessionLocal() as db:
        db.add(MedecinAppointment(doctor_id=doctor_id, source="ONLINE", patient_user_id=patient_id,
                                  starts_at=start, ends_at=start + timedelta(minutes=30), status="BOOKED",
                                  slot_key="x", created_at=datetime(2027, 3, 1)))
        db.commit()
        with patch("app.services.medecin.jobs.send_push") as push:
            assert jobs.send_due_reminders(db, datetime(2027, 3, 8, 17, 0)) == {"eve": 0, "two_hours": 0}
            assert jobs.send_due_reminders(db, datetime(2027, 3, 8, 18, 5)) == {"eve": 1, "two_hours": 0}
            assert jobs.send_due_reminders(db, datetime(2027, 3, 8, 19, 0)) == {"eve": 0, "two_hours": 0}
            assert jobs.send_due_reminders(db, datetime(2027, 3, 9, 7, 31)) == {"eve": 0, "two_hours": 1}
            assert jobs.send_due_reminders(db, datetime(2027, 3, 9, 8, 0)) == {"eve": 0, "two_hours": 0}
        bodies = [c.args[3] for c in push.call_args_list]
        assert bodies == ["Rendez-vous Honam demain à 9 h 30.", "Rendez-vous Honam à 9 h 30, dans 2 h."]
        assert all("Agbéko" not in b and "énéraliste" not in b for b in bodies)


# ── Abonnement ──────────────────────────────────────────────────────────


def test_abonnement_offert_puis_en_retard_puis_paye(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    patient, _ = _person()
    with TestingSessionLocal() as db:
        doctor = db.get(MedecinDoctor, doctor_id)
        doctor.trial_until = datetime.utcnow() - timedelta(days=rules.SUBSCRIPTION_GRACE_DAYS + 1)
        db.commit()
    assert client.get("/api/v1/medecin/doctor/me", headers=doctor_headers).json()["subscription"]["state"] == "LATE"
    # Hors de la recherche après le délai de grâce.
    assert client.get("/api/v1/medecin/doctors", headers=patient).json()["items"] == []
    # Le lien payé (webhook) prolonge d'un an.
    with TestingSessionLocal() as db:
        from app.api.v1.medecin.medecin import apply_confirmed_payment

        payment = SimpleNamespace(kind="MEDECIN_AGENDA_SUB", metadata_json={"doctor_id": doctor_id, "plan": "YEARLY"})
        result = apply_confirmed_payment(db, payment)
        db.commit()
        assert result["doctor_id"] == doctor_id
        doctor = db.get(MedecinDoctor, doctor_id)
        assert 364 <= (doctor.paid_until - datetime.utcnow()).days <= 366
    me = client.get("/api/v1/medecin/doctor/me", headers=doctor_headers).json()
    assert me["subscription"]["state"] == "ACTIVE"
    assert len(client.get("/api/v1/medecin/doctors", headers=patient).json()["items"]) == 1


def test_paiement_enregistre_par_la_console_et_relances(client):
    doctor_headers, doctor_id = _doctor_with_account(client)
    admin = _admin()
    row = client.post(f"/api/v1/admin/medecin/doctors/{doctor_id}/payments",
                      json={"plan": "MONTHLY", "reference": "VIR-2027-01"}, headers=admin).json()
    assert row["subscription_plan"] == "MONTHLY"
    with TestingSessionLocal() as db:
        doctor = db.get(MedecinDoctor, doctor_id)
        # Le mois payé s'ajoute après les 3 mois offerts.
        assert doctor.paid_until > doctor.trial_until
        end = rules.subscription_end(doctor)
        with patch("app.services.notifications.inbox.send_push"):
            assert jobs.send_subscription_reminders(db, end - timedelta(days=7)) == {"j7": 1, "j1": 0}
            assert jobs.send_subscription_reminders(db, end - timedelta(days=7)) == {"j7": 0, "j1": 0}
        body = db.query(ServiceNotification).filter(ServiceNotification.user_id == doctor.user_id).one().body
        assert "FCFA" not in body and "pokou.app" not in body


def test_purge_des_rendez_vous_anciens(client):
    _, doctor_id = _doctor_with_account(client)
    old = datetime.utcnow() - timedelta(days=rules.RETENTION_DAYS + 2)
    with TestingSessionLocal() as db:
        db.add(MedecinAppointment(doctor_id=doctor_id, source="PHONE", contact_name="Ancien",
                                  starts_at=old, ends_at=old + timedelta(minutes=30), status="BOOKED"))
        db.commit()
        assert jobs.purge_old_appointments(db) == 1
        assert db.query(MedecinAppointment).count() == 0


def test_creneaux_selon_les_horaires_et_le_delai():
    doctor = MedecinDoctor(weekly_hours=rules.DEFAULT_HOURS, slot_minutes=30, utc_offset_minutes=60)
    monday = date(2027, 3, 8)
    starts = rules.day_slot_starts(doctor, monday)
    assert starts[0].strftime("%H:%M") == "08:00" and starts[-1].strftime("%H:%M") == "17:30"
    assert len(starts) == 14
    assert rules.day_slot_starts(doctor, date(2027, 3, 14)) == []  # dimanche fermé
    assert rules.to_utc(doctor, starts[0]) == datetime(2027, 3, 8, 7, 0)
    assert rules.mask_phone("+22890123434") == "+228 •• •• •• 34"
    assert rules.hour_fr(datetime(2027, 1, 1, 15, 0)) == "15 h"
    assert rules.add_months(datetime(2027, 11, 30), 3) == datetime(2028, 2, 29)
