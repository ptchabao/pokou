"""Pilotage Mahizu : Pokou envoie ses indicateurs d'exploitation agrégés à
Mahizu (compte « Pokou Messenger »), les surveillances réglées dans Mahizu
lèvent des alertes, et ces alertes reviennent par webhook signé.

Sans rapport avec l'intégration Mahizu de l'appli mobile
(`mobile/lib/core/mahizu/`, `api.mahizu.com`) : noms distincts partout
(`mahizu_pilotage`, MAHIZU_PILOTAGE_*).

- config.py : clé API et secret du webhook (console, repli environnement) ;
- client.py : l'API Mahizu (délai court, 429, jamais la clé dans un journal) ;
- sources.py : les cinq sources, leurs colonnes, leurs identifiants de ligne ;
- metrics.py : le calcul des agrégats — aucune donnée personnelle ;
- twilio_usage.py : coûts et solde Twilio, en lecture ;
- push.py : ce qui est dû, ce qui manque, l'envoi, l'état ;
- signals.py : webhook, registre des alertes, prévenance de l'équipe ;
- rules.py : seuils et règles de surveillance recommandées.

Documentation : docs/mahizu-pilotage.md.
"""
