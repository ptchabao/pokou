"""Traduction d'un texte court (publication de chaîne) par les modèles de
langage déjà branchés.

Mêmes fournisseurs, dans le même ordre de repli que Baba (Gemini, Groq,
DeepSeek, Grok, Ollama — voir baba_service._providers) : une seule liste à
configurer pour toute l'API. Contrairement à Baba, il n'y a PAS de repli
sans modèle : une « traduction » inventée serait pire que pas de bouton.
D'où `available()`, que l'appli consulte pour décider d'afficher le bouton.
"""
import logging
from typing import Optional, Tuple

from app.services.baba import baba_service

logger = logging.getLogger(__name__)

#: Les langues de l'appli (mobile/lib/l10n) : on ne traduit que vers elles.
LANGUAGES = {
    "fr": "French",
    "en": "English",
    "es": "Spanish",
    "it": "Italian",
    "ru": "Russian",
    "ar": "Arabic",
}

_MAX_CHARS = 4000


class TranslationUnavailable(Exception):
    """Aucun fournisseur configuré, ou aucun n'a répondu."""


def available() -> bool:
    return bool(baba_service.configured_providers())


def _prompt(language: str) -> str:
    return (
        f"Translate the user's message into {LANGUAGES[language]}. "
        "Reply with the translation only: no quotes, no notes, no explanation. "
        "Keep emojis, numbers, prices, names and line breaks as they are. "
        "If the message is already in that language, return it unchanged."
    )


async def translate(text: str, language: str) -> Tuple[str, str]:
    """Renvoie (traduction, fournisseur). Lève TranslationUnavailable."""
    if language not in LANGUAGES:
        raise ValueError(language)
    messages = [
        {"role": "system", "content": _prompt(language)},
        {"role": "user", "content": text[:_MAX_CHARS]},
    ]
    for name, chat in baba_service._providers():
        try:
            result: Optional[str] = await chat(messages)
        except Exception:  # noqa: BLE001 — on passe au suivant
            logger.warning("Traduction : %s n'a pas répondu", name, exc_info=True)
            continue
        result = (result or "").strip()
        if result:
            return result[:_MAX_CHARS], name
    raise TranslationUnavailable()
