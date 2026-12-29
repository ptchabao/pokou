"""Les pages légales du site (cgu.html, cgv.html, confidentialite.html).

Une seule source : les fichiers Markdown de `app/legal/`, ceux que
l'application lit aussi (`/api/v1/legal/{nom}`). Ce module les met dans le
gabarit des pages légales du site (`app/vitrine/legal.html`, la mise en page
de la maquette pokou-site : sommaire, bandeau des passages à compléter,
impression), au premier appel puis à chaque modification du fichier.

Ce que la mise en forme ajoute au texte, et rien d'autre :
- les apostrophes droites deviennent typographiques (’) ;
- chaque passage entre crochets est surligné (`mark.a-completer`) : le
  script de la page compte ceux qui restent et l'annonce dans un bandeau,
  qui disparaît quand il n'en reste plus ;
- dans le chapeau, les renvois aux autres documents deviennent des liens ;
- les identifiants d'ancre suivent ceux de la maquette (`article-3`,
  `partie-a`, `a1`, `tes-droits`…).
"""
from __future__ import annotations

import hashlib
import html
import re
import unicodedata
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
_LEGAL = _ROOT / "legal"
TEMPLATE = _ROOT / "vitrine" / "legal.html"

#: Page publiée → (fichier source, titre de l'onglet, description, onglet).
PAGES = {
    "cgu.html": ("conditions.md", "Conditions générales d'utilisation · Pokou",
                 "Les règles d'utilisation de Pokou : Discussions, Kory, Honam, Assimé et Baba.", "CGU"),
    "cgv.html": ("ventes.md", "Conditions générales de vente · Pokou",
                 "Les conditions des offres payantes de Pokou : Pokou certifié, Kory Plus, Assimé, "
                 "abonnements Honam et packs coursiers.", "CGV"),
    "confidentialite.html": ("confidentialite.md", "Politique de confidentialité · Pokou",
                             "Les données que Pokou collecte, pourquoi, avec qui elles sont partagées "
                             "et comment exercer tes droits.", "Confidentialité"),
}
_TABS = [("cgu.html", "CGU"), ("cgv.html", "CGV"), ("confidentialite.html", "Confidentialité")]

#: Dans le chapeau, les renvois qui deviennent des liens (comme dans la maquette).
_INTRO_LINKS = [
    ("la politique de confidentialité", "confidentialite.html"),
    ("conditions générales de vente (CGV)", "cgv.html"),
    ("conditions générales d’utilisation (CGU)", "cgu.html"),
]

_cache: dict[str, tuple[float, float, str]] = {}


# ── Markdown → blocs ─────────────────────────────────────────────────────

def parse_blocks(source: str) -> list[tuple[str, object]]:
    """Le sous-ensemble de Markdown des textes légaux, en blocs :
    ('h1'|'h2'|'h3'|'p', texte), ('ul'|'ol', [éléments]), ('quote', [lignes])."""
    blocks: list[tuple[str, object]] = []
    para: list[str] = []
    items: list[str] = []
    kind = {"list": None}
    quote: list[str] = []

    def flush():
        if para:
            blocks.append(("p", " ".join(para)))
            para.clear()
        if items:
            blocks.append((kind["list"], list(items)))
            items.clear()
        if quote:
            blocks.append(("quote", list(quote)))
            quote.clear()

    for raw in source.splitlines():
        line = raw.rstrip()
        stripped = line.strip()
        if not stripped:
            flush()
            continue
        heading = re.match(r"^(#{1,3})\s+(.*)$", stripped)
        bullet = re.match(r"^[-*]\s+(.*)$", stripped)
        number = re.match(r"^\d+\.\s+(.*)$", stripped)
        if heading:
            flush()
            blocks.append((f"h{len(heading.group(1))}", heading.group(2)))
        elif stripped.startswith(">"):
            if para or items:
                flush()
            quote.append(stripped.lstrip(">").strip())
        elif bullet or (number and (items or not para)):
            new_kind = "ul" if bullet else "ol"
            if para or quote or (items and kind["list"] != new_kind):
                flush()
            kind["list"] = new_kind
            items.append((bullet or number).group(1))
        elif items and line.startswith((" ", "\t")):
            items[-1] += " " + stripped
        elif quote:
            quote.append(stripped)
        else:
            if items:
                flush()
            para.append(stripped)
    flush()
    return blocks


# ── Mise en forme du texte ───────────────────────────────────────────────

_UNITS = r"(FCFA|€|%|jours?|heures?|mois|ans?|courses?|km|kg|photos?|semaines?|minutes?|secondes?)\b"


def typographic(text: str) -> str:
    """La typographie française de la maquette, sans toucher aux mots :
    apostrophe typographique (’), espace insécable avant « : » et dans les
    guillemets, espace fine insécable avant ; ? ! et entre les milliers,
    espace insécable entre un nombre et son unité (5 000 FCFA, 30 jours).
    Le texte source (Markdown, lu aussi par l'application) reste simple."""
    text = text.replace("'", "’")
    previous = None
    while previous != text:
        previous = text
        text = re.sub(r"(\d) (\d{3})(?!\d)", "\\1\u202f\\2", text)
    text = re.sub(r"(\d) " + _UNITS, "\\1\u00a0\\2", text)
    text = re.sub(r" ([:])", "\u00a0\\1", text)
    text = re.sub(r" ([;?!])", "\u202f\\1", text)
    text = text.replace("« ", "«\u00a0").replace(" »", "\u00a0»")
    return text


def inline(text: str) -> str:
    out = html.escape(typographic(text), quote=False)
    out = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", out)
    out = re.sub(r"(?<!\*)\*(?!\s)(.+?)(?<!\s)\*(?!\*)", r"<em>\1</em>", out)
    out = re.sub(r"\[([^\[\]]+)\]", r'<mark class="a-completer" title="À compléter">[\1]</mark>', out)
    return out


def slug(text: str) -> str:
    text = unicodedata.normalize("NFKD", text.replace("’", "'"))
    text = "".join(c for c in text if not unicodedata.combining(c)).lower()
    return re.sub(r"[^a-z0-9]+", "-", text).strip("-")


def _list(tag: str, items: list[str]) -> str:
    opening = '<ol type="1">' if tag == "ol" else "<ul>"
    body = "\n".join(f"<li><p>{inline(i)}</p></li>" for i in items)
    return f"{opening}\n{body}\n</{tag}>"


# ── Page ─────────────────────────────────────────────────────────────────

def _heading_ids(doc: str, level: int, text: str, used: set[str]) -> tuple[str, str]:
    """(identifiant, texte affiché) d'un titre, selon la convention de la maquette."""
    if doc == "conditions.md" and level == 2:
        m = re.match(r"^(\d+)\.\s+(.*)$", text)
        if m:
            return f"article-{m.group(1)}", f"Article {m.group(1)}. {m.group(2)}"
    if doc == "ventes.md":
        m = re.match(r"^([A-Z])\.\s", text) if level == 2 else re.match(r"^([A-Z]\d+)\.\s", text)
        if m:
            key = f"partie-{m.group(1).lower()}" if level == 2 else m.group(1).lower()
            return key, text
    base = slug(re.sub(r"^\d+\.\s+", "", text)) or "section"
    key, n = base, 2
    while key in used:
        key, n = f"{base}-{n}", n + 1
    return key, text


def _intro(lines: list[str]) -> tuple[str, str]:
    """Le chapeau (citation d'avant le premier titre) : (date, html du chapeau)."""
    date = ""
    parts: list[str] = []
    for line in lines:
        m = re.match(r"^Dernière mise à jour\s*:\s*(.*?)\.?$", line)
        if m and not date:
            date = "Dernière mise à jour : " + inline(m.group(1))
            continue
        m = re.match(r"^L'essentiel\s*:\s*(.*)$", line)
        if m:
            sentences = [s for s in re.split(r"(?<=\.)\s+(?=[A-ZÀ-ÖØ-Ý])", m.group(1).strip()) if s]
            items = "\n".join(f"<li><p>{inline(s)}</p></li>" for s in sentences)
            parts.append('<aside class="essentiel" aria-labelledby="essentiel-titre">'
                         f'<h2 id="essentiel-titre">L’essentiel</h2><ul>\n{items}\n</ul></aside>')
            continue
        text = inline(line)
        for phrase, href in _INTRO_LINKS:
            text = text.replace(phrase, f'<a href="{href}">{phrase}</a>', 1)
        parts.append(f"<p>{text}</p>")
    return date, '<div class="intro">\n\n' + "\n".join(parts) + "\n\n</div>"


def render(page: str) -> str:
    doc, title, description, current = PAGES[page]
    source = (_LEGAL / doc).read_text(encoding="utf-8")
    blocks = parse_blocks(source)
    h1 = next((str(t) for k, t in blocks if k == "h1"), title)
    first_h2 = next((i for i, (k, _) in enumerate(blocks) if k == "h2"), len(blocks))
    preamble = [b for b in blocks[:first_h2] if b[0] != "h1"]
    intro_lines: list[str] = []
    for kind, value in preamble:
        intro_lines.extend(value if kind == "quote" else [str(value)] if kind == "p" else [])
    date, intro = _intro(intro_lines)

    used: set[str] = set()
    toc: list[tuple[str, str, list[tuple[str, str]]]] = []
    body: list[str] = [intro]
    for kind, value in blocks[first_h2:]:
        if kind in ("h2", "h3"):
            key, shown = _heading_ids(doc, int(kind[1]), str(value), used)
            used.add(key)
            body.append(f'<{kind} id="{key}">{inline(shown)}</{kind}>')
            if kind == "h2":
                label = re.sub(r"^Article\s+", "", shown)
                toc.append((key, label, []))
            elif doc == "ventes.md" and toc:
                toc[-1][2].append((key, shown))
        elif kind == "p":
            body.append(f"<p>{inline(str(value))}</p>")
        elif kind in ("ul", "ol"):
            body.append(_list(kind, value))  # type: ignore[arg-type]
        elif kind == "quote":
            body.append("<blockquote>" + "".join(f"<p>{inline(x)}</p>" for x in value) + "</blockquote>")  # type: ignore[union-attr]

    entries = []
    for key, label, children in toc:
        if children:
            sub = "\n".join(f'<li><a href="#{k}">{inline(t)}</a></li>' for k, t in children)
            entries.append(f'<li><a href="#{key}">{inline(label)}</a>\n<ol>\n{sub}\n</ol></li>')
        else:
            entries.append(f'<li><a href="#{key}">{inline(label)}</a>\n</li>')
    sommaire = "<ol>\n" + "\n".join(entries) + "\n</ol>\n"
    current_attr = ' aria-current="page"'
    tabs = "".join(
        f'<a href="{href}"{current_attr if label == current else ""}>{label}</a>\n'
        for href, label in _TABS
    )
    out = TEMPLATE.read_text(encoding="utf-8")
    for marker, value in (
        ("{{TITRE}}", html.escape(title, quote=False)),
        ("{{DESCRIPTION}}", html.escape(description, quote=True)),
        ("{{ONGLETS}}", tabs),
        ("{{H1}}", inline(h1)),
        ("{{DATE}}", date),
        ("{{SOMMAIRE}}", sommaire),
        ("{{CONTENU}}", "\n".join(body)),
    ):
        out = out.replace(marker, value, 1)
    return out


def page_html(page: str) -> str:
    """La page, recalculée seulement si le texte ou le gabarit a changé."""
    doc = PAGES[page][0]
    stamp = ((_LEGAL / doc).stat().st_mtime, TEMPLATE.stat().st_mtime)
    cached = _cache.get(page)
    if cached and cached[:2] == stamp:
        return cached[2]
    out = render(page)
    _cache[page] = (stamp[0], stamp[1], out)
    return out


def inline_hashes() -> tuple[list[str], list[str]]:
    """Les empreintes CSP du `<style>` et du `<script>` en ligne du gabarit
    (identiques sur les trois pages : seules les parties {{…}} varient)."""
    import base64

    text = TEMPLATE.read_text(encoding="utf-8")

    def digest(chunk: str) -> str:
        return "'sha256-" + base64.b64encode(hashlib.sha256(chunk.encode("utf-8")).digest()).decode() + "'"

    styles = [digest(s) for s in re.findall(r"<style>(.*?)</style>", text, re.S)]
    scripts = [digest(s) for s in re.findall(r"<script>(.*?)</script>", text, re.S)]
    return styles, scripts
