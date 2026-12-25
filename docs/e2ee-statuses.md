# Chiffrement de bout en bout des statuts

Les statuts texte, les légendes et les médias publiés par l'application sont
chiffrés sur l'appareil avant leur envoi. Le serveur ne reçoit jamais de texte
ou de légende en clair ; les fichiers photo/vidéo sont chiffrés avec
`MediaCipher` et téléversés comme `application/octet-stream` sous le nom opaque
`pokou.bin`. Chaque destinataire reçoit sa propre enveloppe créée avec
`E2EEService`. Aucun mécanisme cryptographique ni dépendance supplémentaire
n'a été introduit.

`GET /api/v1/status/audience` fournit les identifiants correspondant à
l'audience effective des règles de confidentialité et de découverte du fil.
La création recalcule cette audience et renvoie `409` si elle a changé depuis
le chiffrement côté client. Le serveur n'accepte ni champ texte en clair ni
média dont les marqueurs ne sont pas opaques. Il conserve une enveloppe E2EE
distincte pour chaque destinataire et ne sérialise que celle du lecteur ;
l'accès direct au média applique les mêmes règles et exige une enveloppe
destinataire.

Les enveloppes E2EE font avancer un ratchet et ne peuvent être ouvertes qu'une
fois. Le client conserve donc les statuts ouverts dans son cache SQLCipher avant
de les afficher à nouveau. L'auteur garde sa propre publication et la clé de
média dans ce cache local chiffré, puisqu'il ne peut pas ouvrir son propre
message ratchet d'envoi comme un message reçu. La copie auteur est liée à
l'appareil, comme le cache des messages déchiffrés.

La migration `0011` supprime les anciennes lignes de statut, leurs vues et
l'ancienne colonne texte avant d'activer le nouveau format. Les anciennes
publications ne sont pas réémises en clair.

## Ré-enveloppe après un changement de téléphone (format sk1)

Une enveloppe sk1 est scellée pour la clé d'identité du destinataire au moment
de la publication. Un contact qui change de téléphone ou réinstalle Pokou a une
nouvelle identité : l'enveloppe est refusée (`StatusKeyBoxException`,
`envelopeRefused`). Comme pour les reçus de nouvel essai des messages :

1. Le destinataire demande une ré-enveloppe (`POST /api/v1/status/rewraps`,
   par lot, avec sa clé d'identité publique, qui doit être celle publiée). Une
   seule demande par statut et par identité d'appareil, un lot au plus toutes
   les 30 s (`StatusRewrapRequester`).
2. Le serveur enregistre la demande (`status_rewrap_requests`, migration
   `0059`) si le statut est vivant, au format sk1, et si le demandeur en a reçu
   une enveloppe et fait toujours partie de l'audience. Il prévient l'auteur par
   l'évènement `e2ee:retry_status`, ou par le push silencieux `e2ee_retry`
   (un réveil par minute au plus), et lui sert les demandes dans
   `GET /api/v1/e2ee/retries` (`status_rewraps`), avec sa propre enveloppe.
3. Le téléphone de l'auteur ouvre sa propre enveloppe, vérifie la clé sur le
   contenu, relit l'identité publiée du destinataire et n'enveloppe que pour
   elle, sauf si cette identité a changé sans que l'auteur l'ait acceptée
   (même règle que les photos d'une conversation) : la demande attend alors.
   Il dépose l'enveloppe (`POST /api/v1/status/rewraps/{id}/fulfill`). Sans la
   clé (l'auteur a lui-même changé de téléphone), la demande est close comme
   indisponible.
4. Le serveur n'accepte qu'une enveloppe sk1 de l'auteur, pour l'identité de la
   demande, et remplace l'ancienne dans `status_recipients`. Il ne voit que des
   clés publiques et des enveloppes scellées. Demandes et enveloppes
   disparaissent avec le statut.

La visionneuse dit « Ce statut a été publié avant ton changement de
téléphone… » tant que la demande attend, puis « Ce statut n'est plus disponible
sur ce téléphone. » si elle est close.
