"""Modèles SQLAlchemy de Pokou, découpés par domaine.

Tout est réexporté ici : `from app.models import User, Group` suffit, et
l'import de ce package enregistre toutes les tables sur `Base.metadata`.
"""
from app.models.user import (  # noqa: F401
    UserRole,
    PrivacyAudience,
    User,
    PhoneVisibilityException,
)
from app.models.auth import (  # noqa: F401
    Token,
    WSTicket,
    ActionToken,
    PhoneOTP,
    OtpRequestLog,
    DeviceToken,
    DeviceKeyBundle,
    OneTimePrekey,
)
from app.models.settings import (  # noqa: F401
    SystemSetting,
)
from app.models.admin_roles import (  # noqa: F401
    AdminRole,
)
from app.models.audit import (  # noqa: F401
    AuditLog,
)
from app.models.contacts import (  # noqa: F401
    Contact,
)
from app.models.media import (  # noqa: F401
    MediaAsset,
)
from app.models.messaging import (  # noqa: F401
    MessageType,
    MessageStatus,
    DirectMessage,
    MessageReaction,
    BroadcastList,
    BroadcastListMember,
    BroadcastMessage,
    DirectProofMode,
    DirectMessagePin,
    DirectConversationClear,
    EventRsvp,
)
from app.models.groups import (  # noqa: F401
    Group,
    GroupInvitationStatus,
    GroupInvitation,
    GroupJoinRequest,
    GroupMember,
    Poll,
    PollOption,
    PollVote,
    GroupMessageReaction,
    GroupMessageMention,
    GroupMessage,
    GroupPollVote,
    GroupSenderKeyDistribution,
    GroupMessagePin,
    GroupMessageView,
    PollVoteWindow,
)
from app.models.group_receipts import GroupReceiptState  # noqa: F401
from app.models.communities import (  # noqa: F401
    Community,
    CommunityMember,
    CommunityJoinRequest,
    CommunityGroupProposal,
    Channel,
    ChannelMember,
    ChannelPost,
    ChannelPostReaction,
    ChannelPostView,
    ChannelCertificationApplication,
    ChannelUnfollow,
    ChannelAdminInvitation,
    ChannelPostTranslation,
)
from app.models.status import (  # noqa: F401
    StatusContentType,
    Status,
    StatusPrivacy,
    StatusPrivacyEntry,
    StatusView,
    StatusRecipient,
    StatusRewrapRequest,
)
from app.models.calls import (  # noqa: F401
    CallLog,
    CallParticipant,
)
from app.models.stickers import (  # noqa: F401
    StickerPack,
    Sticker,
    UserStickerPack,
    StickerFavorite,
    StickerRecent,
)
from app.models.marketplace import (  # noqa: F401
    MarketplaceProduct,
    MarketplaceProductImage,
    SellerReview,
    MarketplacePayment,
    MarketplaceBoost,
    MarketplaceAd,
    SellerVerificationApplication,
    MarketplaceFavorite,
    MarketplaceAlert,
    MarketplaceReport,
    MarketplaceHidden,
    MarketplaceHandover,
    AssimeThread,
    AssimeMessage,
)
from app.models.modules import (  # noqa: F401
    AppModule,
    UserModuleActivation,
    HeartLeagueProfile,
    HeartLeaguePass,
    ConversationStreak,
    TruthQuestion,
    CeremonyFund,
    CeremonyContribution,
    VipRoom,
    VipSubscription,
    VipPost,
    HypeTrain,
    HypeContribution,
)
from app.models.spark import (  # noqa: F401
    SparkProfile,
    SparkPhoto,
    SparkIntent,
    SparkLike,
    SparkPass,
    SparkMatch,
    SparkRoomMessage,
    SparkWingmanVote,
    SparkDatePack,
    SparkDate,
    SparkSafetyContact,
    SparkSafetyAlert,
    SparkCheckin,
)
from app.models.business import (  # noqa: F401
    BusinessOrganization,
    BusinessMember,
    Bot,
    BotApiKey,
    BusinessTestNumber,
    LedgerEntry,
    BotUsage,
    Invoice,
    WebhookDelivery,
)
from app.models.sync import (  # noqa: F401
    SyncEvent,
)
from app.models.kory import (  # noqa: F401
    KoryPot,
    KoryMember,
    KoryEntry,
    KoryRound,
    KoryInvite,
    KoryArchive,
    KoryReceiveMethod,
    KoryReceptionAccount,
)
from app.models.events import (  # noqa: F401
    OutboxEvent,
    ProcessedEvent,
)
from app.models.certified import (  # noqa: F401
    CertifiedSubscription,
    CertifiedProApplication,
    CertifiedIdentity,
)
from app.models.honam import (  # noqa: F401
    Pharmacy,
    PharmacyStaff,
    PharmacyApplication,
    HonamOrder,
    HonamOrderEvent,
    HonamOrderMessage,
    CourierProfile,
    CourierLedgerEntry,
    PharmacyCourier,
    HonamWaitlistEntry,
    CourierDefault,
    CourierWalletCheck,
    CourierOfferDismissal,
    HonamDossierItem,
)
from app.models.livraison import (  # noqa: F401
    LivraisonShipment,
    LivraisonEvent,
    LivraisonPayout,
    LivraisonIncident,
    LivraisonCourierPrefs,
    LivraisonProductOption,
)
from app.models.baba import (  # noqa: F401
    BabaMessage,
)
from app.models.e2ee_retry import (  # noqa: F401
    E2EERetry,
)
from app.models.service_notifications import (  # noqa: F401
    ServiceNotification,
)
from app.models.backups import (  # noqa: F401
    UserBackup,
)
from app.models.moderation import (  # noqa: F401
    AbuseReport,
)
from app.models.banners import (  # noqa: F401
    HomeBanner,
)
from app.models.support import (  # noqa: F401
    SupportTicket,
)
from app.models.mahizu_pilotage import (  # noqa: F401
    MahizuPilotageRow,
    MahizuSignal,
)
from app.models.payments import (  # noqa: F401,E402
    PaymentCheckoutToken,
    PaymentSubscription,
    PaymentWebhookEvent,
    StripeConnectAccount,
)
from app.models.accounting import (  # noqa: F401
    AccAccount, AccFiscalYear, AccPeriod, AccJournal, AccSequence, AccCurrency, AccRate,
    AccSetting, AccVatRate, AccTier, AccCostCenter, AccEntry, AccEntryLine, AccRecurring,
    AccInvoice, AccInvoiceLine, AccTreasuryAccount, AccPayment, AccAsset, AccDepreciation,
    AccBankStatement, AccBankLine, AccAttachment,
)
from app.models.projects import (  # noqa: F401,E402
    Project,
    ProjectWbs,
    ProjectDependency,
    ProjectMilestone,
    ProjectResource,
    ProjectAssignment,
    ProjectBudgetLine,
    ProjectStakeholder,
    ProjectMember,
    ProjectComment,
    ProjectPurchase,
    ProjectDocument,
    ProjectMeeting,
    ProjectMeetingItem,
    ProjectRisk,
    ProjectIndicator,
    ProjectMeasurement,
    ProjectQuality,
    ProjectChange,
    ProjectDeliverable,
    ProjectEvaluation,
    ProjectClosure,
)
from app.models.griot import GriotSeries, GriotEpisode, GriotProgress, GriotListItem  # noqa: F401,E402
from app.models.parental import (  # noqa: F401,E402
    ParentalLink,
    ParentalApprovedContact,
    ParentalRequest,
    ParentalAlert,
)
from app.models.site_inscription import SiteInscription  # noqa: F401,E402
from app.models.medecin import (  # noqa: F401,E402
    MedecinAppointment,
    MedecinBlock,
    MedecinConsent,
    MedecinDoctor,
    MedecinDoctorPiece,
)
from app.models.tinda import (  # noqa: F401,E402
    TindaAlert,
    TindaBooking,
    TindaBookingEvent,
    TindaCarrier,
    TindaIncident,
    TindaOffer,
    TindaPayout,
    TindaTravelerBadge,
    TindaTravelerRecord,
)
# Lot 3 (chantier 28E) : Djembé et Grocery.
from app.models.djembe import (  # noqa: F401,E402
    DjembeOrganizer,
    DjembeShow,
    DjembeTicketCategory,
    DjembeOrder,
    DjembeTicket,
    DjembeEntry,
    DjembePayout,
    DjembeCharge,
)
from app.models.grocery import (  # noqa: F401,E402
    GroceryStore,
    GroceryOrder,
    GroceryStorePayout,
)
# Google Maps : compteurs du jour (migration 0070).
from app.models.maps import MapsUsage  # noqa: F401,E402
