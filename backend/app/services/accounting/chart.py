"""Plan comptable SYSCOHADA révisé (classes 1 à 8 ; comptes à 2 et 3
chiffres usuels) et référentiels par défaut.

Les comptes de 1 et 2 chiffres sont des comptes de REGROUPEMENT (non
imputables) ; on écrit sur les comptes à 3 chiffres ou plus, et sur les
sous-comptes personnalisés. La classe 9 (engagements hors bilan et
comptabilité analytique de gestion) n'est présente que comme classe : ses
comptes se créent à la main (libellés non vérifiés, donc non inventés).
Libellés à faire valider par l'expert-comptable de l'entité.
"""
from __future__ import annotations

CHART_TEXT = """
1|Comptes de ressources durables
10|Capital
101|Capital social
104|Primes liées au capital social
105|Écarts de réévaluation
11|Réserves
111|Réserve légale
112|Réserves statutaires ou contractuelles
118|Autres réserves
12|Report à nouveau
121|Report à nouveau créditeur
129|Report à nouveau débiteur
13|Résultat net de l'exercice
131|Résultat net : bénéfice
139|Résultat net : perte
14|Subventions d'investissement
141|Subventions d'équipement
15|Provisions réglementées et fonds assimilés
16|Emprunts et dettes assimilées
161|Emprunts obligataires
162|Emprunts et dettes auprès des établissements de crédit
165|Dépôts et cautionnements reçus
168|Autres emprunts et dettes
17|Dettes de location-acquisition
18|Dettes liées à des participations et comptes de liaison des établissements et sociétés en participation
19|Provisions pour risques et charges
2|Comptes d'actif immobilisé
21|Immobilisations incorporelles
211|Frais de développement
212|Brevets, licences, concessions et droits similaires
213|Logiciels et sites internet
215|Fonds commercial
216|Droit au bail
22|Terrains
221|Terrains agricoles et forestiers
222|Terrains nus
223|Terrains bâtis
23|Bâtiments, installations techniques et agencements
231|Bâtiments industriels, agricoles, administratifs et commerciaux sur sol propre
232|Bâtiments industriels, agricoles, administratifs et commerciaux sur sol d'autrui
234|Aménagements, agencements et installations techniques
24|Matériel, mobilier et actifs biologiques
241|Matériel et outillage industriel et commercial
244|Matériel et mobilier
245|Matériel de transport
25|Avances et acomptes versés sur immobilisations
26|Titres de participation
27|Autres immobilisations financières
28|Amortissements
281|Amortissements des immobilisations incorporelles
283|Amortissements des bâtiments, installations techniques et agencements
284|Amortissements du matériel
29|Dépréciations des immobilisations
3|Comptes de stocks
31|Marchandises
311|Marchandises A
32|Matières premières et fournitures liées
33|Autres approvisionnements
34|Produits en cours
35|Services en cours
36|Produits finis
37|Produits intermédiaires et résiduels
38|Stocks en cours de route, en consignation ou en dépôt
39|Dépréciations des stocks
4|Comptes de tiers
40|Fournisseurs et comptes rattachés
401|Fournisseurs, dettes en compte
402|Fournisseurs, effets à payer
408|Fournisseurs, factures non parvenues
409|Fournisseurs débiteurs
4091|Fournisseurs, avances et acomptes versés
41|Clients et comptes rattachés
411|Clients
412|Clients, effets à recevoir
416|Créances clients litigieuses ou douteuses
418|Clients, produits à recevoir
419|Clients créditeurs
4191|Clients, avances et acomptes reçus
42|Personnel
421|Personnel, avances et acomptes
422|Personnel, rémunérations dues
428|Personnel, charges à payer et produits à recevoir
43|Organismes sociaux
431|Sécurité sociale
432|Caisses de retraite complémentaire
433|Autres organismes sociaux
44|État et collectivités publiques
441|État, impôt sur les bénéfices
442|État, autres impôts et taxes
443|État, TVA facturée
4431|État, TVA facturée sur ventes
4432|État, TVA facturée sur prestations de services
444|État, TVA due ou crédit de TVA
445|État, TVA récupérable
4451|État, TVA récupérable sur immobilisations
4452|État, TVA récupérable sur achats
447|État, impôts retenus à la source
45|Organismes internationaux
46|Associés et groupe
47|Débiteurs et créditeurs divers
471|Débiteurs et créditeurs divers
476|Charges constatées d'avance
477|Produits constatés d'avance
478|Écarts de conversion - Actif
479|Écarts de conversion - Passif
48|Créances et dettes hors activités ordinaires (HAO)
481|Fournisseurs d'investissements
49|Dépréciations et provisions pour risques à court terme
5|Comptes de trésorerie
50|Titres de placement
51|Valeurs à encaisser
52|Banques
521|Banques locales
53|Établissements financiers et assimilés
54|Instruments de trésorerie
55|Instruments de monnaie électronique
56|Banques, crédits de trésorerie et d'escompte
57|Caisse
571|Caisse siège social
58|Régies d'avances, accréditifs et virements de fonds
585|Virements de fonds
59|Dépréciations et provisions pour risques à court terme
6|Comptes de charges des activités ordinaires
60|Achats et variations de stocks
601|Achats de marchandises
602|Achats de matières premières et fournitures liées
603|Variations des stocks de biens achetés
604|Achats stockés de matières et fournitures consommables
605|Autres achats
608|Achats d'emballages
61|Transports
611|Transports sur achats
612|Transports sur ventes
62|Services extérieurs A
621|Sous-traitance générale
622|Locations et charges locatives
624|Entretien, réparations, remise en état et maintenance
625|Primes d'assurance
627|Publicité, publications, relations publiques
628|Frais de télécommunications
63|Services extérieurs B
631|Frais bancaires
632|Rémunérations d'intermédiaires et de conseils
633|Frais de formation du personnel
64|Impôts et taxes
641|Impôts et taxes directs
645|Impôts et taxes indirects
646|Droits d'enregistrement
647|Pénalités et amendes fiscales
65|Autres charges
651|Pertes sur créances clients et autres débiteurs
658|Charges diverses
66|Charges de personnel
661|Rémunérations directes versées au personnel national
662|Rémunérations directes versées au personnel non national
664|Charges sociales
67|Frais financiers et charges assimilées
671|Intérêts des emprunts
674|Autres intérêts
676|Pertes de change financières
68|Dotations aux amortissements
681|Dotations aux amortissements d'exploitation
6812|Dotations aux amortissements des immobilisations incorporelles
6813|Dotations aux amortissements des immobilisations corporelles
69|Dotations aux provisions et aux dépréciations
7|Comptes de produits des activités ordinaires
70|Ventes
701|Ventes de marchandises
702|Ventes de produits finis
705|Travaux facturés
706|Services vendus
707|Produits accessoires
71|Subventions d'exploitation
72|Production immobilisée
73|Variations des stocks de biens et de services produits
75|Autres produits
758|Produits divers
77|Revenus financiers et produits assimilés
771|Intérêts de prêts et créances diverses
773|Escomptes obtenus
776|Gains de change financiers
78|Transferts de charges
79|Reprises de provisions, de dépréciations et autres
8|Comptes des autres charges et des autres produits
81|Valeurs comptables des cessions d'immobilisations
82|Produits des cessions d'immobilisations
83|Charges hors activités ordinaires
84|Produits hors activités ordinaires
85|Dotations hors activités ordinaires
86|Reprises hors activités ordinaires
87|Participation des travailleurs
88|Subventions d'équilibre
89|Impôts sur le résultat
9|Comptes des engagements hors bilan et de la comptabilité analytique de gestion
"""

#: Comptes collectifs de tiers (une ligne exige un tiers).
COLLECTIVE = {"401", "402", "411", "412", "421", "422", "431", "432", "433", "441", "442", "447", "471", "4091", "4191"}

#: Compte collectif par défaut selon le type de tiers.
TIER_KINDS = {
    "CLIENT": "411", "FOURNISSEUR": "401", "SALARIE": "422",
    "ADMINISTRATION": "442", "BANQUE": "471", "PARTENAIRE": "471",
}
TIER_LABELS = {
    "CLIENT": "Client", "FOURNISSEUR": "Fournisseur", "SALARIE": "Salarié",
    "ADMINISTRATION": "Administration", "BANQUE": "Banque", "PARTENAIRE": "Partenaire",
}

JOURNALS = [
    ("VT", "Journal des ventes", "VT"), ("AC", "Journal des achats", "AC"),
    ("BQ", "Journal de banque", "BQ"), ("CA", "Journal de caisse", "CA"),
    ("OD", "Opérations diverses", "OD"), ("AN", "À-nouveaux", "AN"),
]

CURRENCIES = [
    ("XOF", "Franc CFA (UEMOA)", 0, True), ("XAF", "Franc CFA (CEMAC)", 0, False),
    ("EUR", "Euro", 2, False), ("USD", "Dollar américain", 2, False),
]


def parse_chart() -> list[dict]:
    rows = []
    for line in CHART_TEXT.strip().splitlines():
        code, label = line.split("|", 1)
        rows.append({
            "code": code, "label": label, "class_no": int(code[0]),
            "is_header": len(code) <= 2, "is_collective": code in COLLECTIVE,
        })
    return rows


def seed_reference(conn) -> None:
    """Insère, sans doublon, le plan, les journaux et les devises.
    Idempotent : peut être relancé sans rien casser ni écraser."""
    import sqlalchemy as sa
    from app.models.accounting import AccAccount, AccCurrency, AccJournal, AccVatRate
    T = AccAccount.__table__
    have = {r[0] for r in conn.execute(sa.select(T.c.code))}
    new = [dict(r, is_system=True, is_active=True) for r in parse_chart() if r["code"] not in have]
    if new:
        conn.execute(sa.insert(T), new)
    J = AccJournal.__table__
    have = {r[0] for r in conn.execute(sa.select(J.c.code))}
    new = [dict(code=c, label=l, kind=k, is_active=True) for c, l, k in JOURNALS if c not in have]
    if new:
        conn.execute(sa.insert(J), new)
    C = AccCurrency.__table__
    have = {r[0] for r in conn.execute(sa.select(C.c.code))}
    new = [dict(code=c, label=l, decimals=d, is_base=b) for c, l, d, b in CURRENCIES if c not in have]
    if new:
        conn.execute(sa.insert(C), new)
    V = AccVatRate.__table__
    if not conn.execute(sa.select(sa.func.count()).select_from(V)).scalar():
        conn.execute(sa.insert(V), [
            dict(country=None, label="Taux normal", rate=18, is_default=True, is_active=True),
            dict(country=None, label="Exonéré", rate=0, is_default=False, is_active=True),
        ])
