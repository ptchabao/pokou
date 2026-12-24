"""Dossier à reprendre (HON-59 coursier, HON-60 pharmacie ; COU-28 à COU-33,
OFF-17 à OFF-22).

Le support revoit le dossier PIÈCE PAR PIÈCE : chacune est validée, refusée
(motif pris dans une liste fermée, message facultatif) ou, pour un document
de plus, demandée avec sa raison. Le candidat est prévenu, ne reprend que les
points signalés, puis renvoie ; seul ce qui a changé est revérifié (sous
48 h). Un élément déjà validé n'est jamais redemandé (AC-HON-19).

Les mêmes règles servent le coursier et la pharmacie : seule change la
façon de retrouver la ligne du dossier et les pièces qui le composent.
"""
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.models import CourierProfile, HonamDossierItem, MediaAsset, PharmacyApplication
from app.services.media.media_storage import delete_content

COURIER = "COURIER"
PHARMACY = "PHARMACY"

#: Le dossier reste ouvert 30 jours après la demande, puis il est fermé.
RESUME_DAYS = 30
#: La nouvelle vérification, après un renvoi : « sous 48 h ».
REVIEW_HOURS = 48
#: Le fichier est supprimé 30 jours après la décision du support.
PURGE_DAYS = 30

#: La liste fermée des motifs de refus.
REASONS = ("ILLEGIBLE", "EXPIRED", "NAME_MISMATCH", "INCOMPLETE", "OTHER")

#: Les pièces fournies à l'inscription, revues une à une.
BASE_PIECES = {COURIER: ("SELFIE", "ID"), PHARMACY: ("AUTHORIZATION",)}
#: Les documents que le support peut demander en plus : le permis de
#: catégorie A d'un coursier à moto ; l'inscription du pharmacien titulaire
#: au tableau de l'Ordre.
REQUESTABLE = {COURIER: ("LICENSE",), PHARMACY: ("ORDER_REGISTRATION",)}

#: Les états qui attendent une action du candidat.
OPEN_STATES = ("REFUSED", "REQUESTED")


def _resume_status(kind: str) -> str:
    """Le statut de la ligne du dossier quand des points sont à reprendre :
    la candidature coursier garde son statut « à compléter »."""
    return "INCOMPLETE" if kind == COURIER else "TO_RESUME"


# ── Accès au dossier ────────────────────────────────────────────────────


def get_row(db: Session, kind: str, key: int):
    """Le dossier : pour un coursier, `key` est le numéro d'utilisateur ;
    pour une pharmacie, le numéro du dossier."""
    if kind == COURIER:
        row = db.query(CourierProfile).filter(CourierProfile.user_id == key).first()
    else:
        row = db.query(PharmacyApplication).filter(PharmacyApplication.id == key).first()
    if row is None:
        raise HTTPException(status_code=404, detail="Dossier introuvable")
    return row


def get_row_by_subject(db: Session, kind: str, subject: int):
    model = CourierProfile if kind == COURIER else PharmacyApplication
    return db.query(model).filter(model.id == subject).first()


def _items(db: Session, kind: str, row) -> list:
    return (
        db.query(HonamDossierItem)
        .filter(HonamDossierItem.subject_type == kind, HonamDossierItem.subject_id == row.id)
        .order_by(HonamDossierItem.id)
        .all()
    )


def _item(db: Session, kind: str, row, code: str) -> Optional[HonamDossierItem]:
    return (
        db.query(HonamDossierItem)
        .filter(HonamDossierItem.subject_type == kind, HonamDossierItem.subject_id == row.id,
                HonamDossierItem.code == code)
        .first()
    )


def _row_media(kind: str, row, code: str) -> tuple:
    """Les fichiers d'une pièce de base, tels que la ligne du dossier les tient."""
    if kind == COURIER and code == "SELFIE":
        return row.selfie_media_id, None
    if kind == COURIER and code == "ID":
        return row.id_front_media_id, row.id_back_media_id
    if kind == PHARMACY and code == "AUTHORIZATION":
        return row.authorization_media_id, None
    return None, None


def _set_row_media(kind: str, row, code: str, front: Optional[int], back: Optional[int]) -> None:
    if kind == COURIER and code == "SELFIE":
        row.selfie_media_id = front
    elif kind == COURIER and code == "ID":
        row.id_front_media_id, row.id_back_media_id = front, back
    elif kind == PHARMACY and code == "AUTHORIZATION":
        row.authorization_media_id = front


def ensure_items(db: Session, kind: str, row) -> list:
    """Crée les lignes des pièces de base envoyées à l'inscription (une
    seule fois) : elles attendent la revue du support."""
    existing = {i.code for i in _items(db, kind, row)}
    for code in BASE_PIECES[kind]:
        if code in existing:
            continue
        front, back = _row_media(kind, row, code)
        if front is None:
            continue
        db.add(HonamDossierItem(
            subject_type=kind, subject_id=row.id, code=code, state="PENDING",
            media_id=front, media_back_id=back,
            doc_type=row.id_doc_type if kind == COURIER and code == "ID" else None,
        ))
    db.flush()
    return _items(db, kind, row)


def _drop_file(db: Session, media_id: Optional[int]) -> None:
    """Supprime le fichier (contenu et métadonnée) : la pièce refusée ne
    reste nulle part."""
    if media_id is None:
        return
    asset = db.get(MediaAsset, media_id)
    if asset is not None:
        delete_content(asset)
        db.delete(asset)


def _drop_item_files(db: Session, kind: str, row, item: HonamDossierItem) -> None:
    media = [m for m in (item.media_id, item.media_back_id) if m is not None]
    # La référence part avant le fichier : aucune clé étrangère ne pend.
    item.media_id = None
    item.media_back_id = None
    if row is not None and item.code in BASE_PIECES[kind]:
        _set_row_media(kind, row, item.code, None, None)
    db.flush()
    for media_id in media:
        _drop_file(db, media_id)


def _flagged(items: list) -> list:
    return [i for i in items if i.state in OPEN_STATES]


# ── Revue du support ────────────────────────────────────────────────────


def review(db: Session, kind: str, row, decisions: list, message: Optional[str],
           now: Optional[datetime] = None) -> dict:
    """Applique les décisions du support, pièce par pièce.

    `decisions` : liste de dicts {code, decision: VALIDATE | REFUSE | REQUEST,
    reason_code, message, request_reason}. Jamais sur un élément déjà
    validé : il n'est pas redemandé (AC-HON-19). Renvoie {to_resume, points} :
    `to_resume` dit que le candidat doit être prévenu.
    """
    now = now or datetime.utcnow()
    if row.status != "PENDING":
        raise HTTPException(status_code=409, detail="Ce dossier n'est pas en vérification")
    items = {i.code: i for i in ensure_items(db, kind, row)}
    seen = set()
    for d in decisions:
        code, decision = d["code"], d["decision"]
        if code in seen:
            raise HTTPException(status_code=422, detail="Une seule décision par pièce")
        seen.add(code)
        item = items.get(code)
        if decision == "REQUEST":
            if code not in REQUESTABLE[kind]:
                raise HTTPException(status_code=422, detail="Ce document ne peut pas être demandé")
            reason = (d.get("request_reason") or "").strip()
            if not reason:
                raise HTTPException(status_code=422, detail="Dites au candidat pourquoi ce document est demandé")
            if kind == COURIER and row.transport != "MOTO":
                raise HTTPException(status_code=422, detail="Le permis n'est demandé qu'à un coursier à moto")
            if item is not None and item.state == "VALIDATED":
                raise HTTPException(status_code=409, detail="Cet élément est déjà validé : il n'est pas redemandé")
            if item is None:
                item = HonamDossierItem(subject_type=kind, subject_id=row.id, code=code, requested=True)
                db.add(item)
                items[code] = item
            elif item.media_id or item.media_back_id:
                _drop_item_files(db, kind, row, item)
            item.state = "REQUESTED"
            item.request_reason = reason[:255]
            item.reason_code = None
            item.message = None
            item.purge_at = None
            item.decided_at = now
            item.updated_at = now
            continue
        if item is None or code not in BASE_PIECES[kind] + REQUESTABLE[kind]:
            raise HTTPException(status_code=422, detail="Pièce inconnue ou pas encore envoyée")
        if item.state == "VALIDATED":
            if decision == "VALIDATE":
                continue
            raise HTTPException(status_code=409, detail="Cet élément est déjà validé : il n'est pas redemandé")
        if item.state not in ("PENDING", "SUBMITTED"):
            raise HTTPException(status_code=409, detail="Cette pièce attend le candidat")
        if decision == "VALIDATE":
            item.state = "VALIDATED"
            item.reason_code = item.message = None
            item.purge_at = now + timedelta(days=PURGE_DAYS)
        else:
            reason_code = d.get("reason_code")
            if reason_code not in REASONS:
                raise HTTPException(status_code=422, detail="Choisissez un motif dans la liste")
            note = (d.get("message") or "").strip() or None
            if reason_code == "OTHER" and note is None:
                raise HTTPException(status_code=422, detail="Précisez le motif « autre » par un message")
            # La pièce refusée est supprimée aussitôt : fichier et référence.
            _drop_item_files(db, kind, row, item)
            item.state = "REFUSED"
            item.reason_code = reason_code
            item.message = note[:500] if note else None
            item.purge_at = None
        item.decided_at = now
        item.updated_at = now
    db.flush()
    flagged = _flagged(_items(db, kind, row))
    if flagged:
        row.status = _resume_status(kind)
        row.resume_requested_at = now
        row.resume_due_at = now + timedelta(days=RESUME_DAYS)
        row.resume_message = (message or "").strip()[:500] or None
        if kind == COURIER:
            row.incomplete_item = None
            row.incomplete_reason = None
        else:
            row.reviewed_at = now
    return {"to_resume": bool(flagged), "points": len(flagged)}


# ── Côté candidat ───────────────────────────────────────────────────────


def close_if_expired(db: Session, kind: str, row, now: Optional[datetime] = None) -> bool:
    """Passé les 30 jours, le dossier est fermé (candidature refusée)."""
    now = now or datetime.utcnow()
    if row.status != _resume_status(kind) or row.resume_due_at is None or row.resume_due_at >= now:
        return False
    row.status = "REJECTED"
    if kind == PHARMACY:
        row.review_note = "Dossier non repris dans les 30 jours"
    db.flush()
    return True


def item_json(item: HonamDossierItem) -> dict:
    """Un point du dossier, tel que le candidat le voit : jamais d'identifiant
    de fichier."""
    return {
        "code": item.code,
        "state": item.state,
        "requested": item.requested,
        "reason_code": item.reason_code,
        "message": item.message,
        "request_reason": item.request_reason,
        "has_file": item.media_id is not None,
        "has_back": item.media_back_id is not None,
        "doc_type": item.doc_type,
        "valid_until": item.valid_until.isoformat() if item.valid_until else None,
        "holder_name": item.holder_name,
    }


def dossier_json(db: Session, kind: str, row) -> dict:
    """Les points à reprendre, ce qui est déjà validé, l'échéance."""
    close_if_expired(db, kind, row)
    items = _items(db, kind, row)
    flagged = _flagged(items)
    return {
        "open": row.status == _resume_status(kind) and bool(flagged),
        "points": len(flagged),
        "reviewed_at": row.resume_requested_at.isoformat() if row.resume_requested_at else None,
        "due_at": row.resume_due_at.isoformat() if row.resume_due_at else None,
        "message": row.resume_message,
        "review_hours": REVIEW_HOURS,
        "review_due_at": row.review_due_at.isoformat() if row.review_due_at else None,
        "items": [item_json(i) for i in items if i.state in (*OPEN_STATES, "SUBMITTED")],
        "validated": [i.code for i in items if i.state == "VALIDATED"],
    }


def attach(db: Session, kind: str, row, code: str, front: Optional[int], back: Optional[int],
           doc_type: Optional[str] = None, valid_until: Optional[date] = None,
           holder_name: Optional[str] = None) -> HonamDossierItem:
    """Le candidat remplace une pièce refusée ou ajoute le document demandé.
    Un point déjà validé n'est jamais repris (AC-HON-19)."""
    if row.status != _resume_status(kind):
        raise HTTPException(status_code=409, detail="Aucun dossier à reprendre")
    item = _item(db, kind, row, code)
    if item is None or item.state not in OPEN_STATES:
        raise HTTPException(
            status_code=409,
            detail="Cet élément est déjà validé ou n'est pas demandé : il n'est pas repris",
        )
    # Sans nouveau fichier pour une face, celle déjà envoyée reste.
    front = front if front is not None else item.media_id
    back = back if back is not None else item.media_back_id
    if front is None:
        raise HTTPException(status_code=422, detail="Photo introuvable")
    if code == "LICENSE" and back is None:
        raise HTTPException(status_code=422, detail="Le permis demande le recto et le verso")
    previous = [m for m in (item.media_id, item.media_back_id) if m is not None and m not in (front, back)]
    item.media_id, item.media_back_id = front, back
    if doc_type:
        item.doc_type = doc_type
    if valid_until:
        item.valid_until = valid_until
    if holder_name:
        item.holder_name = holder_name.strip()[:120]
    item.updated_at = datetime.utcnow()
    if code in BASE_PIECES[kind]:
        _set_row_media(kind, row, code, front, back)
        if kind == COURIER and code == "ID" and doc_type:
            row.id_doc_type = doc_type
    db.flush()
    for media_id in previous:
        _drop_file(db, media_id)
    return item


def change_transport(db: Session, row: CourierProfile, transport: str) -> None:
    """« Pas de permis ? Livrer à vélo ou à pied » : le moyen de transport
    change et la demande de permis disparaît (fichiers compris)."""
    if row.status != "INCOMPLETE":
        raise HTTPException(status_code=409, detail="Aucun dossier à reprendre")
    row.transport = transport
    item = _item(db, COURIER, row, "LICENSE")
    if item is not None and item.state != "VALIDATED":
        _drop_item_files(db, COURIER, row, item)
        db.delete(item)
    db.flush()


def resubmit(db: Session, kind: str, row, certified: bool, now: Optional[datetime] = None) -> None:
    """Renvoyer : chaque point signalé doit avoir son nouveau fichier et la
    case de certification doit être cochée (AC-HON-20). Seuls ces éléments
    repassent en vérification (AC-HON-19)."""
    now = now or datetime.utcnow()
    if row.status != _resume_status(kind):
        raise HTTPException(status_code=409, detail="Aucun dossier à reprendre")
    if close_if_expired(db, kind, row, now):
        raise HTTPException(status_code=409, detail="Le dossier est fermé : 30 jours se sont écoulés")
    if not certified:
        raise HTTPException(status_code=422, detail="Certifiez que ces documents sont authentiques")
    flagged = _flagged(_items(db, kind, row))
    missing = [i.code for i in flagged if i.media_id is None]
    if missing:
        raise HTTPException(status_code=422, detail=f"Il manque un document : {', '.join(missing)}")
    for item in flagged:
        item.state = "SUBMITTED"
        item.updated_at = now
    row.status = "PENDING"
    row.resume_due_at = None
    row.resume_message = None
    row.review_due_at = now + timedelta(hours=REVIEW_HOURS)
    if kind == PHARMACY:
        row.reviewed_at = None


# ── Console : fiche ─────────────────────────────────────────────────────


def admin_item_json(item: HonamDossierItem) -> dict:
    return {
        **item_json(item),
        "media_id": item.media_id,
        "media_back_id": item.media_back_id,
        "changed": item.state == "SUBMITTED",
        "decided_at": item.decided_at.isoformat() if item.decided_at else None,
    }


def admin_dossier_json(db: Session, kind: str, row) -> dict:
    items = ensure_items(db, kind, row)
    return {
        "kind": kind,
        "status": row.status,
        "reviewed_at": row.resume_requested_at.isoformat() if row.resume_requested_at else None,
        "due_at": row.resume_due_at.isoformat() if row.resume_due_at else None,
        "message": row.resume_message,
        "review_due_at": row.review_due_at.isoformat() if row.review_due_at else None,
        "resubmitted": any(i.state == "SUBMITTED" for i in items),
        "items": [admin_item_json(i) for i in items],
        "reasons": list(REASONS),
        "requestable": list(REQUESTABLE[kind]),
    }


# ── Suppression automatique ─────────────────────────────────────────────


def purge_due(db: Session, now: Optional[datetime] = None) -> int:
    """Supprime les fichiers dont la décision date de 30 jours (`purge_at`).
    Renvoie le nombre de pièces purgées."""
    now = now or datetime.utcnow()
    due = (
        db.query(HonamDossierItem)
        .filter(HonamDossierItem.purge_at.isnot(None), HonamDossierItem.purge_at <= now)
        .filter((HonamDossierItem.media_id.isnot(None)) | (HonamDossierItem.media_back_id.isnot(None)))
        .all()
    )
    for item in due:
        _drop_item_files(db, item.subject_type, get_row_by_subject(db, item.subject_type, item.subject_id), item)
    db.flush()
    return len(due)


def close_expired(db: Session, now: Optional[datetime] = None) -> int:
    """Ferme les dossiers restés 30 jours sans réponse du candidat."""
    now = now or datetime.utcnow()
    closed = 0
    for kind, model in ((COURIER, CourierProfile), (PHARMACY, PharmacyApplication)):
        rows = db.query(model).filter(
            model.status == _resume_status(kind), model.resume_due_at.isnot(None), model.resume_due_at < now,
        ).all()
        for row in rows:
            closed += 1 if close_if_expired(db, kind, row, now) else 0
    return closed
