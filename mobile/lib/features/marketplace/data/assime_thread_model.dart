import '../../../core/time/server_time.dart';
import 'product_model.dart';

/// Un fil « Mes discussions Assimé » : UNE annonce, son vendeur et UN
/// acheteur. Séparé des discussions Pokou, comme le fil d'une commande
/// Honam — et, comme lui, non chiffré de bout en bout : le serveur y pose
/// les étapes de la vente (code de remise, vente clôturée). Aucun numéro de
/// téléphone n'y circule : seulement le nom de l'autre partie.
class AssimeThread {
  const AssimeThread({
    required this.id,
    required this.isSeller,
    required this.product,
    required this.productAvailable,
    required this.otherId,
    required this.otherName,
    required this.sellerId,
    required this.buyerId,
    required this.unread,
    required this.lastMessageAt,
    required this.sale,
    this.lastMessage,
  });

  final int id;

  /// Je suis le vendeur de l'annonce (sinon l'acheteur).
  final bool isSeller;
  final MarketplaceProduct product;

  /// Encore en vente : ni retirée, ni supprimée, ni vendue.
  final bool productAvailable;
  final int otherId;
  final String otherName;
  final int sellerId;
  final int buyerId;
  final int unread;
  final DateTime lastMessageAt;
  final AssimeSaleState sale;
  final AssimeThreadPreview? lastMessage;

  factory AssimeThread.fromJson(Map<String, dynamic> json) {
    final last = json['last_message'];
    return AssimeThread(
      id: json['id'] as int,
      isSeller: json['role'] == 'seller',
      product: MarketplaceProduct.fromJson(
        json['product'] as Map<String, dynamic>,
      ),
      productAvailable: json['product_available'] as bool? ?? true,
      otherId: json['other_id'] as int,
      otherName: json['other_name'] as String? ?? '',
      sellerId: json['seller_id'] as int,
      buyerId: json['buyer_id'] as int,
      unread: json['unread'] as int? ?? 0,
      lastMessageAt:
          tryParseServerTime(json['last_message_at']) ?? DateTime.now(),
      sale: AssimeSaleState.fromJson(
        json['sale'] as Map<String, dynamic>? ?? const {},
      ),
      lastMessage: last is Map<String, dynamic>
          ? AssimeThreadPreview.fromJson(last)
          : null,
    );
  }
}

/// Où en est la vente dans CE fil : `open`, `pending` (le vendeur attend
/// le code de cet acheteur) ou `sold`.
class AssimeSaleState {
  const AssimeSaleState({
    required this.state,
    this.toThisBuyer = false,
    this.finalPrice,
    this.attemptsLeft,
  });

  final String state;
  final bool toThisBuyer;
  final int? finalPrice;
  final int? attemptsLeft;

  bool get isOpen => state == 'open';
  bool get isPending => state == 'pending';
  bool get isSold => state == 'sold';

  factory AssimeSaleState.fromJson(Map<String, dynamic> json) =>
      AssimeSaleState(
        state: json['state'] as String? ?? 'open',
        toThisBuyer: json['to_this_buyer'] as bool? ?? false,
        finalPrice: json['final_price'] as int?,
        attemptsLeft: json['attempts_left'] as int?,
      );
}

class AssimeThreadPreview {
  const AssimeThreadPreview({
    required this.kind,
    required this.body,
    required this.mine,
    required this.createdAt,
  });

  final String kind;
  final String body;
  final bool mine;
  final DateTime createdAt;

  factory AssimeThreadPreview.fromJson(Map<String, dynamic> json) =>
      AssimeThreadPreview(
        kind: json['kind'] as String? ?? 'text',
        body: json['body'] as String? ?? '',
        mine: json['mine'] as bool? ?? false,
        createdAt: tryParseServerTime(json['created_at']) ?? DateTime.now(),
      );
}

/// Un message du fil : `text`, ou une étape de la vente — `handover`
/// (« Commande validée et livrée » ; l'acheteur seul reçoit le [code]) et
/// `sold` (vente clôturée ; l'acheteur est invité à noter).
class AssimeThreadMessage {
  const AssimeThreadMessage({
    required this.id,
    required this.kind,
    required this.body,
    required this.mine,
    required this.createdAt,
    this.readAt,
    this.handoverStatus,
    this.code,
    this.expiresAt,
    this.finalPrice,
    this.reviewed,
    this.agreedPrice,
    this.shipmentId,
  });

  final int id;
  final String kind;
  final String body;
  final bool mine;
  final DateTime createdAt;
  final DateTime? readAt;
  final String? handoverStatus;

  /// Le code de remise, pour l'acheteur seul et tant qu'il sert.
  final String? code;
  final DateTime? expiresAt;
  final int? finalPrice;

  /// Pour l'acheteur, sur l'étape `sold` : a-t-il déjà noté le vendeur ?
  final bool? reviewed;

  /// Honam Livraison (lot 2) : `agreed` (prix convenu) et `livraison`
  /// (livraison payée). Absents tant que le service est fermé.
  final int? agreedPrice;
  final int? shipmentId;

  factory AssimeThreadMessage.fromJson(Map<String, dynamic> json) =>
      AssimeThreadMessage(
        id: json['id'] as int,
        kind: json['kind'] as String? ?? 'text',
        body: json['body'] as String? ?? '',
        mine: json['mine'] as bool? ?? false,
        createdAt: tryParseServerTime(json['created_at']) ?? DateTime.now(),
        readAt: tryParseServerTime(json['read_at']),
        handoverStatus: json['handover_status'] as String?,
        code: json['code'] as String?,
        expiresAt: tryParseServerTime(json['expires_at']),
        finalPrice: json['final_price'] as int?,
        reviewed: json['reviewed'] as bool?,
        agreedPrice: json['agreed_price'] as int?,
        shipmentId: json['shipment_id'] as int?,
      );
}

class AssimeThreadPage {
  const AssimeThreadPage({required this.thread, required this.messages});

  final AssimeThread thread;
  final List<AssimeThreadMessage> messages;
}
