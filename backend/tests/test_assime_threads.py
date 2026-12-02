"""Assimé : un fil de discussion par annonce et par acheteur, où la vente se
conclut (code de remise, puis invitation à noter)."""
from app.models import AssimeThread, MarketplaceProduct, ServiceNotification
from tests.test_assime_maquette import (  # noqa: F401  (fixtures réutilisées)
    TestingSessionLocal,
    _publish,
    _signup,
    client,
    stub_mobile_money,
)


def _setup(client):
    seller, seller_id = _signup(client, "+22890520001")
    buyer, buyer_id = _signup(client, "+22890520002")
    other, _ = _signup(client, "+22890520003")
    product_id = _publish(client, seller)["id"]
    return seller, seller_id, buyer, buyer_id, other, product_id


def _open(client, headers, product_id):
    return client.post("/api/v1/assime/threads", json={"product_id": product_id}, headers=headers)


def test_un_fil_par_annonce_et_par_acheteur(client):
    seller, seller_id, buyer, buyer_id, other, pid = _setup(client)
    first = _open(client, buyer, pid)
    assert first.status_code == 200, first.text
    thread = first.json()
    assert thread["role"] == "buyer" and thread["other_id"] == seller_id
    assert thread["product"]["id"] == pid and thread["sale"]["state"] == "open"
    # Recontacter rouvre le même fil ; un autre acheteur a le sien.
    assert _open(client, buyer, pid).json()["id"] == thread["id"]
    assert _open(client, other, pid).json()["id"] != thread["id"]
    # Le vendeur ne s'écrit pas à lui-même.
    assert _open(client, seller, pid).status_code == 400
    with TestingSessionLocal() as db:
        assert db.query(MarketplaceProduct).get(pid).contacts_count == 2
        assert db.query(AssimeThread).count() == 2
    # Aucun numéro de téléphone nulle part.
    assert "+22890520001" not in first.text


def test_messages_non_lus_et_droits(client):
    seller, _, buyer, _, other, pid = _setup(client)
    tid = _open(client, buyer, pid).json()["id"]
    # Fil vide : le vendeur ne le voit pas encore.
    assert client.get("/api/v1/assime/threads", headers=seller).json()["items"] == []
    sent = client.post(f"/api/v1/assime/threads/{tid}/messages", json={"body": "Toujours disponible ?"},
                       headers=buyer)
    assert sent.status_code == 201 and sent.json()["mine"] is True
    inbox = client.get("/api/v1/assime/threads", headers=seller).json()
    assert inbox["unread"] == 1 and inbox["items"][0]["unread"] == 1
    assert inbox["items"][0]["role"] == "seller"
    assert inbox["items"][0]["last_message"]["body"] == "Toujours disponible ?"
    assert client.get("/api/v1/assime/threads/unread", headers=seller).json() == {"unread": 1}
    # Un tiers ne voit ni ne peut écrire.
    assert client.get(f"/api/v1/assime/threads/{tid}", headers=other).status_code == 404
    assert client.post(f"/api/v1/assime/threads/{tid}/messages", json={"body": "coucou"},
                       headers=other).status_code == 404
    # Ouvrir le fil marque comme lu.
    opened = client.get(f"/api/v1/assime/threads/{tid}", headers=seller).json()
    assert [m["body"] for m in opened["items"]] == ["Toujours disponible ?"]
    assert client.get("/api/v1/assime/threads/unread", headers=seller).json() == {"unread": 0}
    # Mes propres messages ne sont jamais « non lus » pour moi.
    assert client.get("/api/v1/assime/threads", headers=buyer).json()["unread"] == 0


def test_vente_dans_le_fil_code_puis_cloture_puis_note(client):
    seller, _, buyer, buyer_id, _, pid = _setup(client)
    tid = _open(client, buyer, pid).json()["id"]
    client.post(f"/api/v1/assime/threads/{tid}/messages", json={"body": "Je passe à 11 h"}, headers=buyer)
    # L'acheteur du fil est proposé en premier pour « À qui l'as-tu vendue ? ».
    candidates = client.get(f"/api/v1/marketplace/{pid}/buyer-candidates", headers=seller).json()["items"]
    assert candidates[0]["user_id"] == buyer_id

    # « Commande validée et livrée » : le code arrive DANS LE FIL, pour
    # l'acheteur seul.
    started = client.post(f"/api/v1/marketplace/{pid}/handover",
                          json={"buyer_id": buyer_id, "final_price": 11500}, headers=seller)
    assert started.status_code == 201
    as_buyer = client.get(f"/api/v1/assime/threads/{tid}", headers=buyer).json()
    step = as_buyer["items"][-1]
    assert step["kind"] == "handover" and step["handover_status"] == "PENDING" and len(step["code"]) == 6
    as_seller = client.get(f"/api/v1/assime/threads/{tid}", headers=seller).json()
    assert "code" not in as_seller["items"][-1]
    assert as_seller["thread"]["sale"]["state"] == "pending"
    with TestingSessionLocal() as db:
        routes = [n.route for n in db.query(ServiceNotification).filter(ServiceNotification.user_id == buyer_id)]
        assert routes == [f"assime/thread/{tid}"]

    # Le vendeur saisit le code et clôture : l'acheteur est invité à noter.
    done = client.post(f"/api/v1/marketplace/{pid}/handover/confirm", json={"code": step["code"]},
                       headers=seller)
    assert done.status_code == 200
    as_buyer = client.get(f"/api/v1/assime/threads/{tid}", headers=buyer).json()
    assert as_buyer["items"][-2]["handover_status"] == "DONE" and "code" not in as_buyer["items"][-2]
    sold = as_buyer["items"][-1]
    assert sold["kind"] == "sold" and sold["final_price"] == 11500 and sold["reviewed"] is False
    assert as_buyer["thread"]["sale"] == {"state": "sold", "to_this_buyer": True, "final_price": 11500}
    review = client.put(f"/api/v1/marketplace/sellers/{as_buyer['thread']['seller_id']}/review",
                        json={"rating": 5, "comment": "Parfait"}, headers=buyer)
    assert review.status_code in (200, 201), review.text
    sold = client.get(f"/api/v1/assime/threads/{tid}", headers=buyer).json()["items"][-1]
    assert sold["reviewed"] is True


def test_annonce_vendue_ou_supprimee(client):
    seller, _, buyer, buyer_id, other, pid = _setup(client)
    tid = _open(client, buyer, pid).json()["id"]
    client.post(f"/api/v1/marketplace/{pid}/sold", json={"buyer_id": buyer_id}, headers=seller)
    # Plus de nouveau fil sur une annonce vendue, mais l'ancien reste lisible.
    assert _open(client, other, pid).status_code == 409
    assert client.get(f"/api/v1/assime/threads/{tid}", headers=buyer).status_code == 200
    assert _open(client, buyer, 999999).status_code == 404
