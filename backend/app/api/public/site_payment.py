"""La page de paiement du site : pokou.app/paiement.

Les achats numériques de Pokou (Pokou certifié, Kory+, abonnements officine,
mises en avant, modules…) se règlent ICI, sur le web, et non dans
l'application : l'appli Android ouvre `payment_url` — l'adresse de cette
page — dans le navigateur, puis relit l'état au retour.

- `/paiement/{jeton}` : l'achat (libellé, prix), le choix « Mobile money »
  (PayDunya, ou PayGate Global pour le Togo — voir registry.py) ou « Carte
  bancaire (Stripe) », puis la redirection vers le fournisseur. Avec PayGate
  en paiement direct, une étape de plus : Flooz ou T-Money et le numéro qui
  paie, puis l'attente de la validation sur le téléphone. Le jeton est à
  usage unique, lié à l'utilisateur et à l'achat, et expire en 30 minutes
  (services/payments/checkout.py).
- `/paiement/retour/…` : le retour du fournisseur (succès ou abandon), et
  l'attente « Valide le paiement sur ton téléphone » de PayGate (la page se
  recharge toutes les 5 s, le serveur relit l'état chez PayGate).
- `/paiement/connexion` puis `/paiement/compte` : un utilisateur peut aussi
  acheter depuis le site seul (l'iPhone n'affiche pas les achats
  numériques) — connexion par le code SMS habituel, puis ses achats en
  attente, Pokou certifié, et la résiliation de ses abonnements par carte.

Pages rendues côté serveur, sans aucun script (CSP `script-src 'none'`),
avec la feuille de style du site.
"""
import html
import logging
from datetime import datetime, timedelta
from typing import Optional

from fastapi import APIRouter, Depends, Form, HTTPException, Request
from fastapi.responses import HTMLResponse, RedirectResponse, Response
from jose import JWTError, jwt
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.core.database import get_db
from app.models import MarketplacePayment, PaymentSubscription, User
from app.services.payments import checkout, paygate_client, paygate_settings, registry
from app.services.payments.base import METHOD_CARD, METHOD_MOBILE_MONEY, PaymentProviderError

logger = logging.getLogger(__name__)

router = APIRouter(tags=["paiement"], include_in_schema=False)

CSS_VERSION = "20261227g"
SESSION_COOKIE = "pokou_paiement"
PENDING_COOKIE = "pokou_paiement_pin"
SESSION_TTL = timedelta(hours=2)
PIN_TTL = timedelta(minutes=5)
_SESSION_TYPE = "site_payment"
_PENDING_TYPE = "site_payment_pin"

_HEADERS = {
    # Aucun script. `form-action` doit autoriser les pages des fournisseurs :
    # le formulaire « Payer » aboutit, par redirection, chez Stripe ou
    # PayDunya, et certains navigateurs appliquent la règle à la redirection.
    "Content-Security-Policy": (
        "default-src 'self'; script-src 'none'; style-src 'self'; img-src 'self' data:; "
        "frame-ancestors 'none'; base-uri 'none'; form-action 'self' https:"
    ),
    "X-Content-Type-Options": "nosniff",
    # L'adresse porte le jeton : elle ne part chez personne.
    "Referrer-Policy": "no-referrer",
    "Cache-Control": "no-store",
}

_METHOD_LABELS = {
    METHOD_MOBILE_MONEY: ("Mobile money", "T-Money, Flooz, Orange Money, Wave, MTN… avec PayDunya"),
    METHOD_CARD: ("Carte bancaire", "Visa, Mastercard… avec Stripe"),
}
#: Le libellé du mobile money quand le payeur passe par PayGate (Togo).
_PAYGATE_LABEL = ("Mobile money", "Flooz ou T-Money, avec PayGate Global")


# ── Rendu ───────────────────────────────────────────────────────────────


def _e(value) -> str:
    return html.escape(str(value if value is not None else ""))


def _money(amount: int, currency: str = "XOF") -> str:
    if currency == "EUR":
        return f"{amount / 100:,.2f}".replace(",", " ").replace(".", ",") + " €"
    return f"{int(amount):,}".replace(",", " ") + " F CFA"


def _page(title: str, body: str, status_code: int = 200, refresh: Optional[int] = None) -> HTMLResponse:
    meta_refresh = f'\n  <meta http-equiv="refresh" content="{refresh}">' if refresh else ""
    content = f"""<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex, nofollow">{meta_refresh}
  <title>{_e(title)} · Pokou</title>
  <link rel="icon" href="/favicon.ico" sizes="48x48">
  <link rel="stylesheet" href="/site/site.css?v={CSS_VERSION}">
</head>
<body class="pay-body">
  <header class="nav">
    <div class="wrap nav__in">
      <a class="brand" href="/" aria-label="Pokou, accueil">
        <img class="brand__logo" src="/site/img/pokou-logotype.svg" alt="Pokou" width="118" height="35">
      </a>
      <div class="nav__end"><span class="pay-secure">Paiement sécurisé</span></div>
    </div>
  </header>
  <main class="pay">
    <div class="pay__card">
{body}
    </div>
    <p class="pay__legal">Pokou ne conserve aucune donnée de carte ni de compte mobile money : le paiement
    se fait chez Stripe, PayDunya ou PayGate. <a href="/conditions">Conditions</a> · <a href="mailto:support@pokou.app">support@pokou.app</a></p>
  </main>
</body>
</html>"""
    return HTMLResponse(content, status_code=status_code, headers=_HEADERS)


def _message(title: str, text: str, status_code: int = 200, link: Optional[tuple[str, str]] = None,
             refresh: Optional[int] = None, tone: str = "") -> HTMLResponse:
    action = f'\n      <p><a class="btn btn--dark" href="{_e(link[0])}">{_e(link[1])}</a></p>' if link else ""
    return _page(title, f"""      <div class="pay__state{(' pay__state--' + tone) if tone else ''}" aria-hidden="true"></div>
      <h1>{_e(title)}</h1>
      <p class="pay__lead">{text}</p>{action}""", status_code=status_code, refresh=refresh)


def _redirect(url: str) -> RedirectResponse:
    return RedirectResponse(url, status_code=303, headers={"Cache-Control": "no-store", "Referrer-Policy": "no-referrer"})


# ── Session du site ─────────────────────────────────────────────────────


def _encode(user_id: int, kind: str, ttl: timedelta) -> str:
    s = get_settings()
    return jwt.encode({"sub": str(user_id), "type": kind, "exp": datetime.utcnow() + ttl},
                      s.secret_key, algorithm=s.algorithm)


def _decode(token: Optional[str], kind: str) -> Optional[int]:
    if not token:
        return None
    s = get_settings()
    try:
        claims = jwt.decode(token, s.secret_key, algorithms=[s.algorithm])
    except JWTError:
        return None
    if claims.get("type") != kind:
        return None
    try:
        return int(claims["sub"])
    except (KeyError, TypeError, ValueError):
        return None


def _set_cookie(response: Response, name: str, value: str, ttl: timedelta) -> None:
    response.set_cookie(name, value, max_age=int(ttl.total_seconds()), path="/paiement", httponly=True,
                        secure=get_settings().environment == "production", samesite="lax")


def _site_user(request: Request, db: Session) -> Optional[User]:
    user_id = _decode(request.cookies.get(SESSION_COOKIE), _SESSION_TYPE)
    if user_id is None:
        return None
    user = db.get(User, user_id)
    return user if user is not None and user.is_active else None


# ── Achat ───────────────────────────────────────────────────────────────


def _country(db: Session, user: User) -> dict:
    from app.core.countries import country_config, country_of_phone

    return country_config(db, country_of_phone(user.phone))


def _price_block(db: Session, payment: MarketplacePayment, user: User, mobile_provider: Optional[str] = None) -> str:
    """Le prix tel que la configuration du pays le donne. « TTC » seulement
    si ce pays applique une TVA : les CGV annoncent une facturation sans TVA
    ailleurs, et la page ne doit pas dire autre chose."""
    config = _country(db, user)
    metadata = payment.metadata_json or {}
    # Le taux retenu à l'ouverture de l'achat fait foi (Pokou certifié) ;
    # sinon celui du pays (aucun au Togo : décision du 28 déc.).
    vat = float(metadata["vat_rate"] if metadata.get("vat_rate") is not None else (config.get("vat_rate") or 0))
    suffix = " TTC" if vat > 0 else ""
    buyer_currency = (config.get("currency") or "XOF").upper()
    fixed_euros = metadata.get("amount_eur_cents")
    euro_buyer = registry.charge_currency("stripe", buyer_currency) == "EUR"
    if fixed_euros and euro_buyer:
        # Un prix fixé en euros : c'est lui qu'on annonce ; le mobile money,
        # en francs CFA, débite l'équivalent.
        lines = [f'<p class="pay__price">{_money(int(fixed_euros), "EUR")}<small>{suffix}</small></p>',
                 f'<p class="pay__note">Par mobile money : {_money(payment.amount)}.</p>']
    else:
        lines = [f'<p class="pay__price">{_money(payment.amount)}<small>{suffix}</small></p>']
    if vat <= 0 and config.get("country") == "TG":
        # CGV, article A3 : au Togo, P & Associés n'est pas assujettie.
        lines.append('<p class="pay__note">TVA non applicable.</p>')
    if vat > 0:
        lines.append(f'<p class="pay__note">TVA de {vat * 100:g} % comprise.</p>')
    if euro_buyer and not fixed_euros:
        euros = registry.charge_amount(payment.amount, "EUR")
        lines.append(f'<p class="pay__note">Par carte : {_money(euros, "EUR")} (parité fixe 1 € = 655,957 F CFA).</p>')
    if checkout.recurrence_for(payment):
        period = "mois" if checkout.recurrence_for(payment).interval == "month" else "an"
        lines.append(f'<p class="pay__note">Par carte, l\'abonnement se renouvelle chaque {period} ; '
                     f'tu peux le résilier à tout moment depuis <a href="/paiement/compte">ton compte</a>. '
                     f'En mobile money, tu paies une période à la fois.</p>')
    if payment.kind == "CERTIFIED_SUBSCRIPTION":
        if mobile_provider == paygate_client.NAME:
            # PayGate ne transmet pas le nom du titulaire du compte Flooz /
            # T-Money : il ne vérifie rien (docs/paiements.md).
            lines.append('<p class="pay__note">Pokou certifié : tu confirmeras ton nom ensuite dans '
                         'l\'application.</p>')
        else:
            lines.append('<p class="pay__note">Pokou certifié : le mobile money vérifie ton nom automatiquement. '
                         'Par carte, tu confirmeras ton nom ensuite dans l\'application.</p>')
    return "\n      ".join(lines)


def _checkout_page(db: Session, token: str, payment: MarketplacePayment, user: User, error: str = "") -> HTMLResponse:
    label = (payment.metadata_json or {}).get("checkout_label") or "Achat Pokou"
    methods = registry.available_methods(db, checkout.payer_phone(payment, user))
    buttons = []
    for method in (METHOD_MOBILE_MONEY, METHOD_CARD):
        provider = methods.get(method)
        title, detail = _PAYGATE_LABEL if provider == paygate_client.NAME else _METHOD_LABELS[method]
        disabled = "" if provider else " disabled"
        detail = detail if provider else "Bientôt disponible"
        buttons.append(f"""        <button class="pay__method" type="submit" name="methode" value="{method}"{disabled}>
          <strong>{_e(title)}</strong><small>{_e(detail)}</small>
        </button>""")
    alert = f'\n      <p class="pay__error" role="alert">{_e(error)}</p>' if error else ""
    body = f"""      <p class="caps">Ton achat</p>
      <h1>{_e(label)}</h1>
      {_price_block(db, payment, user, methods.get(METHOD_MOBILE_MONEY))}{alert}
      <form class="pay__methods" method="post" action="/paiement/{_e(token)}">
        <p class="pay__choose">Choisis ton moyen de paiement</p>
{chr(10).join(buttons)}
      </form>
      <p class="pay__note">Ce lien est personnel et valable 30 minutes.</p>"""
    return _page("Paiement", body)


def _paygate_page(db: Session, token: str, payment: MarketplacePayment, user: User, error: str = "",
                  network: str = "", phone: str = "") -> HTMLResponse:
    """PayGate, paiement direct : Flooz ou T-Money et le numéro qui paie
    (celui du compte, modifiable). Le jeton n'est consommé qu'à l'envoi."""
    label = (payment.metadata_json or {}).get("checkout_label") or "Achat Pokou"
    config = paygate_settings.load(db)
    if not phone:
        local = paygate_client.normalize_phone(checkout.payer_phone(payment, user))
        phone = paygate_client.display_phone(local) if local else ""
        network = network or (paygate_client.guess_network(local) or "")
    choices = "\n".join(
        f"""          <label class="pay__network"><input type="radio" name="reseau" value="{code}"{" checked" if code == network else ""} required> {_e(name)}</label>"""
        for code, name in paygate_client.NETWORKS.items())
    alert = f'\n      <p class="pay__error" role="alert">{_e(error)}</p>' if error else ""
    redirect = ""
    if config.redirect_available:
        redirect = f"""
      <form class="pay__alt" method="post" action="/paiement/{_e(token)}">
        <input type="hidden" name="methode" value="{METHOD_MOBILE_MONEY}">
        <input type="hidden" name="voie" value="{paygate_settings.METHOD_REDIRECT}">
        <button class="pay__link" type="submit">Payer plutôt sur la page PayGate</button>
      </form>"""
    body = f"""      <p class="caps">Ton achat</p>
      <h1>{_e(label)}</h1>
      {_price_block(db, payment, user, paygate_client.NAME)}{alert}
      <form class="pay__form" method="post" action="/paiement/{_e(token)}">
        <input type="hidden" name="methode" value="{METHOD_MOBILE_MONEY}">
        <input type="hidden" name="voie" value="{paygate_settings.METHOD_DIRECT}">
        <fieldset class="pay__networks">
          <legend>Ton réseau</legend>
{choices}
        </fieldset>
        <label for="numero">Numéro qui paie</label>
        <input id="numero" name="numero" type="tel" inputmode="tel" autocomplete="tel" placeholder="+228 90 00 00 00" value="{_e(phone)}" required>
        <p class="pay__hint">Numéro Flooz ou T-Money du Togo, 8 chiffres.</p>
        <button class="btn btn--dark" type="submit">Payer {_money(payment.amount)}</button>
      </form>{redirect}
      <p class="pay__note">Tu valideras le paiement sur ton téléphone, avec ton code Flooz ou T-Money.
      <a href="/paiement/{_e(token)}">Changer de moyen de paiement</a></p>"""
    return _page("Paiement", body)


def _load(db: Session, request: Request, token: str):
    row = checkout.find_token(db, token)
    if row is None:
        return None, None, _message("Lien expiré", "Ce lien de paiement a déjà servi ou a expiré. "
                                    "Relance l'achat depuis l'application, ou depuis ton compte.",
                                    status_code=410, link=("/paiement/compte", "Mon compte"))
    payment = db.get(MarketplacePayment, row.payment_id)
    user = db.get(User, row.user_id)
    if payment is None or user is None or payment.user_id != user.id:
        return None, None, _message("Lien invalide", "Ce lien de paiement n'est pas valable.", status_code=404)
    signed_in = _site_user(request, db)
    if signed_in is not None and signed_in.id != user.id:
        return None, None, _message("Autre compte", "Ce lien de paiement appartient à un autre compte Pokou "
                                    "que celui connecté sur ce navigateur.", status_code=403)
    if payment.status != "PENDING":
        done = payment.status == "CONFIRMED"
        return None, None, _message("Paiement confirmé" if done else "Paiement clos",
                                    "Cet achat est déjà réglé." if done else "Cet achat n'est plus en attente.",
                                    tone="ok" if done else "")
    return payment, user, None


# ── Connexion (code SMS) ────────────────────────────────────────────────
# Déclarées AVANT /paiement/{jeton} : sinon « connexion » serait lu comme
# un jeton.


def _login_form(error: str = "", phone: str = "") -> HTMLResponse:
    alert = f'\n      <p class="pay__error" role="alert">{_e(error)}</p>' if error else ""
    return _page("Connexion", f"""      <p class="caps">Mon compte Pokou</p>
      <h1>Connexion</h1>
      <p class="pay__lead">Entre ton numéro : tu recevras le même code qu'à la connexion dans l'application.</p>{alert}
      <form class="pay__form" method="post" action="/paiement/connexion">
        <label for="phone">Numéro de téléphone</label>
        <input id="phone" name="phone" type="tel" inputmode="tel" autocomplete="tel" placeholder="+228 90 00 00 00" value="{_e(phone)}" required>
        <button class="btn btn--dark" type="submit">Recevoir un code</button>
      </form>""")


def _code_form(phone: str, error: str = "") -> HTMLResponse:
    alert = f'\n      <p class="pay__error" role="alert">{_e(error)}</p>' if error else ""
    return _page("Code", f"""      <p class="caps">Mon compte Pokou</p>
      <h1>Ton code</h1>
      <p class="pay__lead">Code envoyé au {_e(phone)}.</p>{alert}
      <form class="pay__form" method="post" action="/paiement/connexion/code">
        <input type="hidden" name="phone" value="{_e(phone)}">
        <label for="code">Code à 6 chiffres</label>
        <input id="code" name="code" inputmode="numeric" autocomplete="one-time-code" pattern="[0-9]{{6}}" maxlength="6" required>
        <button class="btn btn--dark" type="submit">Se connecter</button>
      </form>""")


def _pin_form(error: str = "") -> HTMLResponse:
    alert = f'\n      <p class="pay__error" role="alert">{_e(error)}</p>' if error else ""
    return _page("Vérification", f"""      <p class="caps">Vérification en deux étapes</p>
      <h1>Ton code PIN</h1>
      <p class="pay__lead">Ce compte est protégé par un code PIN.</p>{alert}
      <form class="pay__form" method="post" action="/paiement/connexion/pin">
        <label for="pin">Code PIN à 6 chiffres</label>
        <input id="pin" name="pin" type="password" inputmode="numeric" pattern="[0-9]{{6}}" maxlength="6" required>
        <button class="btn btn--dark" type="submit">Valider</button>
      </form>""")


def _signed_in(user: User) -> RedirectResponse:
    response = _redirect("/paiement/compte")
    _set_cookie(response, SESSION_COOKIE, _encode(user.id, _SESSION_TYPE, SESSION_TTL), SESSION_TTL)
    response.delete_cookie(PENDING_COOKIE, path="/paiement")
    return response


@router.get("/paiement/connexion")
def login_page():
    return _login_form()


@router.post("/paiement/connexion")
def login_send_code(phone: str = Form(...), db: Session = Depends(get_db)):
    from app.services.auth import otp_service

    try:
        normalized = otp_service.normalize_phone(phone)
        otp_service.generate_and_send_otp(db, normalized, purpose="site_login")
    except otp_service.OTPRateLimitError as exc:
        return _login_form(str(exc), phone)
    except otp_service.OTPInvalidError as exc:
        return _login_form(str(exc), phone)
    return _code_form(normalized)


@router.post("/paiement/connexion/code")
def login_check_code(phone: str = Form(...), code: str = Form(...), db: Session = Depends(get_db)):
    from app.api.v1.account.account_privacy import two_step_required
    from app.services.auth import otp_service

    try:
        normalized = otp_service.consume_otp(db, phone, code)
    except (otp_service.OTPInvalidError, otp_service.OTPRateLimitError) as exc:
        return _code_form(phone, str(exc))
    # Le site ne crée pas de compte : on s'inscrit dans l'application.
    user = db.query(User).filter(User.phone == normalized).first()
    if user is None or not user.is_active:
        return _login_form("Aucun compte Pokou actif pour ce numéro. Inscris-toi d'abord dans l'application.")
    if two_step_required(db, user.id):
        response = _pin_form()
        _set_cookie(response, PENDING_COOKIE, _encode(user.id, _PENDING_TYPE, PIN_TTL), PIN_TTL)
        return response
    return _signed_in(user)


@router.post("/paiement/connexion/pin")
def login_check_pin(request: Request, pin: str = Form(...), db: Session = Depends(get_db)):
    from app.api.v1.account.account_privacy import _check_pin

    user_id = _decode(request.cookies.get(PENDING_COOKIE), _PENDING_TYPE)
    user = db.get(User, user_id) if user_id else None
    if user is None:
        return _login_form("La vérification a expiré. Recommence.")
    try:
        # Le même contrôle — et le même compteur d'échecs — que l'application.
        _check_pin(user, pin)
    except HTTPException as exc:
        detail = exc.detail if isinstance(exc.detail, str) else "Code PIN incorrect."
        return _pin_form(detail)
    return _signed_in(user)


@router.post("/paiement/deconnexion")
def logout():
    response = _redirect("/paiement/connexion")
    response.delete_cookie(SESSION_COOKIE, path="/paiement")
    return response


# ── Compte : achats en attente, Pokou certifié, abonnements ────────────


@router.get("/paiement/compte")
def account_page(request: Request, db: Session = Depends(get_db)):
    from app.core.countries import module_open

    user = _site_user(request, db)
    if user is None:
        return _redirect("/paiement/connexion")
    since = datetime.utcnow() - timedelta(hours=24)
    pending = (
        db.query(MarketplacePayment)
        .filter(MarketplacePayment.user_id == user.id, MarketplacePayment.status == "PENDING",
                MarketplacePayment.created_at >= since)
        .order_by(MarketplacePayment.created_at.desc()).limit(10).all()
    )
    rows = "".join(
        f"""        <li><span>{_e((p.metadata_json or {}).get('checkout_label') or p.kind)}<small>{_money(p.amount)}</small></span>
          <form method="post" action="/paiement/compte/payer/{p.id}"><button class="btn btn--dark btn--sm" type="submit">Payer</button></form></li>
""" for p in pending)
    pending_block = (f'<ul class="pay__list">\n{rows}      </ul>' if rows
                     else '<p class="pay__note">Aucun achat en attente.</p>')

    certified_block = ""
    if module_open(db, user.phone, "certified"):
        from app.api.v1.certified.certified import PLANS, PRO_PLANS, price_quote

        def _plan_price(plan: dict) -> str:
            # Le prix du site, TVA du pays comprise là où la loi l'exige
            # (590 FCFA ou 2,99 € HT par mois : décision du 28 déc.).
            quote = price_quote(db, user, plan["price_ht"], plan.get("price_ht_eur"))
            if quote["currency"] == "EUR":
                return _money(quote["price_ttc_eur"], "EUR") + (" TTC" if quote["vat_rate"] > 0 else "")
            return _money(quote["price_ttc"]) + (" TTC" if quote["vat_rate"] > 0 else "")

        options = "".join(
            f'<label class="pay__option"><input type="radio" name="plan" value="{code}"{" checked" if i == 0 else ""}> '
            f'{_e(plan["label"])} · {_e(_plan_price(plan))}</label>'
            for i, (code, plan) in enumerate(PLANS.items()) if code not in PRO_PLANS
        )
        certified_block = f"""
      <h2>Pokou certifié</h2>
      <form class="pay__form" method="post" action="/paiement/compte/certifie">
        {options}
        <label for="full_name">Nom et prénom, comme sur ta pièce d'identité</label>
        <input id="full_name" name="full_name" autocomplete="name" value="{_e(user.full_name)}">
        <button class="btn btn--dark" type="submit">Continuer</button>
      </form>"""

    subs = (
        db.query(PaymentSubscription)
        .filter(PaymentSubscription.user_id == user.id, PaymentSubscription.status != "canceled")
        .all()
    )
    sub_rows = "".join(
        f"""        <li><span>{_e((s.metadata_json or {}).get('checkout_label') or s.kind)}<small>{'Prend fin à l’échéance' if s.cancel_at_period_end else 'Renouvellement automatique'}</small></span>
          {'' if s.cancel_at_period_end else f'<form method="post" action="/paiement/compte/resilier/{s.id}"><button class="btn btn--ghost btn--sm" type="submit">Résilier</button></form>'}</li>
""" for s in subs)
    subs_block = f'\n      <h2>Abonnements par carte</h2>\n      <ul class="pay__list">\n{sub_rows}      </ul>' if sub_rows else ""

    body = f"""      <p class="caps">Mon compte Pokou</p>
      <h1>{_e(user.full_name or user.phone)}</h1>
      <h2>Achats en attente</h2>
      {pending_block}{certified_block}{subs_block}
      <form method="post" action="/paiement/deconnexion"><button class="pay__link" type="submit">Se déconnecter</button></form>"""
    return _page("Mon compte", body)


@router.post("/paiement/compte/payer/{payment_id}")
def account_pay(payment_id: int, request: Request, db: Session = Depends(get_db)):
    user = _site_user(request, db)
    if user is None:
        return _redirect("/paiement/connexion")
    payment = db.get(MarketplacePayment, payment_id)
    if payment is None or payment.user_id != user.id or payment.status != "PENDING":
        return _message("Achat introuvable", "Cet achat n'est plus en attente.", status_code=404,
                        link=("/paiement/compte", "Mon compte"))
    token = checkout.issue_token(db, payment)
    db.commit()
    return _redirect(f"/paiement/{token}")


@router.post("/paiement/compte/certifie")
def account_certified(request: Request, plan: str = Form(...), full_name: str = Form(""),
                      db: Session = Depends(get_db)):
    """Pokou certifié depuis le site : la MÊME route que l'application
    (`/certified/subscribe`) — prix, contrôles et effets inchangés."""
    from app.api.v1.certified.certified import SubscribeBody, subscribe

    user = _site_user(request, db)
    if user is None:
        return _redirect("/paiement/connexion")
    try:
        body = SubscribeBody(plan=plan, full_name=full_name.strip() or None)
        result = subscribe(body, {"user_id": user.id}, db)
    except HTTPException as exc:
        return _message("Impossible", _e(exc.detail), status_code=exc.status_code, link=("/paiement/compte", "Mon compte"))
    except ValueError:
        return _message("Impossible", "Le nom saisi n'est pas valable.", status_code=422,
                        link=("/paiement/compte", "Mon compte"))
    if result.get("status") == "confirmed":
        return _message("Paiement confirmé", "Ton badge Pokou certifié est en place.", tone="ok")
    url = result.get("payment_url") or ""
    prefix = f"https://{get_settings().site_host}"
    # La page de paiement de ce même site : on y va par un chemin relatif.
    return _redirect(url[len(prefix):] if url.startswith(prefix) else url or "/paiement/compte")


@router.post("/paiement/compte/resilier/{subscription_id}")
def account_cancel_subscription(subscription_id: int, request: Request, db: Session = Depends(get_db)):
    """Résilie le RENOUVELLEMENT : la période payée court jusqu'à son terme."""
    import stripe

    user = _site_user(request, db)
    if user is None:
        return _redirect("/paiement/connexion")
    row = db.get(PaymentSubscription, subscription_id)
    if row is None or row.user_id != user.id:
        return _message("Abonnement introuvable", "Cet abonnement n'existe pas.", status_code=404,
                        link=("/paiement/compte", "Mon compte"))
    try:
        stripe.Subscription.modify(row.external_id, cancel_at_period_end=True, api_key=get_settings().stripe_secret_key)
    except stripe.StripeError:
        logger.exception("Résiliation Stripe impossible (%s)", row.external_id)
        return _message("Réessaie plus tard", "La résiliation n'a pas pu être enregistrée.", status_code=502,
                        link=("/paiement/compte", "Mon compte"))
    row.cancel_at_period_end = True
    row.updated_at = datetime.utcnow()
    db.commit()
    return _redirect("/paiement/compte")


# ── Stripe Connect : retours d'inscription d'une officine (fermé) ───────


@router.get("/paiement/connect/retour/{pharmacy_id}")
def connect_return(pharmacy_id: int, db: Session = Depends(get_db)):
    from app.services.payments import connect

    if not connect.enabled():
        raise HTTPException(status_code=404)
    row = connect.refresh_account(db, pharmacy_id)
    db.commit()
    state = connect.account_status(row)["status"]
    if state == "ready":
        return _message("Compte prêt", "Ta pharmacie peut recevoir les paiements par carte.", tone="ok")
    return _message("Inscription en cours", "Stripe vérifie les informations de ta pharmacie. "
                    "Tu peux revenir dans l'espace pharmacie.")


@router.get("/paiement/connect/relance/{pharmacy_id}")
def connect_refresh(pharmacy_id: int):
    from app.services.payments import connect

    if not connect.enabled():
        raise HTTPException(status_code=404)
    return _message("Lien expiré", "Le lien d'inscription Stripe a expiré. Relance l'inscription depuis l'espace pharmacie.")


# ── Retour du fournisseur ───────────────────────────────────────────────


@router.get("/paiement/retour/{payment_id}/{signature}")
def payment_return(payment_id: int, signature: str, issue: str = "", db: Session = Depends(get_db)):
    import hmac

    # PayDunya ajoute « ?token=… » à l'adresse de retour, qui porte déjà
    # « ?issue=… » : seul ce qui précède un éventuel « ? » compte.
    issue = issue.split("?", 1)[0]
    if not hmac.compare_digest(signature, checkout.return_signature(payment_id)):
        return _message("Lien invalide", "Ce lien de retour n'est pas valable.", status_code=404)
    payment = db.get(MarketplacePayment, payment_id)
    if payment is None:
        return _message("Lien invalide", "Ce paiement n'existe pas.", status_code=404)
    if issue != "annule":
        # Le webhook peut tarder de quelques secondes : l'état est relu chez
        # le fournisseur, par le même chemin de confirmation.
        checkout.refresh_from_provider(db, payment)
    back = "Tu peux revenir dans l'application Pokou : ton achat s'y met à jour."
    if payment.status == "CONFIRMED":
        return _message("Paiement confirmé", f"Merci ! {back}", tone="ok")
    if payment.status == "FAILED":
        return _message("Paiement non abouti", "Aucun montant n'a été prélevé. Tu peux relancer l'achat.",
                        link=("/paiement/compte", "Mon compte"), tone="ko")
    if issue == "annule":
        return _message("Paiement annulé", "Aucun montant n'a été prélevé. Tu peux relancer l'achat depuis "
                        "l'application ou depuis ton compte.", link=("/paiement/compte", "Mon compte"), tone="ko")
    metadata = payment.metadata_json or {}
    if payment.provider == paygate_client.NAME and metadata.get("paygate_flow") == paygate_settings.METHOD_DIRECT:
        # PayGate, paiement direct : la demande est partie vers le téléphone.
        # La page se recharge toute seule (sans script) ; le serveur relit
        # chez PayGate au plus toutes les 5 s.
        network = paygate_client.NETWORKS.get(metadata.get("paygate_network") or "", "Flooz / T-Money")
        number = paygate_client.display_phone(metadata.get("paygate_phone"))
        return _page("Validation", f"""      <div class="pay__state pay__state--wait" aria-hidden="true"></div>
      <h1>Valide le paiement sur ton téléphone</h1>
      <p class="pay__lead">Une demande de {_money(int(metadata.get('charged_amount') or payment.amount))} est
      envoyée au {_e(number)} ({_e(network)}). Valide-la avec ton code Flooz / T-Money.</p>
      <p class="pay__note" role="status">En attente de la confirmation de l'opérateur… Cette page se met à jour
      toute seule.</p>""", refresh=5)
    return _message("Confirmation en cours", f"Le paiement est en cours de confirmation par l'opérateur. {back}",
                    refresh=5)


# ── La page de paiement ─────────────────────────────────────────────────


@router.get("/paiement/{token}")
def payment_page(token: str, request: Request, db: Session = Depends(get_db)):
    payment, user, error = _load(db, request, token)
    if error is not None:
        return error
    return _checkout_page(db, token, payment, user)


def _paygate_options(db: Session, token: str, payment: MarketplacePayment, user: User, voie: str, reseau: str,
                     numero: str):
    """PayGate : (options de `start_checkout`, None) quand on peut payer, ou
    (None, page à afficher) — le formulaire Flooz / T-Money, ou une erreur.
    Le jeton n'est pas encore consommé."""
    config = paygate_settings.load(db)
    if voie == paygate_settings.METHOD_REDIRECT or (not voie and config.uses_redirect):
        if not config.redirect_available:
            return None, _paygate_page(db, token, payment, user, "La page PayGate n'est pas disponible : "
                                                                 "paie directement depuis ton téléphone.")
        return {"flow": paygate_settings.METHOD_REDIRECT}, None
    if voie != paygate_settings.METHOD_DIRECT:
        # Premier appui sur « Mobile money » : le choix du réseau et du numéro.
        return None, _paygate_page(db, token, payment, user)
    network = (reseau or "").strip().upper()
    phone = paygate_client.normalize_phone(numero)
    if network not in paygate_client.NETWORKS:
        return None, _paygate_page(db, token, payment, user, "Choisis Flooz ou T-Money.", network, numero)
    if phone is None:
        return None, _paygate_page(db, token, payment, user, "Numéro invalide : un numéro du Togo à 8 chiffres "
                                   "(par exemple +228 90 00 00 00).", network, numero)
    return {"flow": paygate_settings.METHOD_DIRECT, "network": network, "phone": phone}, None


@router.post("/paiement/{token}")
def payment_choose(token: str, request: Request, methode: str = Form(...), voie: str = Form(""),
                   reseau: str = Form(""), numero: str = Form(""), db: Session = Depends(get_db)):
    payment, user, error = _load(db, request, token)
    if error is not None:
        return error
    if methode not in (METHOD_MOBILE_MONEY, METHOD_CARD):
        return _checkout_page(db, token, payment, user, "Choisis un moyen de paiement.")
    provider = registry.provider_for(methode, db, checkout.payer_phone(payment, user))
    if provider is None:
        if methode == METHOD_MOBILE_MONEY:
            logger.error("Paiement %s : mobile money demandé mais aucun fournisseur adapté n'est configuré "
                         "(PayDunya n'est pas configuré, ou PayGate imposé sans clé)", payment.id)
            return _checkout_page(db, token, payment, user, registry.MOBILE_MONEY_UNAVAILABLE + ".")
        return _checkout_page(db, token, payment, user, "Ce moyen de paiement n'est pas disponible pour le moment.")
    options = None
    if provider.name == paygate_client.NAME:
        options, page = _paygate_options(db, token, payment, user, voie, reseau, numero)
        if page is not None:
            return page
    row = checkout.consume_token(db, token)
    if row is None:
        return _message("Lien expiré", "Ce lien de paiement a déjà servi ou a expiré.", status_code=410)
    try:
        session = checkout.start_checkout(db, payment, methode, user, options)
    except PaymentProviderError as exc:
        logger.warning("Paiement %s : ouverture impossible (%s) — %s", payment.id, methode, exc)
        # Le jeton n'a servi à rien : l'annulation le rend valable pour
        # réessayer (la consommation n'était pas encore validée).
        db.rollback()
        if options and options.get("flow") == paygate_settings.METHOD_DIRECT:
            return _paygate_page(db, token, payment, user, "PayGate n'a pas pu envoyer la demande de paiement. "
                                 "Vérifie le numéro et le réseau, puis réessaie.", options["network"],
                                 paygate_client.display_phone(options["phone"]))
        return _checkout_page(db, token, payment, user,
                              "Ce moyen de paiement ne répond pas pour le moment. Réessaie, ou choisis l'autre.")
    if not session.redirect_url:
        db.rollback()
        return _checkout_page(db, token, payment, user, "Ce moyen de paiement ne répond pas pour le moment.")
    db.commit()
    return _redirect(session.redirect_url)
