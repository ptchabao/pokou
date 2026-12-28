# Pilotage Mahizu : indicateurs et alertes

Pokou envoie ses **indicateurs d'exploitation agrégés** à Mahizu, la plateforme
de pilotage et d'alertes de l'entreprise (compte « Pokou Messenger »). Les
surveillances réglées dans Mahizu lèvent des alertes, et ces alertes reviennent
dans Pokou par un **webhook signé**. Le but est d'être prévenu vite :

- d'un robot d'inscription, comme celui des 26 et 27 déc. 2026 (83 comptes
  créés par le web en une nuit, voir `backend/app/services/auth/otp_guard.py`) ;
- d'une chute de remise des SMS ;
- d'une dérive des coûts Twilio ;
- d'échecs de paiement ;
- d'une baisse d'activité.

> **À ne pas confondre** avec l'intégration Mahizu de l'appli mobile
> (`mobile/lib/core/mahizu/`, `api.mahizu.com`, `MAHIZU_API_BASE_URL`). Ce
> branchement est séparé, et ses noms sont distincts : `mahizu_pilotage`,
> `MAHIZU_PILOTAGE_*`.

Code : `backend/app/services/mahizu_pilotage/`. Console : page
**Pilotage Mahizu**, dans le groupe « Pilotage ».

## Ce qui part, et ce qui ne part jamais

Ne partent que des **comptes agrégés** par jour ou par heure, en UTC (le Togo
vit à l'heure UTC). Aucune donnée personnelle ne part :

- ni numéro ;
- ni nom ;
- ni contenu (les messages sont chiffrés de bout en bout : on n'en compte que
  les lignes) ;
- ni adresse IP. Pour les adresses, seul part le *nombre* d'adresses distinctes.

Un test vérifie que rien de tout cela n'apparaît dans les envois
(`tests/test_mahizu_pilotage.py`).

**Inscription.** Un compte `users` créé dans la période. Sont exclus les
robots Pokou Business, les comptes de test, le compte de revue des stores et
les comptes de l'équipe. L'inscription est comptée « web » si la **première
session** du compte (`tokens.client`) est « web », et « app » sinon.

**Compte activé.** Il a un nom affiché **et** a accepté les conditions. C'est
la règle `needs_onboarding` de `/auth/me`, la même que la console « Codes de
connexion ».

## Les cinq sources

Chaque source garde un **nom stable**. C'est par ce nom qu'elle est retrouvée
chez Mahizu si son identifiant, mémorisé dans les réglages système
(`mahizu_pilotage_ds_*`), se perd.

Chaque ligne porte un `id` stable, par exemple `inscriptions-2026-12-27` ou
`inscriptions-h-2026-12-27T14`. Mahizu **ignore** une ligne dont l'`id`
existe déjà : un renvoi ne crée donc jamais de doublon. En contrepartie, une
ligne ne se met jamais à jour. Un jour ou une heure ne part donc qu'une fois
**terminé**.

Une source est créée une seule fois, par l'envoi (`upload`) d'un CSV qui
contient l'en-tête et la ligne la plus récente. Cette ligne est complète :
c'est elle qui fixe le schéma.

### « Pokou · Inscriptions (heure) · AAAA »

L'heure terminée est envoyée 2 minutes après sa fin. C'est cette source qui
détecte un robot dans l'heure.

| Colonne | Contenu |
|---|---|
| `datetime_heure` | début de l'heure (`2026-12-27 01:00:00`, UTC) |
| `inscriptions_app`, `inscriptions_web` | comptes créés dans l'heure, selon leur première session |
| `codes_demandes` | demandes de code acceptées (hors compte de revue) |
| `refus` | demandes de code refusées, tous motifs |
| `refus_plafond_ip` | refus pour plafond par adresse IP |
| `refus_web_sans_compte` | refus « le web ne crée pas de compte » |
| `inscriptions_moyenne_7j` | moyenne des inscriptions à la même heure, sur les 7 jours précédents |
| `alerte_pic_inscriptions` | 1 si inscriptions > 3 × la moyenne **et** > 5 |

**Rotation annuelle (plafond de 10 000 lignes).** Une source par heure prend
8 760 lignes par an. Elle est donc **datée par année** :

- la première, « … · 2027 », reçoit aussi le rattrapage de décembre 2026,
  soit 720 + 8 760 = 9 480 lignes ;
- le 1er janvier, à la première heure terminée, Pokou crée « … · 2028 »,
  et ainsi de suite chaque année.

Les surveillances Mahizu sont attachées à une source. **Chaque 1er janvier, il
faut donc recopier les trois surveillances de la source par heure sur la
nouvelle source.** En décembre, la console le rappelle.

### « Pokou · Inscriptions et codes (jour) »

La veille est envoyée à 00 h 15 UTC.

| Colonne | Contenu |
|---|---|
| `date` | le jour |
| `inscriptions_app`, `inscriptions_web` | comptes créés ce jour |
| `comptes_actives` | parmi eux, ceux qui sont activés au moment de l'envoi |
| `comptes_non_actives_24h` | comptes créés **la veille** (`cohorte_24h_date`) et toujours pas activés, 24 h pleines après |
| `cohorte_24h_date`, `cohorte_24h_inscriptions` | la cohorte comptée et sa taille |
| `taux_non_actives_24h` | % de cette cohorte qui n'est pas activée |
| `codes_demandes`, `codes_verifies` | codes envoyés ce jour, et ceux qui ont été saisis |
| `taux_verification` | % de codes saisis (100 s'il n'y a eu aucun code) |
| `refus_web_sans_compte`, `refus_plafond_ip` | refus de la garde anti-robot |
| `ips_distinctes_refusees` | **nombre** d'adresses distinctes parmi les refus |
| `sms_envoyes`, `sms_echoues` | SMS de code acceptés, ou refusés tout de suite par Twilio |
| `taux_sms_echoues` | % de SMS refusés (0 s'il n'y a eu aucun SMS) |
| `appels_code` | codes donnés par appel vocal (Verify) |
| `alerte_non_actives`, `alerte_verification`, `alerte_sms_echoues` | voir les règles |

Pourquoi la cohorte de la veille : la table `users` ne garde pas la date
d'activation. Le seul moyen honnête de compter « encore non activé après
24 h » est de regarder les comptes créés la veille, qui ont tous plus de 24 h
au moment de l'envoi de 00 h 15.

Les sources sont `otp_request_log`, qui reprend aussi l'historique de
`phone_otps` sur 90 jours, `users` et `tokens.client`.

### « Pokou · Paiements (jour) »

La veille est envoyée à 00 h 15 UTC. Pour chaque fournisseur (`paygate`,
`paydunya`, `stripe`, `app_store`), quatre colonnes : `_crees`, `_confirmes`,
`_echoues` et `_montant_fcfa`.

S'y ajoutent `total_crees`, `total_confirmes`, `total_echoues`,
`montant_confirme_fcfa`, `taux_echec` (échoués / terminés) et
`alerte_echec_paiements`.

- **Paiements comptés.** Ce sont ceux de `marketplace_payments` **créés** dans
  la journée, avec ce qu'ils sont devenus. Les paiements « test » (simulés)
  sont exclus.
- **App Store.** Sont comptés les abonnements Pokou certifié payés pour la
  première fois ce jour-là. Apple ne dit rien des achats refusés, et les
  renouvellements ne sont pas comptés. Le montant est le prix catalogue HT.

### « Pokou · Activité (jour) »

La veille est envoyée à 00 h 15 UTC. Colonnes :

- `utilisateurs_actifs_jour` : les comptes vus depuis le début du jour, d'après
  `last_seen_at` ;
- `messages_envoyes` : messages directs et de groupe. Seules les lignes sont
  comptées, jamais leur contenu ;
- `appels` ;
- `statuts_publies` ;
- `nouveaux_groupes` ;
- `actifs_moyenne_7j` ;
- `alerte_baisse_activite`.

`last_seen_at` ne garde que la dernière visite, et les statuts sont effacés
après 24 h. Pour les jours **rattrapés**, `utilisateurs_actifs_jour` et
`statuts_publies` partent donc vides. La moyenne sur 7 jours est relue dans le
registre des lignes envoyées.

### « Pokou · Twilio (jour) »

La veille est envoyée à **2 h UTC**, parce que les relevés Twilio se complètent
avec retard. Twilio est lu **en lecture seule**, avec les identifiants déjà
configurés.

| Colonne | Contenu |
|---|---|
| `cout_sms_usd` | catégorie `sms`, y compris les SMS envoyés par Verify |
| `cout_verify_usd` | `authy-phone-verifications` (forfait Verify) et `verify-whatsapp-template-business-initiated` |
| `cout_total_usd` | `totalprice`, tout ce que Twilio facture ce jour-là |
| `cout_moyenne_7j_usd` | moyenne des 7 jours précédents |
| `solde_usd` | solde relu à l'envoi ; vide pour les jours rattrapés |
| `alerte_cout`, `alerte_solde_bas`, `alerte_solde_critique` | voir les règles |

Sans identifiants Twilio, cette source n'est pas alimentée.

## Fréquence d'envoi

L'ordonnanceur (`core/scheduler.py`, une seule instance grâce au verrou
distribué) fait un tour **toutes les 5 minutes**. Chaque tour envoie ce qui
est **dû** et **manque encore** dans le registre `mahizu_pilotage_rows` :

| Source | Quand |
|---|---|
| Inscriptions (heure) | chaque heure, entre 2 et 7 minutes après sa fin |
| Inscriptions et codes, Paiements, Activité | la veille, entre 00 h 15 et 00 h 20 UTC |
| Twilio | la veille, entre 2 h 00 et 2 h 05 UTC |

**Rattrapage.**

- Au premier lancement, les 30 derniers jours partent, soit 720 heures et
  30 jours par source.
- Après une panne, ce qui manque part. Les identifiants stables évitent les
  doublons, même si le registre se perd.
- Une ligne ne pouvant pas être mise à jour, une journée n'est envoyée qu'une
  fois close : à 00 h 15, ou à 2 h pour Twilio. La vue de la journée en cours
  est donnée par la source par heure.

**Garanties.**

- **Sans clé**, rien n'est tenté.
- **Une panne de Mahizu** (ou de Twilio) est journalisée et inscrite dans l'état
  affiché par la console. Elle ne remonte jamais à l'API, et le tour suivant
  réessaie.
- **Si Mahizu refuse la clé** (401), plus aucun essai n'est fait pendant une
  heure avec la même clé. Le bouton « Envoyer maintenant » passe outre.
- **Un 429** (120 requêtes par minute) déclenche une attente, selon
  `Retry-After` (10 s par défaut, 30 s au plus), puis deux nouveaux essais au
  plus.
- **Une source pleine** (413) est signalée dans la console.
- **Une source supprimée chez Mahizu** (404) est recréée, et ses lignes sont
  renvoyées.
- **La clé** n'apparaît dans aucun journal ni aucun message d'erreur.

## Webhook et prévenance

`POST https://api.pokou.app/api/v1/webhooks/mahizu`

- L'en-tête `X-MAHIZU-Signature` doit valoir HMAC-SHA256(secret,
  `json.dumps(payload, sort_keys=True, separators=(",", ":"))`), en
  hexadécimal. La comparaison se fait en temps constant.
- Si la signature est absente ou fausse, ou si le secret n'est pas configuré,
  la réponse est **401**.
- **Idempotence par `data.id`.** La table `mahizu_signals` a un `mahizu_id`
  unique. Une alerte rejouée, ou déjà rattrapée par la relecture, ne crée rien
  et ne prévient personne une seconde fois.
- `signal.created` est enregistré. `financial_entry.created` et les autres
  évènements reçoivent un accusé, puis sont ignorés.
- Mahizu exige une réponse sous 5 s et ne renvoie jamais un webhook perdu. La
  console propose donc une **relecture** (`GET /mahizu/signals`, les 100
  dernières alertes) qui inscrit celles qui manquent.

**Prévenance de l'équipe (gravités HIGH et CRITICAL).** Une notification est
inscrite dans le centre de notifications, avec un **push** à chaque compte de
l'équipe qui a `pilotage.view` (les administrateurs). C'est le canal le plus
sûr dont dispose le projet :

- il n'existe aucun envoi d'e-mail (pas de SMTP) ;
- un SMS coûte environ 0,49 $ vers le Togo, et il passerait par le Twilio dont
  l'alerte signale peut-être la panne ou l'épuisement.

Le push part dans un fil séparé, ce qui laisse le webhook répondre largement
sous les 5 s. Les alertes rattrapées par la relecture ne préviennent l'équipe
que si elles ont moins de 6 h. Toutes les alertes, quelle que soit leur
gravité, figurent dans la console, avec « Marquer comme traitée ».

## Règles de surveillance recommandées

**Pourquoi des colonnes `alerte_*`.** Une règle fiable combine presque
toujours un ratio et un minimum de volume (« plus de 50 % et plus de
5 comptes »), ou compare une valeur à la moyenne des 7 jours précédents. Une
surveillance Mahizu se règle sur une colonne et un seuil. Pokou calcule donc
la condition complète, minimums compris, et l'envoie sous forme de 0 ou 1.
Dans Mahizu, il suffit de surveiller « `alerte_…` > 0 ». Les colonnes brutes
partent aussi, pour des règles personnalisées. Les seuils sont dans
`services/mahizu_pilotage/rules.py`, et la console les affiche.

### Volume réel constaté (fin décembre 2026)

| Mesure | Valeur |
|---|---|
| Coût d'un SMS vers le Togo chez Twilio | environ 0,49 $ |
| Du 1er au 25 déc. | 0 à 5 SMS par jour, 0 à 2,20 $ de Twilio par jour |
| 26 déc. (début du robot) | 25 SMS, 12,39 $ |
| 27 déc. (le robot) | 86 SMS, 42,67 $, 83 comptes web en une nuit |
| Solde Twilio au 28 déc. | 30,89 $ |
| Inscriptions par heure, hors robot | moins d'une |
| Codes par jour, la plupart du temps | moins de 10 |

Les seuils du cahier ont été **abaissés** à ce volume (15 $ → 8 $ par jour,
20 → 10 codes, 10 → 5 comptes, 20 → 10 refus par heure). Les **minimums de
volume** évitent les fausses alertes du lancement.

| # | Source | Colonne et condition | Fenêtre | Gravité | Que faire |
|---|---|---|---|---|---|
| 1 | Inscriptions (heure) | `inscriptions_web` > 0 | 1 h | **Critique** | Robot probable, ou la garde « pas d'inscription par le web » a sauté : console › Codes de connexion (web, dernières heures), désactiver les comptes, vérifier `otp_guard` et le déploiement. |
| 2 | Inscriptions (heure) | `alerte_pic_inscriptions` > 0, c'est-à-dire inscriptions > 3 × la moyenne des 7 jours à la même heure **et** > 5 | 1 h | Haute | Campagne en cours ? Sinon, chercher des numéros en série, une même IP, des comptes jamais activés. |
| 3 | Inscriptions (heure) | `refus_plafond_ip` > 10 | 1 h | Haute | Un automate insiste depuis une adresse. Le plafond le bloque déjà ; vérifier qu'aucun compte n'a été créé, et bloquer l'adresse chez Cloudflare si cela dure. |
| 4 | Inscriptions et codes (jour) | `alerte_non_actives` > 0 : cohorte de la veille non activée à plus de 50 % **et** plus de 5 comptes | 1 j | Haute | Comptes créés sans ouvrir l'appli (robot), ou écran d'inscription bloqué après le code. |
| 5 | Inscriptions et codes (jour) | `alerte_verification` > 0 : `taux_verification` < 50 % **et** au moins 10 codes demandés | 1 j | Haute | SMS mal remis (Moov Togo) ou Verify en panne : « Voir chez Twilio » sur quelques numéros. |
| 6 | Inscriptions et codes (jour) | `alerte_sms_echoues` > 0 : plus de 20 % de SMS refusés **et** au moins 5 SMS | 1 j | Moyenne | Lire l'erreur Twilio dans Codes de connexion : expéditeur refusé, pays bloqué, solde. |
| 7 | Twilio (jour) | `alerte_cout` > 0 : coût total > 8 $, **ou** > 2 × la moyenne des 7 jours **et** > 3 $ | 1 j | Haute | Un coût sans inscriptions signale des SMS envoyés pour rien (robot, renvois en boucle). |
| 8 | Twilio (jour) | `alerte_solde_bas` > 0 : `solde_usd` < 15 $ | relevé quotidien | Haute | Recharger Twilio (15 $ ≈ 30 SMS). |
| 9 | Twilio (jour) | `alerte_solde_critique` > 0 : `solde_usd` < 5 $ | relevé quotidien | **Critique** | Recharger tout de suite : les codes vont s'arrêter. |
| 10 | Paiements (jour) | `alerte_echec_paiements` > 0 : `taux_echec` > 30 % **et** au moins 5 paiements terminés | 1 j | Moyenne | Voir quel fournisseur échoue (`*_echoues`), puis console › Paiements : test de connexion, mode, solde. |
| 11 | Activité (jour) | `alerte_baisse_activite` > 0 : actifs < 50 % de la moyenne des 7 jours, si cette moyenne est ≥ 20 et repose sur au moins 5 jours connus | 1 j | Moyenne | Panne côté application ou API : connexion, WebSocket, notifications. |

Justification des seuils retenus :

- **(1)** Depuis le 27 déc., le web ne crée plus aucun compte : toute valeur
  non nulle est anormale.
- **(2)** Avec une moyenne de 0,1 inscription par heure, une heure à
  2 inscriptions serait déjà « 20 fois plus ». Le minimum de 5 l'empêche de
  déclencher. Le robot en faisait 10 à 100 par heure.
- **(3)** Le plafond est de 20 demandes par heure et par adresse. Au Togo, une
  adresse est partagée entre beaucoup d'abonnés (CGNAT), donc quelques refus
  sont possibles. Plus de 10 refus en une heure ne l'est pas, au volume
  actuel.
- **(4)** Un vrai utilisateur finit l'inscription dans la minute. Avec
  2 inscriptions par jour, un seul abandon ferait déjà 50 %, d'où le minimum
  de 5 comptes.
- **(5)** Avec moins de 10 codes par jour, un seul code non saisi ferait passer
  le taux sous 50 %.
- **(7)** 8 $ représentent environ 16 SMS dans la journée : plus de trois fois
  le volume normal, et le robot du 26 déc. aurait été vu dès le premier jour.
  Le plancher de 3 $ évite qu'un « doublement » de 0,50 $ à 1 $ ne déclenche.
- **(8, 9)** Au rythme normal (environ 1 $ par jour), 15 $ laissent environ
  deux semaines. Un robot vide 30 $ en une nuit, d'où le second seuil, à 5 $.
- **(10)** Il n'y a que quelques paiements par jour : un seul échec sur deux
  ferait 50 %.
- **(11)** Pas d'alerte tant que l'audience est petite, ni pendant la première
  semaine.

**Au lancement, pour éviter les fausses alertes :**

1. Régler les surveillances **après** le premier envoi, qui contient le
   rattrapage de 30 jours. Les lignes anciennes n'ont alors aucune
   surveillance à déclencher, et les colonnes vides des jours rattrapés
   (actifs, solde) ne comptent pas.
2. Ne régler que les **colonnes `alerte_*`** et la règle (1). Leurs minimums de
   volume font le tri.
3. Revoir les seuils dans `rules.py` quand le volume aura décuplé, par exemple
   au-delà de 50 inscriptions par jour.

## Mise en service : ce que le propriétaire fait dans Mahizu

1. **Clé API.** Dans Mahizu, Paramètres › Clés API, créer une clé (elle n'est
   affichée qu'une fois). La saisir dans la console, page Pilotage Mahizu ›
   Réglages, ou dans `MAHIZU_PILOTAGE_API_KEY`. Cliquer « Tester la
   connexion », puis « Envoyer maintenant ». Les cinq sources apparaissent
   dans Mahizu, rattrapage compris.
2. **Webhook.** Dans Paramètres › Clés API › Webhooks, ajouter
   `https://api.pokou.app/api/v1/webhooks/mahizu` pour l'évènement
   `signal.created`. Copier le **secret de signature** (affiché une seule fois)
   dans la console, champ « Secret du webhook », ou dans
   `MAHIZU_PILOTAGE_WEBHOOK_SECRET`.
3. **Surveillances.** Dans la section Vigilance, créer les 11 règles du
   tableau, chacune sur sa source, sa colonne et avec sa gravité. La console
   les affiche, avec un bouton pour les copier. L'API Mahizu ne permet pas de
   les créer : elle les refuse avec une clé (401).
4. **Chaque 1er janvier**, recopier les règles 1 à 3 sur la nouvelle source
   « Pokou · Inscriptions (heure) · AAAA ».
