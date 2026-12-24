"""Dossier à reprendre (HON-59 coursier, HON-60 pharmacie ; migration
0049_dossier_a_reprendre) : le support revoit chaque pièce à part (validée,
refusée avec un motif de la liste, ou document demandé), le candidat ne
reprend que les points signalés, et seul ce qui a changé est revérifié
(AC-HON-19)."""
from datetime import datetime, timedelta

from app.models import (
    CourierProfile,
    HonamDossierItem,
    MediaAsset,
    PharmacyApplication,
    ServiceNotification,
    User,
    UserRole,
)
from app.services.honam import dossier as honam_dossier
from app.services.honam.rules import LICENCE_FOR_TRANSPORT
from tests.helpers import console_bearer
from tests.test_honam import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _prescription,
    _signup,
    client,
    stub_mobile_money,
)

_ADMIN = "/api/v1/admin/honam"


def _team(client):
    headers, uid = _signup(client)
    with TestingSessionLocal() as db:
        db.query(User).filter(User.id == uid).update({User.role: UserRole.ADMIN})
        db.commit()
    return console_bearer(TestingSessionLocal, uid)


def _courier_dossier(client, transport="MOTO"):
    """Une candidature complète : selfie, pièce recto-verso, permis, zones, wallet."""
    headers, uid = _signup(client)
    body = {
        "zones": "Bè, Tokoin", "wallet_phone": "+22890777777", "accept_rules": True,
        "transport": transport, "id_doc_type": "CNI",
        "selfie_media_id": _prescription(client, headers),
        "id_front_media_id": _prescription(client, headers),
        "id_back_media_id": _prescription(client, headers),
    }
    # Maquette du 21 déc. : permis A (moto) ou B (voiture) dès l'étape 1.
    needed = LICENCE_FOR_TRANSPORT.get(transport)
    if needed:
        body["licence_class"] = needed
        body["licence_media_id"] = _prescription(client, headers)
    assert client.post("/api/v1/honam/courier/join", json=body, headers=headers).status_code == 200
    return headers, uid


def _review(client, team, uid, items, message=None, kind="courier"):
    return client.post(f"{_ADMIN}/dossiers/{kind}/{uid}/review", json={"items": items, "message": message}, headers=team)


def _courier(uid):
    with TestingSessionLocal() as db:
        return db.query(CourierProfile).filter(CourierProfile.user_id == uid).first()


def _item(kind, subject_id, code):
    with TestingSessionLocal() as db:
        return db.query(HonamDossierItem).filter(
            HonamDossierItem.subject_type == kind, HonamDossierItem.subject_id == subject_id,
            HonamDossierItem.code == code).first()


def _refuse_id_request_license(client, team, uid):
    return _review(client, team, uid, [
        {"code": "SELFIE", "decision": "VALIDATE"},
        {"code": "ID", "decision": "REFUSE", "reason_code": "EXPIRED", "message": "CNI périmée"},
        {"code": "LICENSE", "decision": "REQUEST", "request_reason": "Permis de catégorie A : vous livrez à moto"},
    ], message="Merci de reprendre ces deux points")


def test_revue_piece_par_piece_et_dossier_a_reprendre(client):
    candidate, uid = _courier_dossier(client)
    team = _team(client)
    front_id = _courier(uid).id_front_media_id

    res = _refuse_id_request_license(client, team, uid)
    assert res.status_code == 200, res.text
    data = res.json()
    states = {i["code"]: i["state"] for i in data["items"]}
    assert states == {"SELFIE": "VALIDATED", "ID": "REFUSED", "LICENSE": "REQUESTED"}
    assert data["to_resume"] is True

    # État « à reprendre » : 30 jours, message du support, le reste validé.
    me = client.get("/api/v1/honam/courier/me", headers=candidate).json()
    assert me["status"] == "INCOMPLETE"
    dossier = me["dossier"]
    assert dossier["open"] is True and dossier["points"] == 2
    assert dossier["message"] == "Merci de reprendre ces deux points"
    assert dossier["validated"] == ["SELFIE"]
    flagged = {i["code"]: i for i in dossier["items"]}
    assert flagged["ID"]["reason_code"] == "EXPIRED" and flagged["ID"]["state"] == "REFUSED"
    assert flagged["LICENSE"]["request_reason"].startswith("Permis de catégorie A")
    assert "media_id" not in flagged["ID"]

    # Notification au candidat au moment de la décision, tutoiement.
    with TestingSessionLocal() as db:
        note = db.query(ServiceNotification).filter(ServiceNotification.user_id == uid).one()
        assert note.service == "honam" and "Ton dossier est à reprendre : 2 points" in note.body

    # La pièce refusée est supprimée aussitôt : fichier, métadonnée, référence.
    row = _courier(uid)
    assert row.id_front_media_id is None and row.id_back_media_id is None
    assert _item("COURIER", row.id, "ID").media_id is None
    with TestingSessionLocal() as db:
        assert db.get(MediaAsset, front_id) is None
        assert db.get(MediaAsset, row.selfie_media_id) is not None  # la pièce validée reste


def test_motifs_liste_fermee_et_message_autre(client):
    _, uid = _courier_dossier(client)
    team = _team(client)

    def refuse(**extra):
        return _review(client, team, uid, [{"code": "ID", "decision": "REFUSE", **extra}])

    assert refuse().status_code == 422  # pas de motif
    assert refuse(reason_code="PERIME").status_code == 422  # hors liste
    assert refuse(reason_code="OTHER").status_code == 422  # « autre » demande un message
    for reason in ("ILLEGIBLE", "EXPIRED", "NAME_MISMATCH", "INCOMPLETE"):
        _, other = _courier_dossier(client)
        res = _review(client, team, other, [{"code": "ID", "decision": "REFUSE", "reason_code": reason}])
        assert res.status_code == 200, res.text
        assert {i["code"]: i for i in res.json()["items"]}["ID"]["reason_code"] == reason
    assert refuse(reason_code="OTHER", message="Photo coupée").status_code == 200


def test_document_demande_avec_sa_raison(client):
    _, uid = _courier_dossier(client)
    team = _team(client)
    # La raison est obligatoire ; un document hors liste ne se demande pas.
    assert _review(client, team, uid, [{"code": "LICENSE", "decision": "REQUEST"}]).status_code == 422
    assert _review(client, team, uid, [{"code": "SELFIE", "decision": "REQUEST", "request_reason": "x"}]).status_code == 422
    # Pas de permis demandé à un coursier à vélo.
    _, walker = _courier_dossier(client, transport="VELO")
    assert _review(client, team, walker, [
        {"code": "LICENSE", "decision": "REQUEST", "request_reason": "Permis"}]).status_code == 422
    ok = _review(client, team, uid, [{"code": "LICENSE", "decision": "REQUEST", "request_reason": "Permis A"}])
    assert ok.status_code == 200
    license_ = {i["code"]: i for i in ok.json()["items"]}["LICENSE"]
    assert license_["state"] == "REQUESTED" and license_["requested"] is True


def test_renvoi_partiel_et_element_valide_jamais_redemande(client):
    """AC-HON-19 : après un renvoi, seuls les éléments refusés ou demandés
    repassent en vérification ; un élément déjà validé n'est jamais redemandé."""
    candidate, uid = _courier_dossier(client)
    team = _team(client)
    _refuse_id_request_license(client, team, uid)
    base = "/api/v1/honam/courier/dossier"

    # Le candidat ne peut pas reprendre un point déjà validé.
    selfie_again = client.put(f"{base}/items/SELFIE", json={"media_id": _prescription(client, candidate)}, headers=candidate)
    assert selfie_again.status_code == 409

    # Renvoyer exige chaque point traité ET la case de certification (AC-HON-20).
    assert client.post(f"{base}/resubmit", json={"certified": True}, headers=candidate).status_code == 422
    new_id = client.put(f"{base}/items/ID", json={
        "media_id": _prescription(client, candidate), "media_back_id": _prescription(client, candidate),
        "doc_type": "PASSPORT"}, headers=candidate)
    assert new_id.status_code == 200
    assert client.post(f"{base}/resubmit", json={"certified": True}, headers=candidate).status_code == 422  # permis manquant
    # Le permis demande recto et verso.
    assert client.put(f"{base}/items/LICENSE", json={"media_id": _prescription(client, candidate)}, headers=candidate).status_code == 422
    assert client.put(f"{base}/items/LICENSE", json={
        "media_id": _prescription(client, candidate), "media_back_id": _prescription(client, candidate),
        "valid_until": "2030-01-31"}, headers=candidate).status_code == 200
    assert client.post(f"{base}/resubmit", json={"certified": False}, headers=candidate).status_code == 422
    sent = client.post(f"{base}/resubmit", json={"certified": True}, headers=candidate)
    assert sent.status_code == 200, sent.text
    assert sent.json()["review_hours"] == 48

    row = _courier(uid)
    assert row.status == "PENDING" and row.id_doc_type == "PASSPORT"
    assert row.review_due_at is not None and row.resume_due_at is None
    assert row.id_front_media_id is not None  # la nouvelle pièce
    states = {c: _item("COURIER", row.id, c).state for c in ("SELFIE", "ID", "LICENSE")}
    assert states == {"SELFIE": "VALIDATED", "ID": "SUBMITTED", "LICENSE": "SUBMITTED"}

    # Côté support : seul ce qui a changé est à revoir.
    listed = client.get(f"{_ADMIN}/dossiers?scope=resubmitted", headers=team).json()["items"]
    assert [(d["kind"], d["key"], sorted(d["changed"])) for d in listed] == [("COURIER", uid, ["ID", "LICENSE"])]
    detail = client.get(f"{_ADMIN}/dossiers/courier/{uid}", headers=team).json()
    assert {i["code"] for i in detail["items"] if i["changed"]} == {"ID", "LICENSE"}
    # L'élément validé ne se redemande pas, même à la seconde revue.
    again = _review(client, team, uid, [{"code": "SELFIE", "decision": "REFUSE", "reason_code": "ILLEGIBLE"}])
    assert again.status_code == 409
    again = _review(client, team, uid, [
        {"code": "ID", "decision": "VALIDATE"}, {"code": "LICENSE", "decision": "VALIDATE"}])
    assert again.status_code == 200 and again.json()["to_resume"] is False
    assert {i["state"] for i in again.json()["items"]} == {"VALIDATED"}
    assert _courier(uid).status == "PENDING"  # prêt pour la validation de la candidature


def test_echeance_trente_jours_puis_dossier_ferme(client):
    candidate, uid = _courier_dossier(client)
    team = _team(client)
    _refuse_id_request_license(client, team, uid)
    row = _courier(uid)
    assert timedelta(days=29, hours=23) < row.resume_due_at - row.resume_requested_at <= timedelta(days=30)
    listed = client.get(f"{_ADMIN}/dossiers?scope=to_resume", headers=team).json()["items"]
    assert [(d["kind"], d["key"], d["points"]) for d in listed] == [("COURIER", uid, 2)]
    assert listed[0]["due_at"] is not None and listed[0]["overdue"] is False

    with TestingSessionLocal() as db:
        # Avant l'échéance, rien ne bouge ; après, le dossier est fermé.
        assert honam_dossier.close_expired(db, datetime.utcnow() + timedelta(days=29)) == 0
        assert honam_dossier.close_expired(db, datetime.utcnow() + timedelta(days=31)) == 1
        db.commit()
    assert _courier(uid).status == "REJECTED"
    late = client.post("/api/v1/honam/courier/dossier/resubmit", json={"certified": True}, headers=candidate)
    assert late.status_code == 409


def test_nouvelle_piece_supprimee_trente_jours_apres_la_decision(client):
    _, uid = _courier_dossier(client)
    team = _team(client)
    row = _courier(uid)
    selfie_id = row.selfie_media_id
    assert _review(client, team, uid, [{"code": "SELFIE", "decision": "VALIDATE"}]).status_code == 200
    item = _item("COURIER", row.id, "SELFIE")
    assert timedelta(days=29, hours=23) < item.purge_at - item.decided_at <= timedelta(days=30)
    with TestingSessionLocal() as db:
        assert honam_dossier.purge_due(db, datetime.utcnow() + timedelta(days=10)) == 0
        assert db.get(MediaAsset, selfie_id) is not None
        assert honam_dossier.purge_due(db, datetime.utcnow() + timedelta(days=31)) == 1
        db.commit()
        assert db.get(MediaAsset, selfie_id) is None
    assert _courier(uid).selfie_media_id is None
    assert _item("COURIER", row.id, "SELFIE").state == "VALIDATED"  # la décision reste


def test_droits_support_seulement(client):
    candidate, uid = _courier_dossier(client)
    team = _team(client)
    other, _ = _signup(client)
    body = {"items": [{"code": "SELFIE", "decision": "VALIDATE"}]}
    for headers in (candidate, other):
        assert client.post(f"{_ADMIN}/dossiers/courier/{uid}/review", json=body, headers=headers).status_code in (401, 403)
        assert client.get(f"{_ADMIN}/dossiers/courier/{uid}", headers=headers).status_code in (401, 403)
        assert client.get(f"{_ADMIN}/dossiers?scope=pending", headers=headers).status_code in (401, 403)
    assert client.post(f"{_ADMIN}/dossiers/courier/{uid}/review", json=body, headers=team).status_code == 200
    # Toute soumission remonte à l'équipe, dès l'envoi ; l'historique garde les dossiers traités.
    pending = client.get(f"{_ADMIN}/dossiers?scope=pending", headers=team).json()["items"]
    assert [(d["kind"], d["key"]) for d in pending] == [("COURIER", uid)]
    assert client.get(f"{_ADMIN}/dossiers?scope=history", headers=team).json()["items"] == []
    # Le candidat ne revoit pas son propre dossier et ne lit pas les pièces d'un autre.
    assert client.post("/api/v1/honam/courier/dossier/resubmit", json={"certified": True}, headers=other).status_code in (403, 404)
    # Le support ouvre la pièce par la route des médias ; un autre compte, non.
    selfie_id = _courier(uid).selfie_media_id
    assert client.get(f"/api/v1/media/{selfie_id}", headers=team).status_code == 200
    assert client.get(f"/api/v1/media/{selfie_id}", headers=other).status_code in (403, 404)


def test_changement_de_moyen_de_transport_retire_la_demande_de_permis(client):
    candidate, uid = _courier_dossier(client)
    team = _team(client)
    _refuse_id_request_license(client, team, uid)
    base = "/api/v1/honam/courier/dossier"
    client.put(f"{base}/items/LICENSE", json={
        "media_id": _prescription(client, candidate), "media_back_id": _prescription(client, candidate)}, headers=candidate)
    row = _courier(uid)
    license_media = _item("COURIER", row.id, "LICENSE").media_id
    assert license_media is not None

    assert client.post(f"{base}/transport", json={"transport": "MOTO"}, headers=candidate).status_code == 422
    res = client.post(f"{base}/transport", json={"transport": "VELO"}, headers=candidate)
    assert res.status_code == 200, res.text
    assert res.json()["transport"] == "VELO" and res.json()["points"] == 1
    assert [i["code"] for i in res.json()["items"]] == ["ID"]
    assert _courier(uid).transport == "VELO"
    assert _item("COURIER", row.id, "LICENSE") is None
    with TestingSessionLocal() as db:
        assert db.get(MediaAsset, license_media) is None  # le fichier part avec la demande


def test_dossier_de_pharmacie_meme_mecanisme_en_vouvoyant(client):
    pharmacist, uid = _signup(client)
    sent = client.post("/api/v1/honam/pharmacy/registration", json={
        "name": "Pharmacie Démo", "address": "Tokoin, rue 254, Lomé", "license_number": "ARR-2019-0412",
        "wallet_phone": "96000012", "authorization_media_id": _prescription(client, pharmacist),
        "plan": "EPE", "latitude": 6.14, "longitude": 1.21,
    }, headers=pharmacist)
    assert sent.status_code == 201, sent.text
    team = _team(client)
    with TestingSessionLocal() as db:
        application = db.query(PharmacyApplication).filter(PharmacyApplication.user_id == uid).one()
        app_id, authorization = application.id, application.authorization_media_id
    res = _review(client, team, app_id, [
        {"code": "AUTHORIZATION", "decision": "REFUSE", "reason_code": "ILLEGIBLE"},
        {"code": "ORDER_REGISTRATION", "decision": "REQUEST",
         "request_reason": "Inscription du pharmacien titulaire au tableau de l'Ordre"},
    ], kind="pharmacy")
    assert res.status_code == 200, res.text

    registration = client.get("/api/v1/honam/pharmacy/registration", headers=pharmacist).json()
    assert registration["status"] == "TO_RESUME"
    assert registration["dossier"]["points"] == 2 and registration["dossier"]["due_at"] is not None
    with TestingSessionLocal() as db:
        note = db.query(ServiceNotification).filter(ServiceNotification.user_id == uid).one()
        assert "Votre dossier est à reprendre : 2 points" in note.body
        assert db.get(MediaAsset, authorization) is None  # l'arrêté refusé est supprimé
        assert db.get(PharmacyApplication, app_id).authorization_media_id is None
    # Pas de second dossier pendant la reprise.
    again = client.post("/api/v1/honam/pharmacy/registration", json={
        "name": "Pharmacie bis", "address": "Rue 1, Lomé", "license_number": "A12", "wallet_phone": "96000012",
        "authorization_media_id": _prescription(client, pharmacist), "plan": "EPE"}, headers=pharmacist)
    assert again.status_code == 409

    base = "/api/v1/honam/pharmacy/dossier"
    assert client.post(f"{base}/resubmit", json={"certified": True}, headers=pharmacist).status_code == 422
    for code in ("AUTHORIZATION", "ORDER_REGISTRATION"):
        put = client.put(f"{base}/items/{code}", json={
            "media_id": _prescription(client, pharmacist), "holder_name": "Dr Akouvi Mensah"}, headers=pharmacist)
        assert put.status_code == 200, put.text
    assert client.post(f"{base}/resubmit", json={"certified": False}, headers=pharmacist).status_code == 422
    back = client.post(f"{base}/resubmit", json={"certified": True}, headers=pharmacist)
    assert back.status_code == 200 and back.json()["status"] == "PENDING"

    # Seul ce qui a changé repasse en vérification ; aucun paiement avant la validation.
    detail = client.get(f"{_ADMIN}/dossiers/pharmacy/{app_id}", headers=team).json()
    assert {i["code"] for i in detail["items"] if i["changed"]} == {"AUTHORIZATION", "ORDER_REGISTRATION"}
    assert client.get("/api/v1/honam/pharmacy/registration", headers=pharmacist).json()["has_pharmacy"] is False
    validated = _review(client, team, app_id, [
        {"code": "AUTHORIZATION", "decision": "VALIDATE"}, {"code": "ORDER_REGISTRATION", "decision": "VALIDATE"}],
        kind="pharmacy")
    assert validated.status_code == 200 and validated.json()["to_resume"] is False
    refused_again = _review(client, team, app_id, [
        {"code": "AUTHORIZATION", "decision": "REFUSE", "reason_code": "EXPIRED"}], kind="pharmacy")
    assert refused_again.status_code == 409
