"""Le site pokou.app et l'aiguillage des sous-domaines (api/public/site.py)."""
from fastapi.testclient import TestClient

from app.api.public.site import markdown_to_html
from app.main import app

client = TestClient(app)


def test_the_site_is_served_on_pokou_app():
    response = client.get("/", headers={"host": "pokou.app"})
    assert response.status_code == 200
    assert "text/html" in response.headers["content-type"]
    # La page d'accueil de la maquette pokou-site (app/vitrine/) : voir test_site_v2.py.
    assert "Pokou" in response.text and 'href="assets/css/pokou.css"' in response.text
    assert "script-src 'self'" in response.headers["content-security-policy"]


def test_the_api_root_is_unchanged_on_api_host():
    response = client.get("/", headers={"host": "api.pokou.app"})
    assert response.status_code == 200
    assert response.json()["name"] == "Pokou API"


def test_www_redirects_to_the_bare_domain():
    response = client.get("/confidentialite?x=1", headers={"host": "www.pokou.app"}, follow_redirects=False)
    assert response.status_code == 301
    assert response.headers["location"] == "https://pokou.app/confidentialite?x=1"


def test_extranet_root_leads_to_the_admin_console():
    response = client.get("/", headers={"host": "extranet.pokou.app"}, follow_redirects=False)
    assert response.status_code == 302 and response.headers["location"] == "/console/"


def test_console_lives_only_on_extranet():
    moved = client.get("/console/login/", headers={"host": "api.pokou.app"}, follow_redirects=False)
    assert moved.status_code == 301
    assert moved.headers["location"] == "https://extranet.pokou.app/console/login/"
    here = client.get("/console/login/", headers={"host": "extranet.pokou.app"}, follow_redirects=False)
    assert here.status_code != 301


def test_deep_link_root_leads_to_the_site():
    response = client.get("/", headers={"host": "deep.pokou.app"}, follow_redirects=False)
    assert response.status_code == 302 and response.headers["location"] == "https://pokou.app/"


def test_privacy_policy_page_is_complete():
    response = client.get("/confidentialite", headers={"host": "pokou.app"})
    assert response.status_code == 200
    text = response.text
    assert "<h1>Politique de confidentialité de Pokou</h1>" in text
    for needed in ("legalite@pokou.app", "Tes droits", "Combien de temps nous les gardons",
                   "Ordonnances et vérification du nom", "Mineurs", "Nous contacter"):
        assert needed in text, needed


def test_terms_page():
    response = client.get("/conditions", headers={"host": "pokou.app"})
    assert response.status_code == 200 and "Conditions générales d’utilisation de Pokou" in response.text


def test_sales_conditions_page():
    response = client.get("/ventes", headers={"host": "pokou.app"})
    assert response.status_code == 200
    assert "Conditions générales de vente" in response.text and "Packs de courses" in response.text


def test_site_assets_and_traversal():
    assert client.get("/site/site.css").status_code == 200
    image = client.get("/site/img/04-kory.jpg")
    assert image.status_code == 200 and image.headers["content-type"] == "image/jpeg"
    assert client.get("/site/../main.py").status_code == 404
    assert client.get("/site/%2e%2e/main.py").status_code == 404


def test_markdown_is_escaped():
    out = markdown_to_html("# T\n\n<script>x</script> **gras**\n\n- a\n  suite\n\n> note")
    assert "<script>" not in out and "&lt;script&gt;" in out
    assert "<strong>gras</strong>" in out
    assert "<li>a suite</li>" in out and "<blockquote>" in out


def test_project_pages_on_the_site():
    for path, needle in (("/officine", "Inscrire ma pharmacie"), ("/livreur", "Devenir livreur"),
                         ("/kory", "Créer une cagnotte")):
        response = client.get(path, headers={"host": "pokou.app"})
        assert response.status_code == 200, path
        assert needle in response.text and "<details>" in response.text
        assert 'aria-current="page"' in response.text
    # L'espace pharmacie reste à sa place sur l'extranet.
    extranet = client.get("/officine/", headers={"host": "extranet.pokou.app"})
    assert "Inscrire ma pharmacie" not in extranet.text


def test_seo_files_and_logo():
    robots = client.get("/robots.txt", headers={"host": "pokou.app"})
    assert robots.status_code == 200 and "Sitemap: https://pokou.app/sitemap.xml" in robots.text
    assert "Disallow: /" in client.get("/robots.txt", headers={"host": "extranet.pokou.app"}).text
    sitemap = client.get("/sitemap.xml", headers={"host": "pokou.app"})
    assert sitemap.status_code == 200 and "<loc>https://pokou.app/officine</loc>" in sitemap.text
    assert client.get("/site.webmanifest", headers={"host": "pokou.app"}).json()["short_name"] == "Pokou"
    ico = client.get("/favicon.ico", headers={"host": "pokou.app"})
    assert ico.status_code == 200 and ico.headers["content-type"] == "image/x-icon"
    assert client.get("/site/img/favicon.svg").headers["content-type"] == "image/svg+xml"
    home = client.get("/", headers={"host": "pokou.app"}).text
    assert 'rel="canonical" href="https://pokou.app/"' in home and "pokou-terracotta.png" in home
    assert '"@type":"Organization"' in home
    kory = client.get("/kory", headers={"host": "pokou.app"}).text
    assert '"@type": "FAQPage"' in kory and 'href="https://pokou.app/kory"' in kory
