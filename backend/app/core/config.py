from functools import lru_cache
from pydantic_settings import BaseSettings, SettingsConfigDict

# Known weak defaults — app/core/startup_checks.py's startup guard refuses to boot in
# production if either is still in effect (see ensure_no_weak_secrets).
WEAK_DEFAULT_SECRET_KEY = "your-super-secret-key-change-in-production"
WEAK_DEFAULT_WEBHOOK_HMAC_SECRET = "your-webhook-hmac-secret"


class Settings(BaseSettings):
    # Database
    database_url: str = "sqlite:///./pokou.db"

    # Redis
    redis_url: str = "redis://localhost:6379/0"  # Optional for development

    # ── Pool de connexions PostgreSQL ────────────────────────────────────
    # Explicites plutôt que laissés aux défauts de SQLAlchemy : le calcul
    # `instances × workers × (pool_size + max_overflow)` doit pouvoir se
    # faire sans lire le code de la bibliothèque. Voir app/database.py.
    db_pool_size: int = 10
    db_max_overflow: int = 10
    # Court et explicite : sans lui, une saturation se manifeste par un gel
    # plutôt que par une erreur, et un gel ne se diagnostique pas.
    db_pool_timeout: int = 10
    # Même raison pour l'OUVERTURE d'une connexion. Sans délai, un hôte qui ne
    # répond pas (pare-feu qui jette les paquets au lieu de refuser, adresse
    # morte) laisse la migration suspendue : ni erreur, ni traceback, ni
    # redémarrage — la panne la plus longue à diagnostiquer de toutes.
    db_connect_timeout: int = 10

    # Achat intégré iPhone (StoreKit 2) : l'identifiant de l'application et les
    # produits créés dans App Store Connect (voir services/certified/app_store.py).
    apple_bundle_id: str = "com.pokou.pokou"
    iap_product_certified_monthly: str = "com.pokou.certified.monthly"
    iap_product_certified_yearly: str = "com.pokou.certified.yearly"
    #: Badge Pokou certifié Voyageur (Tinda, IPH-4) : achat non renouvelable.
    iap_product_tinda_badge: str = "com.pokou.tinda.traveler_badge"

    # Security
    secret_key: str = WEAK_DEFAULT_SECRET_KEY
    algorithm: str = "HS256"
    access_token_expire_minutes: int = 30
    # ── La session ne périme plus d'elle-même ────────────────────────────
    #
    # Sept jours, c'est-à-dire : partir une semaine sans ouvrir Pokou, et
    # devoir refaire un SMS au retour. Un second téléphone, un voyage, une
    # hospitalisation suffisaient. Aucune messagerie ne demande ça.
    #
    # La rotation prolongeait bien l'échéance à chaque passage, mais elle ne
    # sert qu'à ceux qui ouvrent l'application. Ceux qui ne l'ouvrent pas
    # sont précisément ceux qu'on déconnectait.
    #
    # Dix ans revient à « jusqu'à révocation ». C'est le modèle des
    # messageries grand public, et il n'est acceptable QUE parce que la
    # révocation fonctionne vraiment :
    #
    # - chaque rafraîchissement échange le jeton et révoque l'ancien, donc
    #   un jeton volé cesse de servir dès que le vrai client se rafraîchit ;
    #   un rejeu hors fenêtre de grâce est refusé et journalisé ;
    # - « révoquer cet appareil » coupe la session (routes/devices.py), et
    #   depuis la rotation reporte `session_jti`, il coupe la BONNE ;
    # - la déconnexion révoque toutes les sessions du compte.
    #
    # Retirer l'une de ces trois garanties reviendrait à rendre cette durée
    # dangereuse. Elles se tiennent, et se lisent ensemble.
    refresh_token_expire_days: int = 3650

    # Webhook Security
    webhook_hmac_secret: str = WEAK_DEFAULT_WEBHOOK_HMAC_SECRET

    # WhatsApp gateway shared secret (see whatsapp/server.js — the gateway
    # rejects every request unless it carries this value in X-Gateway-Secret)
    whatsapp_gateway_secret: str = ""

    # Pokou — pièces jointes (notes vocales/documents/images/vidéos).
    # `media_storage_dir` reste le stockage de repli quand le stockage objet
    # n'est pas configuré (tests, poste de dev) et sert à relire les fichiers
    # déposés avant la bascule — voir media_assets.storage_backend.
    media_storage_dir: str = "./media_storage"
    media_max_size_mb: int = 25

    # Stockage objet S3-compatible (MinIO) pour ces pièces jointes. Activé
    # dès que endpoint + clés sont renseignés (voir object_storage.is_enabled)
    # — les valeurs vivent dans .env, jamais dans le code.
    s3_endpoint_url: str = ""
    s3_access_key: str = ""
    s3_secret_key: str = ""
    s3_bucket: str = "pokou-media"
    # MinIO ignore la région mais la signature v4 en exige une.
    s3_region: str = "us-east-1"

    # Pokou — appels audio/vidéo/de groupe via LiveKit Cloud (managé, rien à
    # héberger). Désactivé par défaut : nécessite un compte LiveKit Cloud et
    # ses clés, provisionnés par l'utilisateur (voir /calls/token).
    livekit_enabled: bool = False
    livekit_api_key: str = ""
    livekit_api_secret: str = ""
    livekit_url: str = ""  # ex. wss://<projet>.livekit.cloud — utilisé par le client mobile
    # Durée d'un jeton d'accès LiveKit. Il ne sert qu'à ENTRER dans la salle :
    # une fois connecté, le serveur LiveKit pousse lui-même des jetons
    # renouvelés au client (livekit_client les reprend pour se reconnecter),
    # donc une durée courte ne coupe pas un appel long. La bibliothèque met
    # six heures par défaut : de quoi rejoindre une salle bien après l'appel.
    livekit_token_ttl_minutes: int = 15
    # Au-delà, un groupe ne peut pas lancer d'appel qui fait sonner tout le
    # monde : chaque sonnerie coûte des écritures et un push dans la requête
    # même, et un très gros groupe faisait expirer l'appel côté client (20 s).
    # Limite PRUDENTE, à relever une fois la charge mesurée.
    call_max_group_ring: int = 32

    # Pokou — notifications push (Firebase Cloud Messaging), pour les
    # messages/appels reçus pendant que l'app est fermée/en arrière-plan (le
    # WebSocket ne fonctionne que tant qu'elle est ouverte). Désactivé par
    # défaut : nécessite un projet Firebase et sa clé de compte de service
    # (Project Settings → Service Accounts → Generate new private key).
    fcm_enabled: bool = False
    firebase_credentials_path: str = ""
    firebase_credentials_json: str = ""

    # ── Comptes de démonstration pour la revue des stores ────────────────────
    # Google Play (et l'App Store) exigent des identifiants de test quand
    # l'application est derrière une connexion. Pokou n'a pas de mot de passe :
    # on n'entre qu'avec un code SMS — et un relecteur à Mountain View ne peut
    # pas recevoir le SMS d'un numéro togolais. Ces deux réglages permettent
    # de désigner un numéro dont le code est FIXE et n'est pas envoyé par SMS.
    #
    # C'est une porte dérobée dans l'authentification, assumée comme telle et
    # tenue aussi étroite que possible :
    # - VIDE PAR DÉFAUT : sans configuration explicite, le flux normal
    #   s'applique à tout le monde, sans exception ;
    # - correspondance EXACTE sur des numéros listés un par un, jamais un
    #   motif ni un préfixe ;
    # - tout le reste du flux est inchangé (expiration 5 min, 5 essais max,
    #   3 demandes par 15 min, code à usage unique) : la seule différence est
    #   que le code est connu d'avance et qu'aucun SMS ne part ;
    # - chaque usage est journalisé en WARNING, pour que ça se voie ;
    # - la portée du risque est UN compte vide : connaître ce code ne donne
    #   accès à aucune donnée d'un autre utilisateur.
    #
    # À retirer de l'environnement dès la revue passée, ou à faire tourner.
    review_phone_numbers: str = ""
    review_otp_code: str = ""
    # L'activation en production exige un opt-in séparé et explicite.
    review_otp_production_enabled: bool = False

    # Clé Fernet qui chiffre au repos les messages joints à un signalement
    # (voir app/core/report_crypto.py). Vide : ces messages ne sont pas
    # stockés du tout — jamais en clair.
    reports_encryption_key: str = ""

    # CORS
    allowed_origins: list[str] = ["http://localhost:3000", "http://localhost:3001", "http://localhost:8000"]

    # TrustedHostMiddleware — "*" (no-op) by default for local dev;
    # override in production via ALLOWED_HOSTS (comma/JSON list env var).
    allowed_hosts: list[str] = ["*"]

    # Adresse publique de cette API, telle que la joignent les tiers : sert à
    # construire les URL de rappel PayDunya et PayGate (voir *_settings.ipn_url).
    public_api_url: str = "https://api.pokou.app"

    # ── Paiements (voir docs/paiements.md) ───────────────────────────────
    # « web » : l'appli reçoit l'adresse de la page de paiement du site
    # (pokou.app/paiement/{jeton}), où l'on choisit mobile money ou carte —
    # les achats numériques se règlent sur le site, pas dans l'appli.
    # « direct » : l'ancien parcours, une commande mobile money ouverte tout
    # de suite chez PayDunya.
    payment_checkout_mode: str = "web"
    # Stripe (carte bancaire). Vide : la carte n'est pas proposée.
    stripe_secret_key: str = ""
    #: Autorise des clés Stripe de TEST en production (déconseillé : la carte
    #: de test publique donnerait les badges sans débit). Faux par défaut.
    stripe_allow_test_keys: bool = False
    stripe_publishable_key: str = ""
    stripe_webhook_secret: str = ""
    # Stripe Connect — préparé, FERMÉ : l'ouvrir est une décision de la
    # cliente (engagement « Pokou ne conserve aucun fonds »).
    stripe_connect_enabled: bool = False
    stripe_connect_webhook_secret: str = ""
    # Frais prélevés par Pokou sur une commande payée par Connect, en
    # pourcentage du montant (0 : aucun).
    stripe_connect_fee_percent: float = 0.0
    # PayDunya (mobile money), seul fournisseur mobile money. Ces variables
    # sont le REPLI des réglages de la console (page « Paiements ») : une
    # valeur saisie dans la console passe avant. Sans clés nulle part, le
    # mobile money est indisponible (erreur claire, journalisée).
    paydunya_master_key: str = ""
    paydunya_private_key: str = ""
    paydunya_token: str = ""
    paydunya_mode: str = "test"
    # Nom affiché sur la page de paiement PayDunya (défaut : « Pokou »).
    paydunya_store_name: str = ""
    # PayGate Global (Togo : Flooz et T-Money). Mêmes règles : REPLI des
    # réglages de la console (page « Paiements »). Clé API secrète, jamais
    # dans une URL ; identifiant de lien de paiement public (redirection).
    paygate_auth_token: str = ""
    paygate_payment_link_id: str = ""
    # « direct » (demande de validation sur le téléphone) ou « redirect »
    # (page PayGate, avec l'identifiant de lien).
    paygate_method: str = "direct"
    # Fournisseur mobile money : « auto » (Togo → PayGate s'il est configuré,
    # sinon PayDunya ; autres pays → PayDunya), « paydunya » ou « paygate ».
    mobile_money_provider: str = "auto"
    # L'adresse IP sortante du serveur, à inscrire dans la liste blanche du
    # profil PayGate (obligatoire pour la consultation du solde).
    paygate_whitelist_ip: str = "169.58.195.18"

    # ── Mahizu, plateforme de pilotage et d'alertes (compte « Pokou
    # Messenger ») : voir services/mahizu_pilotage et docs/mahizu-pilotage.md.
    # Sans rapport avec l'intégration Mahizu de l'appli mobile
    # (MAHIZU_API_BASE_URL côté Flutter). Ces variables sont le REPLI des
    # réglages de la console (page « Pilotage Mahizu ») ; sans clé nulle
    # part, l'envoi des indicateurs est désactivé.
    mahizu_pilotage_api_key: str = ""
    mahizu_pilotage_webhook_secret: str = ""
    mahizu_pilotage_base_url: str = "https://mahizu.com/api/v1"

    # ── Google Maps (cartes, itinéraires et lieux des courses) : REPLI des
    # réglages de la console (page « Google Maps »), voir services/maps.
    # La clé serveur (Routes, Places, Géocodage, création des sessions de
    # tuiles) ne quitte jamais le serveur ; la clé des tuiles, facultative,
    # est donnée aux applis et doit être restreinte à la Map Tiles API.
    # Sans clé : les cartes actuelles (OpenStreetMap, ligne droite).
    google_maps_api_key: str = ""
    google_maps_tiles_key: str = ""

    # Domaine public des invitations et liens profonds, servi par l'API.
    public_link_base_url: str = "https://deep.pokou.app"

    # Le site officiel et l'extranet (officine, console) : voir api/public/site.py.
    site_host: str = "pokou.app"
    extranet_host: str = "extranet.pokou.app"

    # API Configuration
    debug: bool = True
    log_level: str = "INFO"
    environment: str = "development"
    
    # ── Modèles de langage du Mode Bouclier ─────────────────────────────
    # Essayés dans cet ordre, le premier qui répond l'emporte (voir
    # services/privacy/shield_service.py). Ollama est local ; les autres sont
    # des secours cloud, inactifs tant qu'aucune clé n'est fournie.
    ollama_enabled: bool = True
    ollama_base_url: str = "http://localhost:11434"
    ollama_model: str = "gemma2"
    ollama_timeout_seconds: float = 180.0
    ollama_temperature: float = 0.1

    # Gemini API (fallback cloud si Ollama indisponible)
    gemini_enabled: bool = False
    gemini_api_key: str = ""
    # gemini-2.0-flash a été retiré par Google : chaque appel répondait 404
    # « no longer available », et Gemini était donc mort en production sans
    # que rien d'autre qu'un WARNING ne le signale.
    gemini_model: str = "gemini-3.6-flash"
    gemini_timeout_seconds: float = 60.0
    gemini_temperature: float = 0.1

    # DeepSeek API (fallback cloud supplémentaire)
    deepseek_enabled: bool = False
    deepseek_api_key: str = ""
    deepseek_model: str = "deepseek-chat"
    deepseek_timeout_seconds: float = 60.0
    deepseek_temperature: float = 0.1

    # Grok / xAI API (fallback cloud supplémentaire)
    grok_enabled: bool = False
    grok_api_key: str = ""
    grok_model: str = "grok-3-mini-fast"
    grok_timeout_seconds: float = 60.0
    grok_temperature: float = 0.1

    # Groq API (fallback cloud supplémentaire)
    groq_enabled: bool = False
    groq_api_key: str = ""
    # llama-3.3-70b-versatile n'existe plus côté Groq : chaque appel partait
    # en 404 puis retombait sur openai/gpt-oss-120b, qui répond. Autant
    # demander directement celui qui marche — le 404 systématique ajoutait un
    # aller-retour à CHAQUE évaluation du Mode Bouclier.
    groq_model: str = "openai/gpt-oss-120b"
    groq_timeout_seconds: float = 60.0
    groq_temperature: float = 0.1

    # Passerelle WhatsApp (second canal des codes de connexion)
    # Passerelle WhatsApp auto-hébergée : vide par défaut. Une adresse par
    # défaut (localhost:4000, inexistante) faisait croire à une voie WhatsApp :
    # le code « par WhatsApp » partait dans le vide, sans repli SMS (2 janv. 2027).
    whatsapp_service_url: str = ""
    whatsapp_service_timeout_seconds: float = 30.0

    # Twilio : canal principal des SMS de code (voir sms_service), et
    # WhatsApp en option. Identifiants dans le .env, jamais dans le code.
    twilio_account_sid: str = ""
    twilio_auth_token: str = ""
    #: Expéditeur des SMS : un numéro Twilio (« +1415… ») ou un identifiant
    #: alphanumérique (« POKOU ») là où le pays l'accepte.
    twilio_sms_from: str = ""
    #: Ou un service de messagerie Twilio, qui choisit l'expéditeur par pays.
    twilio_messaging_service_sid: str = ""
    twilio_whatsapp_from: str = ""  # E.g. "whatsapp:+1415..."
    #: Twilio Verify pour les codes de connexion (services/auth/twilio_verify).
    #: Actif dès que le compte Twilio est configuré ; le service est retrouvé
    #: ou créé automatiquement si son SID n'est pas donné.
    twilio_verify_enabled: bool = True
    twilio_verify_service_sid: str = ""

    # Identifiant d'expéditeur affiché sur les SMS. Il doit être DÉCLARÉ chez
    # l'opérateur avant usage : un identifiant inconnu fait refuser l'envoi.
    sms_sender_id: str = "POKOU"

    # ── Kafka : le journal des évènements métier ─────────────────────────
    # Vide par défaut : sans Kafka, les évènements s'écrivent quand même
    # dans la table `outbox_events` (même transaction que la donnée), et le
    # relais (`python -m app.workers.outbox_relay`) ne démarre pas. Brancher
    # Kafka plus tard ne perd donc rien de ce qui s'est passé avant.
    kafka_bootstrap_servers: str = ""
    kafka_security_protocol: str = "PLAINTEXT"  # PLAINTEXT|SSL|SASL_SSL
    kafka_sasl_mechanism: str = ""  # SCRAM-SHA-512 avec Strimzi
    kafka_sasl_username: str = ""
    kafka_sasl_password: str = ""
    kafka_ssl_cafile: str = ""
    #: Le certificat de l'autorité Kafka EN CLAIR (PEM), pour les
    #: plateformes qui ne montent pas de fichier depuis un Secret (Kubero).
    #: Prioritaire sur `kafka_ssl_cafile`.
    kafka_ssl_ca_pem: str = ""
    kafka_topic_prefix: str = "pokou"
    #: Durée de conservation des lignes déjà publiées, en jours.
    outbox_retention_days: int = 7
    #: Groupe de consommateurs du fan-out de la messagerie (sujet
    #: `{prefix}.messaging.fanout`). Un nom stable : c'est lui qui retient
    #: les offsets déjà traités entre deux redémarrages du worker.
    kafka_fanout_group: str = "pokou-messaging-fanout"

    model_config = SettingsConfigDict(
        env_file=".env",
        case_sensitive=False,
        extra="allow",
    )


@lru_cache()
def get_settings() -> Settings:
    return Settings()
