"""Achat intégré iPhone (StoreKit 2) : vérification d'une transaction signée.

Apple impose l'achat intégré pour les options numériques vendues sur iPhone.
L'application envoie la transaction signée (JWS) que StoreKit 2 lui remet ;
ce module la VÉRIFIE avant que le serveur n'accorde quoi que ce soit :

1. la chaîne de certificats `x5c` de l'en-tête remonte à l'autorité racine
   d'Apple (empreinte SHA-256 épinglée, voir `APPLE_ROOT_CA_G3_SHA256`) ;
2. la signature du JWS est valide avec le certificat feuille ;
3. l'identifiant d'application (`bundleId`) est celui de Pokou ;
4. le produit est l'un de ceux que Pokou a configurés.

Rien ici n'appelle Apple : la signature suffit à prouver l'origine. Les
identifiants de produit viennent de la configuration (`IAP_PRODUCT_*`), car
ils sont créés dans App Store Connect.
"""
import base64
import json
from datetime import datetime, timezone
from typing import Iterable, Optional

from cryptography import x509
from cryptography.exceptions import InvalidSignature
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import ec, padding, rsa
from cryptography.hazmat.primitives.asymmetric.utils import encode_dss_signature

#: Empreinte SHA-256 du certificat « Apple Root CA - G3 »
#: (https://www.apple.com/certificateauthority/AppleRootCA-G3.cer).
APPLE_ROOT_CA_G3_SHA256 = "63343abfb89a6a03ebb57e9b3f5fa7be7c4f5c756f3017b3a8c488c3653e9179"


class InvalidTransaction(ValueError):
    pass


def _b64url(data: str) -> bytes:
    return base64.urlsafe_b64decode(data + "=" * (-len(data) % 4))


def _verify_signature(cert: x509.Certificate, signature: bytes, data: bytes, *, jws_ecdsa: bool) -> None:
    key = cert.public_key()
    if isinstance(key, ec.EllipticCurvePublicKey):
        if jws_ecdsa:
            half = len(signature) // 2
            signature = encode_dss_signature(int.from_bytes(signature[:half], "big"), int.from_bytes(signature[half:], "big"))
        key.verify(signature, data, ec.ECDSA(cert.signature_hash_algorithm or hashes.SHA256()))
    elif isinstance(key, rsa.RSAPublicKey):
        key.verify(signature, data, padding.PKCS1v15(), cert.signature_hash_algorithm or hashes.SHA256())
    else:  # pragma: no cover
        raise InvalidTransaction("Type de clé non pris en charge")


def verify_signed_transaction(
    signed: str,
    *,
    bundle_id: str,
    products: Iterable[str],
    root_fingerprints: Iterable[str] = (APPLE_ROOT_CA_G3_SHA256,),
    now: Optional[datetime] = None,
) -> dict:
    """Retourne les champs de la transaction si la signature est authentique."""
    try:
        header_b64, payload_b64, signature_b64 = signed.split(".")
        header = json.loads(_b64url(header_b64))
        payload = json.loads(_b64url(payload_b64))
        signature = _b64url(signature_b64)
        chain = [x509.load_der_x509_certificate(base64.b64decode(c)) for c in header["x5c"]]
    except Exception as exc:
        raise InvalidTransaction("Transaction illisible") from exc
    if header.get("alg") != "ES256" or len(chain) < 2:
        raise InvalidTransaction("Transaction non signée par Apple")
    now = now or datetime.now(timezone.utc)
    if now.tzinfo is None:
        now = now.replace(tzinfo=timezone.utc)

    # 1. La chaîne : chaque certificat est signé par le suivant, la racine
    #    est celle d'Apple (empreinte épinglée).
    root_ok = {f.lower() for f in root_fingerprints}
    try:
        for cert, issuer in zip(chain, chain[1:]):
            _verify_signature(issuer, cert.signature, cert.tbs_certificate_bytes, jws_ecdsa=False)
        for cert in chain:
            if cert.not_valid_before_utc > now or cert.not_valid_after_utc < now:
                raise InvalidTransaction("Certificat expiré")
        if chain[-1].fingerprint(hashes.SHA256()).hex() not in root_ok:
            raise InvalidTransaction("Racine inconnue")
        # 2. La signature du JWS, avec la clé de la feuille.
        _verify_signature(chain[0], signature, f"{header_b64}.{payload_b64}".encode(), jws_ecdsa=True)
    except InvalidSignature as exc:
        raise InvalidTransaction("Signature invalide") from exc

    if payload.get("bundleId") != bundle_id:
        raise InvalidTransaction("Autre application")
    if payload.get("productId") not in set(products):
        raise InvalidTransaction("Produit inconnu")
    return payload
