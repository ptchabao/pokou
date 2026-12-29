"""Le site pokou.app repris de la maquette pokou-site (app/vitrine/), ses pages
légales générées depuis app/legal/, et l'inscription « Me prévenir de la
sortie » (POST /api/inscription)."""
import re
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.database import Base, get_db
from app.main import app
from app.models.site_inscription import SiteInscription

SITE = {"host": "pokou.app"}
VITRINE = Path(__file__).resolve().parents[1] / "app" / "vitrine"
LEGAL_PAGES = ("cgu.html", "cgv.html", "confidentialite.html")
TYPES = {".css": "text/css", ".js": "text/javascript", ".woff2": "font/woff2", ".svg": "image/svg+xml",
         ".webp": "image/webp", ".png": "image/png", ".jpg": "image/jpeg", ".mp4": "video/mp4",
         ".txt": "text/plain"}

engine = create_engine("sqlite:///./test_pokou_site_v2.db", connect_args={"check_same_thread": False})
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
    else:
        app.dependency_overrides.pop(get_db, None)
    Base.metadata.drop_all(bind=engine)


def _rows():
    db = Session()
    try:
        return [(r.email, r.source) for r in db.query(SiteInscription).order_by(SiteInscription.id)]
    finally:
        db.close()


# ── Accueil et fichiers ─────────────────────────────────────────────────

def test_root_serves_the_new_home_page(client):
    response = client.get("/", headers=SITE)
    assert response.status_code == 200 and "text/html" in response.headers["content-type"]
    assert response.content == (VITRINE / "index.html").read_bytes()
    assert '<link rel="stylesheet" href="assets/css/pokou.css">' in response.text
    assert response.headers["cache-control"] == "no-cache"
    assert client.get("/index.html", headers=SITE).content == response.content


def test_store_badges_link_to_the_published_app(client):
    home = client.get("/", headers=SITE).text
    assert home.count('<span class="stores-titre">Disponible sur</span>') == 2
    assert "Bientôt disponible sur" not in home
    assert home.count('<a href="https://play.google.com/store/apps/details?id=com.pokou.pokou">'
                      '<img src="assets/img/stores/google-play.png"') == 2
    assert home.count('<a href="https://apps.apple.com/app/id6839792695">'
                      '<img src="assets/img/stores/app-store.png"') == 2


def test_every_asset_is_served_with_its_type(client):
    files = [p for p in (VITRINE / "assets").rglob("*") if p.is_file()]
    assert len(files) >= 30
    for path in files:
        url = "/" + path.relative_to(VITRINE).as_posix()
        response = client.get(url, headers=SITE)
        assert response.status_code == 200, url
        assert response.headers["content-type"].startswith(TYPES[path.suffix]), url
        assert response.headers["x-content-type-options"] == "nosniff"
        assert int(response.headers["content-length"]) == path.stat().st_size, url
        assert "max-age" in response.headers["cache-control"], url


def test_the_film_is_served_by_ranges(client):
    size = (VITRINE / "assets/video/film-pokou.mp4").stat().st_size
    full = client.head("/assets/video/film-pokou.mp4", headers=SITE)
    assert full.headers["accept-ranges"] == "bytes"
    part = client.get("/assets/video/film-pokou.mp4", headers={**SITE, "range": "bytes=1000-1999"})
    assert part.status_code == 206
    assert part.headers["content-range"] == f"bytes 1000-1999/{size}"
    assert len(part.content) == 1000
    assert part.content == (VITRINE / "assets/video/film-pokou.mp4").read_bytes()[1000:2000]
    tail = client.get("/assets/video/film-pokou.mp4", headers={**SITE, "range": f"bytes={size - 10}-"})
    assert tail.status_code == 206 and len(tail.content) == 10


def test_path_traversal_is_refused(client):
    for path in ("/assets/../main.py", "/assets/%2e%2e/%2e%2e/main.py", "/assets/..%2f..%2fmain.py",
                 "/assets/%2e%2e/legal.html", "/assets/css/../../legal.html", "/assets/", "/assets/css",
                 "/assets/../../app/core/config.py", "/legal.html", "/site/../main.py", "/site/%2e%2e/main.py"):
        response = client.get(path, headers=SITE)
        assert response.status_code == 404, path
        assert "SECRET" not in response.text and "import" not in response.text


def test_assets_only_on_the_site_host(client):
    assert client.get("/assets/css/pokou.css", headers={"host": "api.pokou.app"}).status_code == 404


# ── Sécurité ────────────────────────────────────────────────────────────

def _csp(response) -> dict:
    out = {}
    for part in response.headers["content-security-policy"].split(";"):
        bits = part.split()
        if bits:
            out[bits[0]] = bits[1:]
    return out


def test_csp_is_strict_and_fits_the_site(client):
    for path in ("/", "/cgu.html", "/cgv.html", "/confidentialite.html", "/assets/js/pokou.js"):
        response = client.get(path, headers=SITE)
        csp = _csp(response)
        assert csp["default-src"] == ["'self'"]
        assert csp["script-src"][0] == "'self'" and "'unsafe-inline'" not in csp["script-src"]
        assert all(v == "'self'" or v.startswith("'sha256-") for v in csp["script-src"])
        assert "'unsafe-inline'" not in csp["style-src"] and "'unsafe-eval'" not in csp["script-src"]
        assert csp["form-action"] == ["'self'"] and csp["connect-src"] == ["'self'"]
        assert csp["media-src"] == ["'self'"] and csp["font-src"] == ["'self'"]
        assert csp["frame-ancestors"] == ["'none'"] and csp["base-uri"] == ["'none'"]
        assert csp["object-src"] == ["'none'"]
        assert response.headers["x-content-type-options"] == "nosniff"
        assert response.headers["referrer-policy"] == "strict-origin-when-cross-origin"


def test_csp_hashes_cover_every_inline_style_and_script(client):
    import base64
    import hashlib

    def digest(text):
        return "'sha256-" + base64.b64encode(hashlib.sha256(text.encode()).digest()).decode() + "'"

    for path in ("/",) + tuple("/" + p for p in LEGAL_PAGES):
        response = client.get(path, headers=SITE)
        csp = _csp(response)
        page = response.text
        for block in re.findall(r"<script>(.*?)</script>", page, re.S):
            assert digest(block) in csp["script-src"], path
        for block in re.findall(r"<style>(.*?)</style>", page, re.S):
            assert digest(block) in csp["style-src"], path
        for value in re.findall(r'\sstyle="([^"]*)"', page):
            assert digest(value) in csp["style-src"], (path, value)
        assert not re.search(r"\son[a-z]+=", page), path
        for src in re.findall(r"<script[^>]*\ssrc=\"([^\"]+)\"", page):
            assert not src.startswith(("http:", "https:", "//")), src


def test_no_external_resource_is_loaded(client):
    pages = {path: client.get(path, headers=SITE).text for path in ("/",) + tuple("/" + p for p in LEGAL_PAGES)}
    for path in ("/assets/css/pokou.css", "/assets/css/polices.css", "/assets/js/pokou.js"):
        pages[path] = client.get(path, headers=SITE).text
    loaders = re.compile(r'<(?:link|script|img|source|video|iframe|audio|embed)\b[^>]*?\s(?:src|href|poster|srcset)="([^"]+)"')
    for path, text in pages.items():
        for url in loaders.findall(text):
            if re.search(r'<link[^>]*rel="canonical"', text) and url == "https://pokou.app/":
                continue
            assert not url.startswith(("http:", "https:", "//")), (path, url)
        for url in re.findall(r"url\(\s*['\"]?([^'\")]+)", text):
            assert url.startswith(("data:", "../", "assets/")) or not url.startswith(("http", "//")), (path, url)
        assert "@import" not in text
        assert "fonts.googleapis" not in text and "fonts.gstatic" not in text and "cdn" not in text.lower(), path
        assert "fetch('http" not in text and 'fetch("http' not in text


# ── Pages légales ───────────────────────────────────────────────────────

def test_legal_pages_are_generated_from_the_markdown(client):
    expected = {
        "cgu.html": ("Conditions générales d’utilisation de Pokou", "Article 23. Droit applicable et litiges",
                     'id="article-19"'),
        "cgv.html": ("Conditions générales de vente des modules payants de Pokou", "PayDunya", 'id="partie-f"'),
        "confidentialite.html": ("Politique de confidentialité de Pokou", "Combien de temps nous les gardons",
                                 'id="tes-droits"'),
    }
    for page, needles in expected.items():
        response = client.get("/" + page, headers=SITE)
        assert response.status_code == 200 and response.headers["cache-control"] == "no-cache"
        text = response.text
        for needle in needles:
            assert needle in text, (page, needle)
        assert f'<a href="{page}" aria-current="page">' in text
        assert '<link rel="stylesheet" href="assets/css/polices.css">' in text
        assert 'id="brouillon"' in text and "mark.a-completer" in text
        assert "<script>" not in text.split("<article", 1)[1].split("</article>", 1)[0]
    cgu = client.get("/cgu.html", headers=SITE).text
    assert cgu.count('<h2 id="article-') == 23
    for stale in ("CashPay", "SEMOA", "wallet", "Kory+", "[15 ans]"):
        assert stale not in cgu, stale
    assert "CashPay" not in client.get("/cgv.html", headers=SITE).text


def test_bracketed_passages_are_highlighted(client):
    cgu = client.get("/cgu.html", headers=SITE).text
    assert '<p class="date">Dernière mise à jour : <mark class="a-completer" title="À compléter">' \
           '[date de publication]</mark></p>' in cgu
    assert '<mark class="a-completer" title="À compléter">[Réglages &gt; Compte]</mark>' in cgu
    marks = cgu.count('class="a-completer"')
    assert marks == len(re.findall(r"\[[^\[\]]+\]", (VITRINE.parent / "legal" / "conditions.md").read_text()))


def test_legal_page_links_and_anchors(client):
    home = client.get("/", headers=SITE).text
    privacy = client.get("/confidentialite.html", headers=SITE).text
    assert 'href="confidentialite.html#tes-droits"' in home and 'id="tes-droits"' in privacy
    for page in LEGAL_PAGES:
        text = client.get("/" + page, headers=SITE).text
        ids = set(re.findall(r'\sid="([^"]+)"', text))
        for anchor in re.findall(r'href="#([^"]+)"', text):
            assert anchor in ids, (page, anchor)
        for href in re.findall(r'href="([a-z]+\.html)(?:#[^"]*)?"', text):
            assert client.get("/" + href, headers=SITE).status_code == 200, href
    ids = set(re.findall(r'\sid="([^"]+)"', home))
    for anchor in re.findall(r'href="#([^"]+)"', home):
        assert anchor in ids, anchor
    for href in re.findall(r'href="([a-z]+\.html)(?:#[^"]*)?"', home):
        assert client.get("/" + href, headers=SITE).status_code == 200, href
    assert "mailto:hotline@pokou.app" in home and "mailto:contact@pokou.app" in home


def test_old_legal_addresses_redirect_permanently(client):
    for old, new in (("/conditions", "/cgu.html"), ("/ventes", "/cgv.html"),
                     ("/confidentialite", "/confidentialite.html"), ("/conditions/", "/cgu.html")):
        response = client.get(old, headers=SITE, follow_redirects=False)
        assert response.status_code == 301 and response.headers["location"] == new, old
        assert client.get(old, headers=SITE).status_code == 200


def test_the_app_legal_api_is_unchanged(client):
    for prefix in ("/api/v1/legal/", "/legal/"):
        for name in ("conditions", "ventes", "confidentialite"):
            body = client.get(prefix + name).json()
            assert set(body) == {"name", "title", "version", "body"}
            source = (VITRINE.parent / "legal" / f"{name}.md").read_text(encoding="utf-8")
            assert body["body"] == source and body["name"] == name
    terms = client.get("/api/v1/legal/conditions").json()
    assert terms["title"] == "Conditions générales d'utilisation de Pokou"
    chapters = [line for line in terms["body"].splitlines() if line.startswith("## ")]
    assert len(chapters) == 23 and chapters[0] == "## 1. Qui édite Pokou"
    assert chapters[-1] == "## 23. Droit applicable et litiges"


# ── Le reste du serveur ─────────────────────────────────────────────────

def test_deletion_page_stays_online_but_hidden(client):
    assert client.get("/compte/suppression/", headers=SITE).status_code == 200
    assert "/compte/suppression" not in client.get("/", headers=SITE).text
    assert "/compte/suppression" not in client.get("/sitemap.xml", headers=SITE).text
    for page in LEGAL_PAGES:
        assert 'href="/compte/suppression' not in client.get("/" + page, headers=SITE).text


def test_sitemap_lists_the_new_legal_pages(client):
    sitemap = client.get("/sitemap.xml", headers=SITE).text
    for path in ("/", "/kory", "/officine", "/livreur", "/cgu.html", "/cgv.html", "/confidentialite.html"):
        assert f"<loc>https://pokou.app{path}</loc>" in sitemap, path
    assert "<loc>https://pokou.app/conditions</loc>" not in sitemap


def test_the_rest_of_the_server_is_unchanged(client, monkeypatch):
    monkeypatch.setenv("APPLE_TEAM_ID", "ABCDE12345")
    for path, needle in (("/kory", "Créer une cagnotte"), ("/officine", "Inscrire ma pharmacie"),
                         ("/livreur", "Devenir livreur")):
        response = client.get(path, headers=SITE)
        assert response.status_code == 200 and needle in response.text
    assert client.get("/robots.txt", headers=SITE).text.startswith("User-agent: *\nAllow: /")
    assert client.get("/.well-known/assetlinks.json").status_code == 200
    for host in ("pokou.app", "deep.pokou.app"):
        assert client.get("/.well-known/apple-app-site-association", headers={"host": host}).status_code == 200
        assert client.get("/.well-known/assetlinks.json", headers={"host": host}).status_code == 200
    assert client.get("/site.webmanifest", headers=SITE).json()["short_name"] == "Pokou"
    assert client.get("/favicon.ico", headers=SITE).headers["content-type"] == "image/x-icon"
    for image in ("/site/img/partage.jpg", "/site/img/pokou-logotype.svg", "/site/img/favicon-192.png",
                  "/site/site.css", "/site/fonts/inter-latin.woff2"):
        assert client.get(image).status_code == 200, image
    assert client.get("/", headers={"host": "api.pokou.app"}).json()["name"] == "Pokou API"
    assert client.get("/", headers={"host": "extranet.pokou.app"}, follow_redirects=False).headers["location"] == "/console/"
    assert client.get("/", headers={"host": "deep.pokou.app"}, follow_redirects=False).headers["location"] == "https://pokou.app/"
    assert client.get("/cgu.html", headers={"host": "www.pokou.app"}, follow_redirects=False).headers["location"] \
        == "https://pokou.app/cgu.html"


# ── Inscription ─────────────────────────────────────────────────────────

def test_sources_match_the_forms_of_the_page():
    from app.api.public.inscription import SOURCES

    sent = set(re.findall(r'<input type="hidden" name="source" value="([^"]+)">',
                          (VITRINE / "index.html").read_text(encoding="utf-8")))
    assert sent == set(SOURCES) == {"accueil", "bandeau", "pharmacie", "coursier"}


def test_inscription_valid_and_duplicate(client):
    first = client.post("/api/inscription", json={"email": "  Afi.Mensah@Exemple.TG ", "source": "accueil"},
                        headers=SITE)
    assert first.status_code == 200 and first.json() == {"ok": True}
    again = client.post("/api/inscription", json={"email": "afi.mensah@exemple.tg", "source": "accueil"})
    assert again.status_code == 200 and again.json() == first.json()
    other = client.post("/api/inscription", json={"email": "afi.mensah@exemple.tg", "source": "pharmacie"})
    assert other.status_code == 200
    assert _rows() == [("afi.mensah@exemple.tg", "accueil"), ("afi.mensah@exemple.tg", "pharmacie")]


def test_inscription_rejects_bad_input(client):
    for body in ({"email": "pas-une-adresse", "source": "accueil"}, {"email": "a@b", "source": "bandeau"},
                 {"email": "", "source": "accueil"}, {"source": "accueil"}, {"email": 12, "source": "accueil"},
                 {"email": ("x" * 250) + "@ex.com", "source": "accueil"}):
        assert client.post("/api/inscription", json=body).status_code == 422, body
    for source in ("inconnu", "", None, "ACCUEIL"):
        assert client.post("/api/inscription", json={"email": "kofi@exemple.com", "source": source}).status_code == 422
    assert client.post("/api/inscription", content=b"{pas du json", headers={"content-type": "application/json"}).status_code == 422
    assert _rows() == []


def test_inscription_honeypot(client):
    response = client.post("/api/inscription", json={"email": "robot@exemple.com", "source": "accueil",
                                                     "site_web": "http://spam.example"})
    assert response.status_code == 200 and response.json() == {"ok": True}
    assert _rows() == []


def test_inscription_from_a_plain_html_form(client):
    response = client.post("/api/inscription", data={"email": "ama@exemple.com", "source": "coursier", "site_web": ""},
                           headers=SITE, follow_redirects=False)
    assert response.status_code == 303 and response.headers["location"] == "/#coursiers"
    robot = client.post("/api/inscription", data={"email": "bot@exemple.com", "source": "bandeau", "site_web": "x"},
                        follow_redirects=False)
    assert robot.status_code == 303
    assert _rows() == [("ama@exemple.com", "coursier")]


def test_inscription_limit_per_ip(client, monkeypatch):
    from app.api.public import inscription

    monkeypatch.setattr(inscription, "DEFAULT_LIMIT_HOUR", 3)
    ip = {"cf-connecting-ip": "203.0.113.7"}
    for n in range(3):
        assert client.post("/api/inscription", json={"email": f"p{n}@exemple.com", "source": "bandeau"},
                           headers=ip).status_code == 200
    blocked = client.post("/api/inscription", json={"email": "p9@exemple.com", "source": "bandeau"}, headers=ip)
    assert blocked.status_code == 429 and blocked.headers["retry-after"] == "3600"
    assert client.post("/api/inscription", json={"email": "p9@exemple.com", "source": "bandeau"},
                       headers={"cf-connecting-ip": "203.0.113.8"}).status_code == 200
    assert ("p9@exemple.com", "bandeau") in _rows() and len(_rows()) == 4


def test_inscription_stores_no_ip(client):
    from app.services.auth import otp_guard

    client.post("/api/inscription", json={"email": "yao@exemple.com", "source": "accueil"},
                headers={"cf-connecting-ip": "198.51.100.23"})
    assert [c.name for c in SiteInscription.__table__.columns] == ["id", "email", "source", "created_at"]
    assert not any("198.51.100.23" in key for key in otp_guard._local)
    assert any(key.startswith("site-inscription-h:") for key in otp_guard._local)


def test_console_reads_and_exports_the_inscriptions(client):
    from datetime import datetime

    from app.models import AuditLog, User, UserRole
    from tests.helpers import console_bearer

    for email, source in (("ama@exemple.com", "accueil"), ("=cmd@exemple.com", "pharmacie"),
                          ("ama@exemple.com", "coursier")):
        assert client.post("/api/inscription", json={"email": email, "source": source}).status_code == 200
    db = Session()
    admin = User(phone="+22890800990", full_name="Équipe", is_active=True, role=UserRole.ADMIN,
                 terms_accepted_at=datetime.utcnow())
    db.add(admin)
    db.commit()
    headers = console_bearer(Session, admin.id)
    db.close()
    summary = client.get("/api/v1/admin/site-inscriptions/summary", headers=headers).json()
    assert summary["by_source"] == {"accueil": 1, "bandeau": 0, "pharmacie": 1, "coursier": 1}
    assert summary["total"] == 3 and summary["distinct_emails"] == 2
    listed = client.get("/api/v1/admin/site-inscriptions?source=coursier", headers=headers).json()
    assert listed["total"] == 1 and listed["items"][0]["email"] == "ama@exemple.com"
    export = client.get("/api/v1/admin/site-inscriptions/export.csv", headers=headers)
    assert export.status_code == 200 and export.headers["content-type"].startswith("text/csv")
    text = export.content.decode("utf-8-sig")
    assert text.splitlines()[0] == "email;source;date_utc" and len(text.splitlines()) == 4
    assert "'=cmd@exemple.com;pharmacie" in text
    db = Session()
    assert db.query(AuditLog).filter(AuditLog.action == "site_inscriptions_export").count() == 1
    db.close()
    assert client.get("/api/v1/admin/site-inscriptions").status_code in (401, 403)
