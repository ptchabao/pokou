"""Les seuils des alertes, et les règles de surveillance recommandées.

Pourquoi des colonnes `alerte_*` calculées par Pokou plutôt que des règles
composées dans Mahizu : une règle fiable combine presque toujours un ratio ET
un minimum de volume (« plus de 50 % ET plus de 5 comptes »), ou compare une
valeur à la moyenne des 7 jours précédents. Une surveillance Mahizu se règle
sur une colonne et un seuil. Pokou calcule donc la condition complète, avec
ses minimums, et l'envoie en 0/1 : la surveillance n'a plus qu'à guetter
« alerte_… > 0 ». Les colonnes brutes partent aussi, pour des règles
personnalisées.

Seuils ajustés au volume réel de fin décembre 2026 (relu chez Twilio et dans
le rapport du robot du 27/12) :
- une inscription normale coûte un SMS, et un SMS vers le Togo coûte
  environ 0,49 $ chez Twilio ;
- du 1er au 25 déc. : 0 à 5 SMS par jour, 0 à 2,20 $ de Twilio par jour ;
- 26 déc. (début du robot) : 25 SMS, 12,39 $ ; 27 déc. : 86 SMS, 42,67 $,
  83 comptes créés par le web en une nuit ;
- solde Twilio au 28 déc. : 30,89 $.
Les minimums de volume évitent qu'une seule inscription de nuit (moyenne à
0,1 par heure) ou un seul paiement échoué ne déclenche une alerte.

Docs : docs/mahizu-pilotage.md. La console (page « Pilotage Mahizu »)
affiche RULES telles quelles.
"""

# ── Seuils (utilisés pour calculer les colonnes alerte_*) ───────────────

#: Pic d'inscriptions sur une heure : plus de PEAK_FACTOR × la moyenne des
#: 7 jours précédents à la même heure, ET plus de PEAK_MIN inscriptions.
PEAK_FACTOR = 3.0
PEAK_MIN = 5
#: Refus pour plafond par adresse IP, sur une heure (le plafond est de
#: 20 demandes par heure et par adresse, voir otp_guard).
IP_REFUSALS_MAX_HOUR = 10
#: Comptes créés la veille encore non activés 24 h après : plus de
#: NON_ACTIVATED_RATE % de la cohorte, ET plus de NON_ACTIVATED_MIN comptes.
NON_ACTIVATED_RATE = 50.0
NON_ACTIVATED_MIN = 5
#: Taux de vérification des codes du jour sous VERIFY_RATE_MIN %, avec au
#: moins VERIFY_MIN_REQUESTS codes demandés.
VERIFY_RATE_MIN = 50.0
VERIFY_MIN_REQUESTS = 10
#: SMS refusés par Twilio : plus de SMS_FAIL_RATE %, sur au moins
#: SMS_FAIL_MIN SMS tentés.
SMS_FAIL_RATE = 20.0
SMS_FAIL_MIN = 5
#: Coût Twilio du jour : plus de COST_MAX_USD $, ou plus de COST_FACTOR ×
#: la moyenne des 7 jours précédents ET plus de COST_FACTOR_MIN_USD $.
COST_MAX_USD = 8.0
COST_FACTOR = 2.0
COST_FACTOR_MIN_USD = 3.0
#: Solde Twilio : bas sous BALANCE_LOW_USD $ (≈ 30 SMS), critique sous
#: BALANCE_CRITICAL_USD $ (≈ 10 SMS).
BALANCE_LOW_USD = 15.0
BALANCE_CRITICAL_USD = 5.0
#: Paiements : plus de PAYMENT_FAIL_RATE % d'échecs sur au moins
#: PAYMENT_FAIL_MIN paiements terminés (confirmés + échoués) dans la journée.
PAYMENT_FAIL_RATE = 30.0
PAYMENT_FAIL_MIN = 5
#: Activité : actifs du jour sous ACTIVITY_DROP_RATE % de la moyenne des
#: 7 jours précédents, quand cette moyenne dépasse ACTIVITY_MIN_AVERAGE et
#: repose sur au moins ACTIVITY_MIN_DAYS jours connus.
ACTIVITY_DROP_RATE = 50.0
ACTIVITY_MIN_AVERAGE = 20
ACTIVITY_MIN_DAYS = 5


# ── Règles recommandées (docs, console) ─────────────────────────────────

SEVERITY_LABELS = {"LOW": "Basse", "MEDIUM": "Moyenne", "HIGH": "Haute", "CRITICAL": "Critique"}

RULES = [
    {
        "key": "inscriptions_web",
        "source": "inscriptions_heure",
        "column": "inscriptions_web",
        "condition": "inscriptions_web > 0",
        "computed": "Comptes créés dans l'heure dont la première session est « web ». "
                    "Normalement toujours 0 : depuis le 27/12, le web ne crée plus de compte.",
        "window": "1 heure",
        "severity": "CRITICAL",
        "action": "Robot d'inscription probable, ou la garde « pas d'inscription par le web » "
                  "a sauté. Ouvrir la console › Codes de connexion (filtre web, dernières heures), "
                  "désactiver les comptes créés, vérifier otp_guard et le déploiement en cours.",
        "why": "Le robot des 26-27/12 a créé 83 comptes par le web en une nuit. Toute valeur "
               "non nulle est anormale : aucune fausse alerte attendue.",
    },
    {
        "key": "pic_inscriptions",
        "source": "inscriptions_heure",
        "column": "alerte_pic_inscriptions",
        "condition": "alerte_pic_inscriptions > 0",
        "computed": f"1 si les inscriptions de l'heure (app + web) dépassent {PEAK_FACTOR:g} × la "
                    f"moyenne des 7 jours précédents à la même heure ET sont plus de {PEAK_MIN}. "
                    "Colonnes brutes : inscriptions_app + inscriptions_web, inscriptions_moyenne_7j.",
        "window": "1 heure (comparée aux 7 jours précédents, même heure)",
        "severity": "HIGH",
        "action": "Regarder si une campagne explique le pic. Sinon : console › Codes de connexion, "
                  "chercher des numéros en série, une même adresse IP, des comptes jamais activés.",
        "why": f"Volume actuel : moins d'une inscription par heure. Le minimum de {PEAK_MIN} évite "
               "qu'une heure à 2 inscriptions (contre 0,1 de moyenne) ne déclenche.",
    },
    {
        "key": "refus_plafond_ip",
        "source": "inscriptions_heure",
        "column": "refus_plafond_ip",
        "condition": f"refus_plafond_ip > {IP_REFUSALS_MAX_HOUR}",
        "computed": "Demandes de code refusées dans l'heure parce qu'une même adresse IP a dépassé "
                    "son plafond (20 par heure, 80 par jour, réglables : otp_ip_limit_hour, otp_ip_limit_day).",
        "window": "1 heure",
        "severity": "HIGH",
        "action": "Un automate insiste depuis une même adresse. Le plafond le bloque déjà ; "
                  "vérifier dans Codes de connexion qu'aucun compte n'a été créé, et bloquer "
                  "l'adresse chez Cloudflare si cela dure.",
        "why": "Au Togo, une adresse est partagée par beaucoup d'abonnés (CGNAT) : quelques refus "
               "isolés sont possibles, plus de 10 en une heure ne l'est pas au volume actuel.",
    },
    {
        "key": "non_actives_24h",
        "source": "inscriptions_jour",
        "column": "alerte_non_actives",
        "condition": "alerte_non_actives > 0",
        "computed": f"1 si les comptes créés la veille encore non activés 24 h après (pas de nom ou "
                    f"conditions non acceptées) sont plus de {NON_ACTIVATED_RATE:g} % de ces comptes "
                    f"ET plus de {NON_ACTIVATED_MIN}. Colonnes brutes : comptes_non_actives_24h, "
                    "cohorte_24h_inscriptions, taux_non_actives_24h.",
        "window": "1 jour (cohorte de la veille, comptée après 24 h pleines)",
        "severity": "HIGH",
        "action": "Comptes créés sans jamais ouvrir l'appli : robot, ou blocage de l'écran "
                  "d'inscription après le code. Console › Codes de connexion, statut « Inscrit, non activé ».",
        "why": "Un utilisateur réel finit l'inscription dans la minute. Les comptes du robot n'ont "
               f"jamais été activés. Le minimum de {NON_ACTIVATED_MIN} évite l'alerte sur 2 comptes sur 3.",
    },
    {
        "key": "taux_verification",
        "source": "inscriptions_jour",
        "column": "alerte_verification",
        "condition": "alerte_verification > 0",
        "computed": f"1 si moins de {VERIFY_RATE_MIN:g} % des codes envoyés dans la journée ont été "
                    f"saisis, avec au moins {VERIFY_MIN_REQUESTS} codes demandés. Colonnes brutes : "
                    "taux_verification, codes_demandes.",
        "window": "1 jour",
        "severity": "HIGH",
        "action": "Les SMS arrivent mal (Moov Togo en particulier) ou Twilio Verify est en panne. "
                  "Console › Codes de connexion › « Voir chez Twilio » sur quelques numéros.",
        "why": "Volume actuel : moins de 10 codes par jour la plupart du temps ; sous ce minimum, "
               "un seul code non saisi ferait passer sous 50 %.",
    },
    {
        "key": "sms_echoues",
        "source": "inscriptions_jour",
        "column": "alerte_sms_echoues",
        "condition": "alerte_sms_echoues > 0",
        "computed": f"1 si plus de {SMS_FAIL_RATE:g} % des SMS de code ont été refusés par Twilio, "
                    f"sur au moins {SMS_FAIL_MIN} SMS. Colonnes brutes : sms_envoyes, sms_echoues, "
                    "taux_sms_echoues.",
        "window": "1 jour",
        "severity": "MEDIUM",
        "action": "Lire l'erreur Twilio dans Codes de connexion (colonne « Erreur ») : expéditeur "
                  "refusé, pays non autorisé, solde épuisé.",
        "why": "« Refusé » = refus immédiat de Twilio. La remise au téléphone se relit chez Twilio, "
               "à la demande ; le taux de vérification couvre les SMS acceptés mais jamais remis.",
    },
    {
        "key": "cout_twilio",
        "source": "twilio_jour",
        "column": "alerte_cout",
        "condition": "alerte_cout > 0",
        "computed": f"1 si le coût Twilio du jour dépasse {COST_MAX_USD:g} $, ou dépasse "
                    f"{COST_FACTOR:g} × la moyenne des 7 jours précédents ET {COST_FACTOR_MIN_USD:g} $. "
                    "Colonnes brutes : cout_total_usd, cout_sms_usd, cout_verify_usd, cout_moyenne_7j_usd.",
        "window": "1 jour (envoyé à 2 h UTC le lendemain)",
        "severity": "HIGH",
        "action": "Comparer avec les inscriptions du jour : un coût sans inscriptions = SMS envoyés "
                  "pour rien (robot, renvois en boucle). Couper Verify si besoin (réglage système).",
        "why": "Un SMS vers le Togo coûte ≈ 0,49 $. Jusqu'au 25/12 : 0 à 2,20 $ par jour ; le 26/12 : "
               f"12,39 $ ; le 27/12 (robot) : 42,67 $. {COST_MAX_USD:g} $ ≈ 16 SMS dans la journée.",
    },
    {
        "key": "solde_bas",
        "source": "twilio_jour",
        "column": "alerte_solde_bas",
        "condition": "alerte_solde_bas > 0",
        "computed": f"1 si le solde Twilio relu à l'envoi est sous {BALANCE_LOW_USD:g} $. Colonne brute : solde_usd.",
        "window": "Relevé quotidien",
        "severity": "HIGH",
        "action": "Recharger le compte Twilio : à 0 $, plus aucun code de connexion ne part.",
        "why": f"{BALANCE_LOW_USD:g} $ ≈ 30 SMS vers le Togo, quelques jours d'inscriptions normales.",
    },
    {
        "key": "solde_critique",
        "source": "twilio_jour",
        "column": "alerte_solde_critique",
        "condition": "alerte_solde_critique > 0",
        "computed": f"1 si le solde Twilio est sous {BALANCE_CRITICAL_USD:g} $.",
        "window": "Relevé quotidien",
        "severity": "CRITICAL",
        "action": "Recharger tout de suite : les inscriptions vont s'arrêter.",
        "why": f"{BALANCE_CRITICAL_USD:g} $ ≈ 10 SMS.",
    },
    {
        "key": "echec_paiements",
        "source": "paiements_jour",
        "column": "alerte_echec_paiements",
        "condition": "alerte_echec_paiements > 0",
        "computed": f"1 si plus de {PAYMENT_FAIL_RATE:g} % des paiements terminés du jour ont échoué, "
                    f"sur au moins {PAYMENT_FAIL_MIN}. Colonnes brutes : taux_echec, total_confirmes, "
                    "total_echoues, et le détail par fournisseur.",
        "window": "1 jour",
        "severity": "MEDIUM",
        "action": "Voir quel fournisseur échoue (colonnes *_echoues), puis console › Paiements : "
                  "« Tester la connexion », mode test/live, solde PayGate.",
        "why": "Quelques paiements par jour aujourd'hui : un seul échec sur deux ferait 50 %.",
    },
    {
        "key": "baisse_activite",
        "source": "activite_jour",
        "column": "alerte_baisse_activite",
        "condition": "alerte_baisse_activite > 0",
        "computed": f"1 si les utilisateurs actifs du jour sont sous {ACTIVITY_DROP_RATE:g} % de la "
                    f"moyenne des 7 jours précédents, quand cette moyenne dépasse {ACTIVITY_MIN_AVERAGE} "
                    f"et repose sur au moins {ACTIVITY_MIN_DAYS} jours connus. Colonnes brutes : "
                    "utilisateurs_actifs_jour, actifs_moyenne_7j.",
        "window": "1 jour (comparé aux 7 jours précédents)",
        "severity": "MEDIUM",
        "action": "Panne côté application (connexion, notifications, WebSocket) ou de l'API : "
                  "vérifier les erreurs du jour, les messages et appels (même source).",
        "why": "La moyenne minimale évite les alertes tant que l'audience est petite ; les jours "
               "sans relevé (rattrapage) ne comptent pas.",
    },
]
