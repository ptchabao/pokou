"""Comptabilité SYSCOHADA : justesse du moteur (partie double, numérotation
sans trou, immutabilité, extourne, périodes, séparation des responsabilités),
cycle facture → écriture → règlement → lettrage, états, TVA, amortissement,
rapprochement et permissions."""
from datetime import date

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from app.core.database import Base, get_db
from app.main import app
from app.models import AdminRole, AuditLog, User, UserRole
from app.models.accounting import AccAccount, AccEntry, AccEntryLine
from app.models.accounting import ImmutableEntryError
from tests.helpers import console_bearer

engine = create_engine("sqlite://", connect_args={"check_same_thread": False}, poolclass=StaticPool)
Session = sessionmaker(autocommit=False, autoflush=False, bind=engine)
P = "/api/v1/admin/accounting"
YEAR = date.today().year
D = f"{YEAR}-03-15"


def _db():
    db = Session()
    try:
        yield db
    finally:
        db.close()


@pytest.fixture
def client():
    Base.metadata.create_all(bind=engine)
    previous = app.dependency_overrides.get(get_db)
    app.dependency_overrides[get_db] = _db
    yield TestClient(app)
    app.dependency_overrides.pop(get_db, None) if previous is None else app.dependency_overrides.__setitem__(get_db, previous)
    Base.metadata.drop_all(bind=engine)


def _user(email, role=UserRole.ADMIN, perms=None):
    with Session() as db:
        u = User(email=email, full_name=email.split("@")[0], role=role, is_active=True)
        if perms is not None:
            r = AdminRole(key=f"r_{email}", label="Test", permissions=perms, is_system=False)
            db.add(r)
            db.flush()
            u.admin_role_id = r.id
        db.add(u)
        db.commit()
        return console_bearer(Session, u.id)


@pytest.fixture
def sup(client):
    return _user("super@x.io", UserRole.SUPER_ADMIN)


@pytest.fixture
def saisie(client):
    return _user("saisie@x.io", UserRole.ADMIN, ["accounting.view", "accounting.entry"])


@pytest.fixture
def valid(client):
    return _user("valid@x.io", UserRole.ADMIN, ["accounting.view", "accounting.validate", "accounting.close"])


def meta(client, h):
    return client.get(f"{P}/meta", headers=h).json()


def acc(client, h, code):
    items = client.get(f"{P}/accounts", params={"q": code}, headers=h).json()["items"]
    return next(a for a in items if a["code"] == code)["id"]


def journal(client, h, code):
    return next(j["id"] for j in meta(client, h)["journals"] if j["code"] == code)


def entry(client, h, lines, day=D, jcode="OD", label="Test", **kw):
    body = {"journal_id": journal(client, h, jcode), "entry_date": day, "label": label, "lines": lines, **kw}
    return client.post(f"{P}/entries", json=body, headers=h)


def two(client, h, debit_code="601", credit_code="571", amount=1000, **kw):
    return [{"account_id": acc(client, h, debit_code), "debit": amount}, {"account_id": acc(client, h, credit_code), "credit": amount}]


# ── Plan comptable ────────────────────────────────────────────────────────

def test_plan_comptable_preload(client, sup):
    items = client.get(f"{P}/accounts", headers=sup).json()["items"]
    codes = {a["code"]: a for a in items}
    for c in "12345678":
        assert c in codes
    assert codes["411"]["label"] == "Clients" and codes["411"]["is_collective"]
    assert codes["401"]["label"] == "Fournisseurs, dettes en compte"
    assert codes["701"]["label"] == "Ventes de marchandises"
    assert codes["443"]["label"] == "État, TVA facturée"
    assert codes["41"]["is_header"] and not codes["411"]["is_header"]
    assert not any(c.startswith("9") and len(c) > 1 for c in codes)  # classe 9 : rien d'inventé
    assert [j["code"] for j in meta(client, sup)["journals"]] == ["AC", "AN", "BQ", "CA", "OD", "VT"]
    assert any(c["code"] == "XOF" and c["decimals"] == 0 for c in client.get(f"{P}/currencies", headers=sup).json()["items"])


def test_bootstrap_idempotent(client, sup):
    n = len(client.get(f"{P}/accounts", headers=sup).json()["items"])
    from app.services.accounting.chart import seed_reference
    with Session() as db:
        seed_reference(db.connection())
        db.commit()
    assert len(client.get(f"{P}/accounts", headers=sup).json()["items"]) == n


def test_custom_subaccount_and_header_refused(client, sup):
    r = client.post(f"{P}/accounts", json={"code": "6011", "label": "Achats de marchandises locales"}, headers=sup)
    assert r.status_code == 201
    assert client.post(f"{P}/accounts", json={"code": "6011", "label": "Doublon"}, headers=sup).status_code == 409
    r = entry(client, sup, [{"account_id": acc(client, sup, "60"), "debit": 5}, {"account_id": acc(client, sup, "571"), "credit": 5}])
    assert r.status_code == 422 and "regroupement" in r.json()["detail"]


# ── Partie double ─────────────────────────────────────────────────────────

def test_unbalanced_entry_refused(client, sup):
    lines = [{"account_id": acc(client, sup, "601"), "debit": 1000}, {"account_id": acc(client, sup, "571"), "credit": 900}]
    r = entry(client, sup, lines)
    assert r.status_code == 422 and "déséquilibrée" in r.json()["detail"]
    assert client.get(f"{P}/entries", headers=sup).json()["total"] == 0


def test_float_amounts_and_bad_lines_refused(client, sup):
    lines = [{"account_id": acc(client, sup, "601"), "debit": 10.5}, {"account_id": acc(client, sup, "571"), "credit": 10.5}]
    assert entry(client, sup, lines).status_code == 422
    both = [{"account_id": acc(client, sup, "601"), "debit": 5, "credit": 5}, {"account_id": acc(client, sup, "571"), "credit": 0}]
    assert entry(client, sup, both).status_code == 422
    assert entry(client, sup, [{"account_id": acc(client, sup, "601"), "debit": 5}]).status_code == 422


def test_collective_account_requires_matching_tier(client, sup):
    r = entry(client, sup, [{"account_id": acc(client, sup, "411"), "debit": 10}, {"account_id": acc(client, sup, "571"), "credit": 10}])
    assert r.status_code == 422 and "tiers" in r.json()["detail"]
    sup_t = client.post(f"{P}/tiers", json={"kind": "FOURNISSEUR", "name": "Four"}, headers=sup).json()
    r = entry(client, sup, [{"account_id": acc(client, sup, "411"), "tier_id": sup_t["id"], "debit": 10}, {"account_id": acc(client, sup, "571"), "credit": 10}])
    assert r.status_code == 422


def test_tier_auxiliary_account(client, sup):
    t = client.post(f"{P}/tiers", json={"kind": "CLIENT", "name": "Kofi SARL"}, headers=sup).json()
    t2 = client.post(f"{P}/tiers", json={"kind": "CLIENT", "name": "Ama SA"}, headers=sup).json()
    assert t["collective"] == "411" and t["code"] == "41100001" and t2["code"] == "41100002"
    s = client.post(f"{P}/tiers", json={"kind": "SALARIE", "name": "Esso"}, headers=sup).json()
    assert s["collective"] == "422"


# ── Cycle de vie, numérotation, immutabilité ──────────────────────────────

def test_draft_to_validated_numbering_without_gap(client, sup):
    ids = [entry(client, sup, two(client, sup)).json()["id"] for _ in range(3)]
    numbers = []
    for i in ids:
        r = client.post(f"{P}/entries/{i}/validate", headers=sup)
        assert r.status_code == 200
        numbers.append(r.json()["number"])
    assert numbers == [f"OD-{YEAR}-00000{n}" for n in (1, 2, 3)]
    # Une validation refusée ne consomme aucun numéro.
    bad = entry(client, sup, two(client, sup), day=f"{YEAR}-04-10").json()["id"]
    cli_lock = client.get(f"{P}/fiscal-years", headers=sup).json()["items"][0]["periods"][3]["id"]
    assert client.post(f"{P}/periods/{cli_lock}/lock", headers=sup).status_code == 200
    assert client.post(f"{P}/entries/{bad}/validate", headers=sup).status_code == 409
    ok = entry(client, sup, two(client, sup)).json()["id"]
    assert client.post(f"{P}/entries/{ok}/validate", headers=sup).json()["number"] == f"OD-{YEAR}-000004"
    assert all(c["ok"] for c in client.get(f"{P}/controls", headers=sup).json()["items"] if c["key"] in ("sequence", "balanced"))


def test_numbering_is_per_journal(client, sup):
    a = entry(client, sup, two(client, sup), jcode="OD").json()["id"]
    b = entry(client, sup, two(client, sup), jcode="BQ").json()["id"]
    assert client.post(f"{P}/entries/{a}/validate", headers=sup).json()["number"].startswith("OD-")
    assert client.post(f"{P}/entries/{b}/validate", headers=sup).json()["number"] == f"BQ-{YEAR}-000001"


def test_validated_entry_is_immutable(client, sup):
    e = entry(client, sup, two(client, sup)).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    body = {"journal_id": e["journal_id"], "entry_date": D, "label": "xx", "lines": two(client, sup, amount=1)}
    assert client.put(f"{P}/entries/{e['id']}", json=body, headers=sup).status_code == 409
    assert client.delete(f"{P}/entries/{e['id']}", headers=sup).status_code == 409
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=sup).status_code == 409
    # Garde-fou de l'ORM, même si une route l'oubliait.
    with Session() as db:
        row = db.get(AccEntry, e["id"])
        row.label = "falsifié"
        with pytest.raises(ImmutableEntryError):
            db.flush()
        db.rollback()
        line = db.query(AccEntryLine).filter(AccEntryLine.entry_id == e["id"]).first()
        line.debit = 999999
        with pytest.raises(ImmutableEntryError):
            db.flush()
        db.rollback()
        db.delete(db.get(AccEntry, e["id"]))
        with pytest.raises(ImmutableEntryError):
            db.flush()


def test_draft_can_be_edited_and_deleted(client, saisie):
    e = entry(client, saisie, two(client, saisie)).json()
    body = {"journal_id": e["journal_id"], "entry_date": D, "label": "Modifié", "lines": two(client, saisie, amount=2500)}
    r = client.put(f"{P}/entries/{e['id']}", json=body, headers=saisie)
    assert r.status_code == 200 and r.json()["total_debit"] == 2500
    assert client.delete(f"{P}/entries/{e['id']}", headers=saisie).status_code == 200


def test_reversal(client, sup):
    e = entry(client, sup, two(client, sup, amount=700)).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    r = client.post(f"{P}/entries/{e['id']}/reverse", json={"reason": "erreur de compte"}, headers=sup)
    assert r.status_code == 200
    rev = r.json()
    assert rev["source"] == "REVERSAL" and rev["reverses_entry_id"] == e["id"] and rev["number"] == f"OD-{YEAR}-000002"
    assert [(l["debit"], l["credit"]) for l in rev["lines"]] == [(0, 700), (700, 0)]
    assert client.get(f"{P}/entries/{e['id']}", headers=sup).json()["reversed_by_id"] == rev["id"]
    assert client.post(f"{P}/entries/{e['id']}/reverse", json={}, headers=sup).status_code == 409
    assert client.post(f"{P}/entries/{rev['id']}/reverse", json={}, headers=sup).status_code == 409
    bal = client.get(f"{P}/balance", headers=sup).json()
    assert all(r["balance_debit"] == 0 == r["balance_credit"] for r in bal["rows"]) and bal["balanced"]


def test_draft_cannot_be_reversed(client, sup):
    e = entry(client, sup, two(client, sup)).json()
    assert client.post(f"{P}/entries/{e['id']}/reverse", json={}, headers=sup).status_code == 409


# ── Périodes et exercices clos ────────────────────────────────────────────

def test_locked_period_refuses_entries(client, sup):
    fy = client.get(f"{P}/fiscal-years", headers=sup).json()["items"][0]
    march = next(p for p in fy["periods"] if p["start"] == f"{YEAR}-03-01")
    client.post(f"{P}/periods/{march['id']}/lock", headers=sup)
    r = entry(client, sup, two(client, sup))
    assert r.status_code == 409 and "verrouillée" in r.json()["detail"]
    client.post(f"{P}/periods/{march['id']}/unlock", headers=sup)
    assert entry(client, sup, two(client, sup)).status_code == 201


def test_period_locked_after_draft_blocks_validation(client, sup):
    e = entry(client, sup, two(client, sup)).json()
    fy = client.get(f"{P}/fiscal-years", headers=sup).json()["items"][0]
    march = next(p for p in fy["periods"] if p["start"] == f"{YEAR}-03-01")
    client.post(f"{P}/periods/{march['id']}/lock", headers=sup)
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=sup).status_code == 409


def test_no_entry_outside_any_fiscal_year(client, sup):
    assert entry(client, sup, two(client, sup), day="1999-01-01").status_code == 422


# ── Séparation des responsabilités et permissions ─────────────────────────

def test_segregation_author_cannot_validate_own_entry(client):
    h = _user("both@x.io", UserRole.ADMIN, ["accounting.view", "accounting.entry", "accounting.validate"])
    e = entry(client, h, two(client, h)).json()
    r = client.post(f"{P}/entries/{e['id']}/validate", headers=h)
    assert r.status_code == 403 and "Séparation" in r.json()["detail"]


def test_other_user_validates(client, saisie, valid):
    e = entry(client, saisie, two(client, saisie)).json()
    r = client.post(f"{P}/entries/{e['id']}/validate", headers=valid)
    assert r.status_code == 200 and r.json()["validated_by"] == "valid" and r.json()["created_by"] == "saisie"


def test_super_admin_exemption_is_audited(client, sup):
    e = entry(client, sup, two(client, sup)).json()
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=sup).status_code == 200
    with Session() as db:
        log = db.query(AuditLog).filter(AuditLog.action == "acc_entry_validate").one()
        assert log.changes["super_admin_exemption"] is True


def test_entry_user_cannot_validate_nor_close_nor_configure(client, saisie):
    e = entry(client, saisie, two(client, saisie)).json()
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=saisie).status_code == 403
    assert client.post(f"{P}/entries/{e['id']}/reverse", json={}, headers=saisie).status_code == 403
    fy = client.get(f"{P}/fiscal-years", headers=saisie).json()["items"][0]
    assert client.post(f"{P}/closing/{fy['id']}/close", headers=saisie).status_code == 403
    assert client.post(f"{P}/periods/{fy['periods'][0]['id']}/lock", headers=saisie).status_code == 403
    assert client.post(f"{P}/accounts", json={"code": "6019", "label": "Autre"}, headers=saisie).status_code == 403
    assert client.post(f"{P}/tiers", json={"kind": "CLIENT", "name": "X"}, headers=saisie).status_code == 403


@pytest.mark.parametrize("role", [UserRole.SUPPORT, UserRole.VIEWER, UserRole.AI_OPERATOR, UserRole.USER])
def test_other_roles_forbidden(client, role):
    h = _user(f"{role.value}@x.io", role)
    for path in ("/meta", "/accounts", "/balance", "/entries", "/reports/dashboard", "/audit"):
        assert client.get(P + path, headers=h).status_code == 403, path
    assert client.post(f"{P}/entries", json={"journal_id": 1, "entry_date": D, "label": "xx", "lines": []}, headers=h).status_code == 403


def test_unauthenticated_refused(client):
    assert client.get(f"{P}/meta").status_code == 401


def test_admin_role_has_all_accounting_permissions(client):
    h = _user("adm@x.io", UserRole.ADMIN)
    assert client.get(f"{P}/meta", headers=h).status_code == 200


def test_every_action_is_audited(client, saisie, valid, sup):
    e = entry(client, saisie, two(client, saisie)).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=valid)
    client.post(f"{P}/entries/{e['id']}/reverse", json={"reason": "t"}, headers=valid)
    actions = [a["action"] for a in client.get(f"{P}/audit", headers=sup).json()["items"]]
    assert {"acc_entry_create", "acc_entry_validate", "acc_entry_reverse"} <= set(actions)


# ── Ventes, achats, règlements, lettrage ──────────────────────────────────

def _tiers_admin():
    with Session() as db:
        u = db.query(User).filter(User.email == "tiers@x.io").first()
        uid = u.id if u else None
    return console_bearer(Session, uid) if uid else _user("tiers@x.io", UserRole.SUPER_ADMIN)


def make_invoice(client, h, kind="INVOICE", tier_kind="CLIENT", ht=100000, vat=18, account="701", day=D, **kw):
    tier = client.post(f"{P}/tiers", json={"kind": tier_kind, "name": f"{tier_kind} {ht}"}, headers=_tiers_admin()).json() \
        if "tier_id" not in kw else {"id": kw.pop("tier_id")}
    body = {"kind": kind, "tier_id": tier["id"], "invoice_date": day,
            "lines": [{"label": "Prestation", "quantity": "1", "unit_price": ht, "account_id": acc(client, h, account), "vat_rate": vat}], **kw}
    return client.post(f"{P}/invoices", json=body, headers=h)


def test_sale_invoice_generates_balanced_entry(client, saisie, valid):
    r = make_invoice(client, saisie)
    assert r.status_code == 201
    inv = r.json()
    assert (inv["total_ht"], inv["total_vat"], inv["total_ttc"]) == (100000, 18000, 118000) and inv["status"] == "DRAFT"
    v = client.post(f"{P}/invoices/{inv['id']}/validate", headers=valid)
    assert v.status_code == 200 and v.json()["number"] == f"VT-{YEAR}-000001"
    e = client.get(f"{P}/invoices/{inv['id']}", headers=valid).json()["entry"]
    by = {l["account"]: (l["debit"], l["credit"]) for l in e["lines"]}
    assert by == {"411": (118000, 0), "701": (0, 100000), "4431": (0, 18000)}
    assert e["status"] == "VALIDATED" and e["source"] == "SALE"


def test_invoice_validation_segregation(client):
    h = _user("fact@x.io", UserRole.ADMIN, ["accounting.view", "accounting.entry", "accounting.validate"])
    inv = make_invoice(client, h).json()
    assert client.post(f"{P}/invoices/{inv['id']}/validate", headers=h).status_code == 403


def test_invoice_payment_and_lettering(client, saisie, valid):
    inv = make_invoice(client, saisie).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=valid)
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque A"}, headers=valid)
    assert bank.status_code == 403  # réglages
    sup = _user("s2@x.io", UserRole.SUPER_ADMIN)
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque A"}, headers=sup).json()
    assert bank["account"] == "5211"
    p1 = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 50000, "treasury_account_id": bank["id"],
                                            "invoice_id": inv["id"]}, headers=saisie).json()
    assert client.post(f"{P}/payments/{p1['id']}/validate", headers=saisie).status_code == 403
    assert client.post(f"{P}/payments/{p1['id']}/validate", headers=valid).status_code == 200
    got = client.get(f"{P}/invoices/{inv['id']}", headers=valid).json()
    assert got["paid"] == 50000 and got["status"] == "VALIDATED" and got["remaining"] == 68000
    # Trop payer : refusé.
    assert client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 70000, "treasury_account_id": bank["id"],
                                              "invoice_id": inv["id"]}, headers=saisie).status_code == 422
    p2 = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 68000, "treasury_account_id": bank["id"],
                                            "invoice_id": inv["id"]}, headers=saisie).json()
    client.post(f"{P}/payments/{p2['id']}/validate", headers=valid)
    got = client.get(f"{P}/invoices/{inv['id']}", headers=valid).json()
    assert got["status"] == "PAID" and got["remaining"] == 0
    led = client.get(f"{P}/ledger", params={"tier_id": got["tier_id"]}, headers=valid).json()
    assert led["balance"] == 0 and len({r["lettering"] for r in led["rows"]}) == 1 and led["rows"][0]["lettering"]
    assert client.get(f"{P}/treasury", headers=valid).json()["total"] == 118000
    assert client.get(f"{P}/aged-balance", headers=valid).json()["rows"] == []


def test_purchase_invoice_and_payment(client, sup):
    inv = make_invoice(client, sup, kind="PURCHASE", tier_kind="FOURNISSEUR", ht=200000, account="604").json()
    v = client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup).json()
    assert v["number"].startswith("AC-")
    e = client.get(f"{P}/invoices/{inv['id']}", headers=sup).json()["entry"]
    by = {l["account"]: (l["debit"], l["credit"]) for l in e["lines"]}
    assert by == {"401": (0, 236000), "604": (200000, 0), "4452": (36000, 0)}
    bank = client.post(f"{P}/treasury", json={"kind": "CASH", "label": "Caisse"}, headers=sup).json()
    assert bank["account"] == "5711"
    p = client.post(f"{P}/payments", json={"kind": "DISBURSEMENT", "payment_date": D, "amount": 236000, "treasury_account_id": bank["id"],
                                           "invoice_id": inv["id"]}, headers=sup).json()
    client.post(f"{P}/payments/{p['id']}/validate", headers=sup)
    assert client.get(f"{P}/invoices/{inv['id']}", headers=sup).json()["status"] == "PAID"
    # Mauvais sens refusé
    inv2 = make_invoice(client, sup, kind="PURCHASE", tier_kind="FOURNISSEUR", account="604").json()
    client.post(f"{P}/invoices/{inv2['id']}/validate", headers=sup)
    bad = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 10, "treasury_account_id": bank["id"],
                                             "invoice_id": inv2["id"]}, headers=sup)
    assert bad.status_code == 422


def test_credit_note_and_cancel(client, sup):
    inv = make_invoice(client, sup).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    cn = make_invoice(client, sup, kind="CREDIT_NOTE", ht=10000, tier_id=inv["tier_id"]).json()
    client.post(f"{P}/invoices/{cn['id']}/validate", headers=sup)
    e = client.get(f"{P}/invoices/{cn['id']}", headers=sup).json()["entry"]
    by = {l["account"]: (l["debit"], l["credit"]) for l in e["lines"]}
    assert by == {"411": (0, 11800), "701": (10000, 0), "4431": (1800, 0)}
    c = client.post(f"{P}/invoices/{inv['id']}/cancel", json={"reason": "erreur"}, headers=sup)
    assert c.status_code == 200 and c.json()["status"] == "CANCELED"
    assert client.get(f"{P}/ledger", params={"tier_id": inv["tier_id"]}, headers=sup).json()["rows"][0]["lettering"]


def test_cancel_refused_when_paid(client, sup):
    inv = make_invoice(client, sup).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque B"}, headers=sup).json()
    p = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 1000, "treasury_account_id": bank["id"],
                                           "invoice_id": inv["id"]}, headers=sup).json()
    client.post(f"{P}/payments/{p['id']}/validate", headers=sup)
    assert client.post(f"{P}/invoices/{inv['id']}/cancel", json={}, headers=sup).status_code == 409


def test_invoice_rounding_vat_integer(client, sup):
    r = make_invoice(client, sup, ht=333, vat=18)
    assert r.json()["total_vat"] == 60 and r.json()["total_ttc"] == 393  # 59,94 → 60
    assert make_invoice(client, sup, ht=100, vat="19.25").json()["total_vat"] == 19


def test_quote_flow(client, sup):
    q = make_invoice(client, sup, kind="QUOTE").json()
    assert client.post(f"{P}/invoices/{q['id']}/validate", headers=sup).status_code == 409
    s = client.post(f"{P}/invoices/{q['id']}/send", headers=sup).json()
    assert s["number"] == f"DEV-{YEAR}-000001" and s["status"] == "SENT"
    inv = client.post(f"{P}/invoices/{q['id']}/convert", headers=sup).json()
    assert inv["kind"] == "INVOICE" and inv["total_ttc"] == 118000 and inv["origin_id"] == q["id"]
    assert client.get(f"{P}/entries", headers=sup).json()["total"] == 0  # un devis ne comptabilise rien


def test_advance_applied_to_invoice(client, sup):
    inv = make_invoice(client, sup).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque B"}, headers=sup).json()
    adv = client.post(f"{P}/payments", json={"kind": "ADVANCE_IN", "payment_date": D, "amount": 118000, "treasury_account_id": bank["id"],
                                             "tier_id": inv["tier_id"]}, headers=sup).json()
    client.post(f"{P}/payments/{adv['id']}/validate", headers=sup)
    r = client.post(f"{P}/invoices/{inv['id']}/apply-advance", json={"payment_id": adv["id"]}, headers=sup)
    assert r.status_code == 200 and r.json()["status"] == "PAID"
    bal = client.get(f"{P}/balance", headers=sup).json()
    by = {x["code"]: x for x in bal["rows"]}
    assert by["4191"]["balance_debit"] == 0 == by["4191"]["balance_credit"] and by["411"]["balance_debit"] == 0 == by["411"]["balance_credit"]


def test_transfer_via_585(client, sup):
    a = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque A"}, headers=sup).json()
    b = client.post(f"{P}/treasury", json={"kind": "CASH", "label": "Caisse C"}, headers=sup).json()
    t = client.post(f"{P}/payments", json={"kind": "TRANSFER", "payment_date": D, "amount": 5000, "treasury_account_id": a["id"],
                                           "to_treasury_account_id": b["id"]}, headers=sup).json()
    client.post(f"{P}/payments/{t['id']}/validate", headers=sup)
    items = {i["label"]: i["balance"] for i in client.get(f"{P}/treasury", headers=sup).json()["items"]}
    assert items == {"Banque A": -5000, "Caisse C": 5000}
    by = {x["code"]: x for x in client.get(f"{P}/balance", headers=sup).json()["rows"]}
    assert by["585"]["balance_debit"] == 0 == by["585"]["balance_credit"]
    same = client.post(f"{P}/payments", json={"kind": "TRANSFER", "payment_date": D, "amount": 5, "treasury_account_id": a["id"],
                                              "to_treasury_account_id": a["id"]}, headers=sup)
    assert same.status_code == 422


def test_manual_and_auto_lettering(client, sup):
    t = client.post(f"{P}/tiers", json={"kind": "CLIENT", "name": "Lettre"}, headers=sup).json()
    c411 = acc(client, sup, "411")
    for amount, side in ((5000, "debit"), (5000, "credit"), (700, "debit"), (300, "credit")):
        lines = [{"account_id": c411, "tier_id": t["id"], side: amount},
                 {"account_id": acc(client, sup, "701" if side == "credit" else "571"), ("debit" if side == "credit" else "credit"): amount}]
        e = entry(client, sup, lines).json()
        client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    res = client.post(f"{P}/lettering/auto", json={"tier_id": t["id"]}, headers=sup).json()
    assert res["by_amount"] == 1
    rest = client.get(f"{P}/lettering/lines", params={"tier_id": t["id"]}, headers=sup).json()["items"]
    assert sorted((l["debit"], l["credit"]) for l in rest) == [(0, 300), (700, 0)]
    # Lettrage manuel déséquilibré refusé.
    bad = client.post(f"{P}/lettering", json={"line_ids": [l["id"] for l in rest]}, headers=sup)
    assert bad.status_code == 422 and "solde nul" in bad.json()["detail"]
    ages = client.get(f"{P}/aged-balance", headers=sup).json()
    assert ages["totals"]["total"] == 400


def test_manual_lettering_and_unletter(client, sup):
    t = client.post(f"{P}/tiers", json={"kind": "CLIENT", "name": "Mensah"}, headers=sup).json()
    ids = []
    for side, amount in (("debit", 900), ("credit", 900)):
        other = acc(client, sup, "571" if side == "debit" else "701")
        lines = [{"account_id": acc(client, sup, "411"), "tier_id": t["id"], side: amount},
                 {"account_id": other, "credit" if side == "debit" else "debit": amount}]
        e = entry(client, sup, lines, reference=None).json()
        client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    lines = client.get(f"{P}/lettering/lines", params={"tier_id": t["id"]}, headers=sup).json()["items"]
    code = client.post(f"{P}/lettering", json={"line_ids": [l["id"] for l in lines]}, headers=sup).json()["code"]
    assert client.get(f"{P}/lettering/lines", params={"tier_id": t["id"]}, headers=sup).json()["items"] == []
    assert client.delete(f"{P}/lettering/{code}", headers=sup).json()["lines"] == 2


# ── États : balance, bilan, résultat ──────────────────────────────────────

def scenario(client, sup):
    """Capital, achat d'immobilisation, vente, achat, charge, paiements."""
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "BQ"}, headers=sup).json()
    entry_ok = lambda lines, **k: client.post(f"{P}/entries/{entry(client, sup, lines, **k).json()['id']}/validate", headers=sup)
    a = lambda c: acc(client, sup, c)
    entry_ok([{"account_id": a("5211"), "debit": 5_000_000}, {"account_id": a("101"), "credit": 5_000_000}], jcode="AN", label="Capital")
    entry_ok([{"account_id": a("244"), "debit": 1_200_000}, {"account_id": a("5211"), "credit": 1_200_000}], label="Matériel")
    inv = make_invoice(client, sup, ht=1_000_000).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    pur = make_invoice(client, sup, kind="PURCHASE", tier_kind="FOURNISSEUR", ht=400_000, account="601").json()
    client.post(f"{P}/invoices/{pur['id']}/validate", headers=sup)
    entry_ok([{"account_id": a("622"), "debit": 150_000}, {"account_id": a("5211"), "credit": 150_000}], label="Loyer")
    p = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": D, "amount": 500_000, "treasury_account_id": bank["id"],
                                           "invoice_id": inv["id"]}, headers=sup).json()
    client.post(f"{P}/payments/{p['id']}/validate", headers=sup)
    return inv, pur


def test_trial_balance_balanced(client, sup):
    scenario(client, sup)
    for aux in (False, True):
        bal = client.get(f"{P}/balance", params={"auxiliary": aux}, headers=sup).json()
        assert bal["balanced"] and bal["rows"]
        t = bal["totals"]
        assert aux or t["debit"] + t["open_debit"] == t["credit"] + t["open_credit"]
    gen = client.get(f"{P}/balance", headers=sup).json()
    assert gen["totals"]["balance_debit"] == gen["totals"]["balance_credit"]
    csv = client.get(f"{P}/balance", params={"format": "csv"}, headers=sup)
    assert csv.headers["content-type"].startswith("text/csv") and "TOTAL" in csv.text


def test_balance_sheet_balances_with_result(client, sup):
    scenario(client, sup)
    inc = client.get(f"{P}/reports/income-statement", headers=sup).json()
    # produits 1 000 000 − achats 400 000 − loyer 150 000
    assert inc["result"] == 450_000 and inc["check"] and inc["revenue"] == 1_000_000
    assert inc["operating"] == 450_000
    bs = client.get(f"{P}/reports/balance-sheet", headers=sup).json()
    assert bs["balanced"] and bs["total_assets"] == bs["total_liabilities"] and bs["result"] == 450_000
    equity = next(s for s in bs["liabilities"] if s["title"].startswith("Capitaux"))
    assert next(i for i in equity["items"] if i["label"] == "Capital")["amount"] == 5_000_000
    assert client.get(f"{P}/reports/balance-sheet", params={"format": "csv"}, headers=sup).status_code == 200
    assert client.get(f"{P}/reports/income-statement", params={"format": "csv"}, headers=sup).status_code == 200


def test_balance_sheet_with_loss_and_overdraft(client, sup):
    client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque X"}, headers=sup)
    a = lambda c: acc(client, sup, c)
    e = entry(client, sup, [{"account_id": a("622"), "debit": 80_000}, {"account_id": a("5211"), "credit": 80_000}]).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    bs = client.get(f"{P}/reports/balance-sheet", headers=sup).json()
    assert bs["balanced"] and bs["result"] == -80_000


def test_year_closing_and_opening(client, sup):
    scenario(client, sup)
    fy = client.get(f"{P}/fiscal-years", headers=sup).json()["items"][0]
    chk = client.get(f"{P}/closing/{fy['id']}/checks", headers=sup).json()
    assert chk["provisional_result"] == 450_000 and not any(i["level"] == "blocking" for i in chk["issues"])
    draft = entry(client, sup, two(client, sup)).json()
    assert client.post(f"{P}/closing/{fy['id']}/close", headers=sup).status_code == 409  # brouillon bloquant
    client.delete(f"{P}/entries/{draft['id']}", headers=sup)
    res = client.post(f"{P}/closing/{fy['id']}/close", headers=sup)
    assert res.status_code == 200 and res.json()["result"] == 450_000
    # Exercice clos : plus d'écriture, résultat viré en 131, états toujours lisibles.
    assert entry(client, sup, two(client, sup)).status_code == 409
    by = {r["code"]: r for r in client.get(f"{P}/balance", params={"fiscal_year_id": fy["id"]}, headers=sup).json()["rows"]}
    assert by["131"]["balance_credit"] == 450_000 and "701" in by and by["701"]["balance_credit"] == 0
    inc = client.get(f"{P}/reports/income-statement", params={"fiscal_year_id": fy["id"]}, headers=sup).json()
    assert inc["result"] == 450_000
    bs = client.get(f"{P}/reports/balance-sheet", params={"fiscal_year_id": fy["id"]}, headers=sup).json()
    assert bs["balanced"] and bs["result"] == 450_000
    # À-nouveaux dans l'exercice suivant : classes 1-5 reportées, gestion remise à zéro.
    nxt = [f for f in client.get(f"{P}/fiscal-years", headers=sup).json()["items"] if f["id"] != fy["id"]][0]
    nb = client.get(f"{P}/balance", params={"fiscal_year_id": nxt["id"]}, headers=sup).json()
    assert nb["balanced"] and {r["code"] for r in nb["rows"]} >= {"101", "131", "244"}
    assert not any(r["code"][0] in "678" for r in nb["rows"])
    nbs = client.get(f"{P}/reports/balance-sheet", params={"fiscal_year_id": nxt["id"]}, headers=sup).json()
    assert nbs["balanced"] and nbs["total_assets"] == bs["total_assets"] and nbs["result"] == 450_000
    # Les lignes des tiers sont reportées par tiers.
    assert any(r["code"].startswith("41100") for r in client.get(f"{P}/balance", params={"fiscal_year_id": nxt["id"], "auxiliary": True}, headers=sup).json()["rows"])
    assert client.post(f"{P}/closing/{fy['id']}/close", headers=sup).status_code == 409


# ── TVA ───────────────────────────────────────────────────────────────────

def test_vat_return(client, sup):
    scenario(client, sup)
    r = client.get(f"{P}/reports/vat", params={"start": f"{YEAR}-01-01", "end": f"{YEAR}-12-31"}, headers=sup).json()
    assert r["total_collected"] == 180_000 and r["total_deductible"] == 72_000
    assert r["vat_due"] == 108_000 and r["vat_credit"] == 0 and r["sales_ht"] == 1_000_000
    assert client.get(f"{P}/reports/vat", params={"start": f"{YEAR+1}-01-01", "end": f"{YEAR+1}-01-31"}, headers=sup).json()["vat_due"] == 0
    assert client.get(f"{P}/reports/vat", params={"start": f"{YEAR}-01-01", "end": f"{YEAR}-12-31", "format": "csv"}, headers=sup).status_code == 200


def test_vat_credit(client, sup):
    inv = make_invoice(client, sup, kind="PURCHASE", tier_kind="FOURNISSEUR", ht=100_000, account="604").json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    r = client.get(f"{P}/reports/vat", params={"start": f"{YEAR}-01-01", "end": f"{YEAR}-12-31"}, headers=sup).json()
    assert r["vat_due"] == 0 and r["vat_credit"] == 18_000


# ── Immobilisations ───────────────────────────────────────────────────────

def test_asset_straight_line_schedule_and_depreciation_entry(client, saisie, valid, sup):
    body = {"code": "VEH-1", "label": "Camionnette", "acquisition_date": f"{YEAR}-01-01", "service_date": f"{YEAR}-01-10", "cost": 1_000_000,
            "residual_value": 100_000, "life_months": 36, "asset_account_id": acc(client, sup, "245")}
    assert client.post(f"{P}/assets", json=body, headers=saisie).status_code == 403
    a = client.post(f"{P}/assets", json=body, headers=sup).json()
    sched = a["schedule"]
    assert len(sched) == 36 and sum(s["amount"] for s in sched) == 900_000 and sched[0]["amount"] == 25_000
    assert sched[0]["period"] == f"{YEAR}-01-01"
    r = client.post(f"{P}/assets/depreciation/run", json={"through": f"{YEAR}-03-31"}, headers=saisie).json()
    e = r["entry"]
    assert e["status"] == "DRAFT" and e["total_debit"] == 75_000 == e["total_credit"] and e["source"] == "DEPRECIATION"
    assert {l["account"] for l in e["lines"]} == {"6813", "284"}
    # Pas de doublon : relancé, plus rien à comptabiliser.
    assert client.post(f"{P}/assets/depreciation/run", json={"through": f"{YEAR}-03-31"}, headers=saisie).json()["entry"] is None
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=saisie).status_code == 403
    assert client.post(f"{P}/entries/{e['id']}/validate", headers=valid).status_code == 200
    got = client.get(f"{P}/assets", params={"as_of": f"{YEAR}-03-31"}, headers=valid).json()
    assert got["items"][0]["depreciated"] == 75_000 and got["items"][0]["net"] == 925_000 and got["items"][0]["posted"] == 75_000


def test_asset_validation(client, sup):
    base = {"code": "X", "label": "Bien", "acquisition_date": D, "service_date": D, "cost": 1000, "residual_value": 1000,
            "life_months": 12, "asset_account_id": acc(client, sup, "244")}
    assert client.post(f"{P}/assets", json=base, headers=sup).status_code == 422
    assert client.post(f"{P}/assets", json={**base, "residual_value": 0, "cost": 10.5}, headers=sup).status_code == 422
    assert client.post(f"{P}/assets", json={**base, "residual_value": 0, "asset_account_id": acc(client, sup, "601")}, headers=sup).status_code == 422


# ── Rapprochement bancaire ────────────────────────────────────────────────

def test_bank_reconciliation_csv(client, sup):
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "BQ"}, headers=sup).json()
    a = lambda c: acc(client, sup, c)
    for lines, label in (([{"account_id": a("5211"), "debit": 250_000}, {"account_id": a("101"), "credit": 250_000}], "Apport"),
                         ([{"account_id": a("622"), "debit": 40_000}, {"account_id": a("5211"), "credit": 40_000}], "Loyer")):
        e = entry(client, sup, lines, label=label, day=f"{YEAR}-03-10").json()
        client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    csv = f"date;libellé;montant;référence\n12/03/{YEAR};VIR APPORT;250000;R1\n{YEAR}-03-14;PRLV LOYER;-40000;R2\n{YEAR}-03-15;FRAIS;-1500;\n"
    st = client.post(f"{P}/bank/statements/import", json={"treasury_account_id": bank["id"], "label": "Mars", "content": csv}, headers=sup)
    assert st.status_code == 201 and st.json()["lines"] == 3
    det = client.get(f"{P}/bank/statements/{st.json()['id']}", headers=sup).json()
    assert det["ledger_balance"] == 210_000 and len(det["ledger_unmatched"]) == 2
    first, second, third = det["items"]
    cand = client.get(f"{P}/bank/lines/{first['id']}/candidates", headers=sup).json()["items"]
    assert len(cand) == 1 and cand[0]["amount"] == 250_000
    assert client.post(f"{P}/bank/lines/{first['id']}/match", json={"entry_line_id": cand[0]["id"]}, headers=sup).status_code == 200
    assert client.post(f"{P}/bank/lines/{second['id']}/match", json={"entry_line_id": cand[0]["id"]}, headers=sup).status_code == 422
    assert client.get(f"{P}/bank/lines/{third['id']}/candidates", headers=sup).json()["items"] == []
    det = client.get(f"{P}/bank/statements/{st.json()['id']}", headers=sup).json()
    assert det["matched"] == 1 and len(det["ledger_unmatched"]) == 1
    assert client.delete(f"{P}/bank/lines/{first['id']}/match", headers=sup).status_code == 200


def test_bank_import_errors(client, sup):
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "BQ"}, headers=sup).json()
    for content in ("date;libellé;montant\nhier;x;5\n", "date;libellé;montant\n01/01/2026;x;12,5\n", "foo;bar\n1;2\n"):
        r = client.post(f"{P}/bank/statements/import", json={"treasury_account_id": bank["id"], "label": "x", "content": content}, headers=sup)
        assert r.status_code == 422, content
    assert client.get(f"{P}/bank/statements", headers=sup).json()["items"] == []


# ── Divers : récurrentes, tableau de bord, centres de coûts, devises ──────

def test_recurring_entries_generate_drafts(client, saisie):
    lines = [{"account_id": acc(client, saisie, "622"), "debit": 60000}, {"account_id": acc(client, saisie, "571"), "credit": 60000}]
    r = client.post(f"{P}/recurring", json={"label": "Loyer", "journal_id": journal(client, saisie, "OD"), "next_date": f"{YEAR}-01-05",
                                            "day_of_month": 5, "lines": lines}, headers=saisie)
    assert r.status_code == 201
    run = client.post(f"{P}/recurring/run", params={"upto": f"{YEAR}-03-31"}, headers=saisie).json()
    assert run["created"] == 3
    drafts = client.get(f"{P}/entries", params={"status": "DRAFT"}, headers=saisie).json()
    assert drafts["total"] == 3 and all(e["source"] == "RECURRING" for e in drafts["items"])
    assert client.post(f"{P}/recurring/run", params={"upto": f"{YEAR}-03-31"}, headers=saisie).json()["created"] == 0
    bad = [{"account_id": acc(client, saisie, "622"), "debit": 1}, {"account_id": acc(client, saisie, "571"), "credit": 2}]
    assert client.post(f"{P}/recurring", json={"label": "x", "journal_id": journal(client, saisie, "OD"), "next_date": D, "lines": bad}, headers=saisie).status_code == 422


def test_dashboard_numbers(client, sup):
    scenario(client, sup)
    d = client.get(f"{P}/reports/dashboard", headers=sup).json()
    assert d["revenue"] == 1_000_000 and d["expenses"] == 550_000 and d["result"] == 450_000
    assert d["treasury_total"] == 5_000_000 - 1_200_000 - 150_000 + 500_000
    assert d["receivables"] == 1_180_000 - 500_000 and d["payables"] == 472_000
    assert sum(m["revenue"] for m in d["monthly"]) == 1_000_000


def test_cost_centers(client, sup):
    cc = client.post(f"{P}/cost-centers", json={"code": "ABJ", "label": "Agence Abidjan"}, headers=sup).json()
    lines = [{"account_id": acc(client, sup, "622"), "debit": 9000, "cost_center_id": cc["id"]}, {"account_id": acc(client, sup, "571"), "credit": 9000}]
    e = entry(client, sup, lines).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    rep = client.get(f"{P}/cost-centers", headers=sup).json()["items"]
    assert rep[0]["code"] == "ABJ" and rep[0]["expenses"] == 9000 and rep[0]["result"] == -9000


def test_currencies_and_conversion(client, sup):
    assert client.post(f"{P}/rates", json={"currency": "EUR", "rate_date": D, "rate": "655.957"}, headers=sup).status_code == 201
    assert client.post(f"{P}/rates", json={"currency": "XOF", "rate_date": D, "rate": "1"}, headers=sup).status_code == 422
    r = client.get(f"{P}/convert", params={"amount": "100", "from": "EUR", "to": "XOF"}, headers=sup).json()
    assert r == {"amount": "65596", "currency": "XOF"}
    assert client.get(f"{P}/convert", params={"amount": "1", "from": "USD"}, headers=sup).status_code == 404


def test_vat_rates_and_settings(client, sup):
    assert client.post(f"{P}/vat-rates", json={"country": "CM", "label": "TVA Cameroun", "rate": "19.25", "is_default": True}, headers=sup).status_code == 201
    rates = client.get(f"{P}/vat-rates", headers=sup).json()["items"]
    assert any(r["country"] == "CM" and r["rate"] == 19.25 for r in rates) and any(r["rate"] == 18 and r["is_default"] for r in rates)
    assert client.put(f"{P}/settings", json={"vat_collected_account": "9999"}, headers=sup).status_code == 422
    assert client.put(f"{P}/settings", json={"vat_collected_account": "4432"}, headers=sup).json()["vat_collected_account"] == "4432"
    inv = make_invoice(client, sup).json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    e = client.get(f"{P}/invoices/{inv['id']}", headers=sup).json()["entry"]
    assert "4432" in {l["account"] for l in e["lines"]}


def test_fiscal_year_overlap_refused(client, sup):
    r = client.post(f"{P}/fiscal-years", json={"start": f"{YEAR}-06-01", "end": f"{YEAR+1}-05-31"}, headers=sup)
    assert r.status_code == 409
    assert client.post(f"{P}/fiscal-years", json={"start": f"{YEAR+1}-01-01", "end": f"{YEAR+1}-12-31"}, headers=sup).status_code == 201


def test_attachments_use_media(client, sup):
    from app.models import MediaAsset
    e = entry(client, sup, two(client, sup)).json()
    with Session() as db:
        uid = db.query(User).filter(User.email == "super@x.io").one().id
        m = MediaAsset(uploader_id=uid, storage_path="x.pdf", original_filename="facture.pdf", mime_type="application/pdf", size_bytes=10)
        db.add(m); db.commit(); mid = m.id
    r = client.post(f"{P}/attachments", json={"media_id": mid, "entry_id": e["id"]}, headers=sup)
    assert r.status_code == 201
    assert client.get(f"{P}/attachments", params={"entry_id": e["id"]}, headers=sup).json()["items"][0]["filename"] == "facture.pdf"
    assert client.post(f"{P}/attachments", json={"media_id": 99999, "entry_id": e["id"]}, headers=sup).status_code == 404
    assert client.get(f"{P}/entries/{e['id']}", headers=sup).json()["attachments"] == 1


def test_controls_flag_self_validation(client, sup):
    e = entry(client, sup, two(client, sup)).json()
    client.post(f"{P}/entries/{e['id']}/validate", headers=sup)
    items = {c["key"]: c for c in client.get(f"{P}/controls", headers=sup).json()["items"]}
    assert items["self_validated"]["count"] == 1 and not items["self_validated"]["ok"] and items["balanced"]["ok"]


def test_aged_balance_partial_payment_reduces_overdue(client, sup):
    inv = make_invoice(client, sup, ht=100_000, day=f"{YEAR}-01-10").json()
    client.post(f"{P}/invoices/{inv['id']}/validate", headers=sup)
    bank = client.post(f"{P}/treasury", json={"kind": "BANK", "label": "Banque Z"}, headers=sup).json()
    p = client.post(f"{P}/payments", json={"kind": "RECEIPT", "payment_date": f"{YEAR}-01-20", "amount": 40_000,
                                           "treasury_account_id": bank["id"], "invoice_id": inv["id"]}, headers=sup).json()
    client.post(f"{P}/payments/{p['id']}/validate", headers=sup)
    ages = client.get(f"{P}/aged-balance", params={"as_of": f"{YEAR}-12-01"}, headers=sup).json()
    assert ages["totals"]["total"] == 78_000 and ages["totals"]["d90p"] == 78_000 and ages["totals"]["not_due"] == 0
    d = client.get(f"{P}/reports/dashboard", headers=sup).json()
    assert d["receivables"] == 78_000 and d["receivables_overdue"] <= d["receivables"]
