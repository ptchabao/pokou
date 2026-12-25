import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/pokou_context_menu.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../auth/presentation/phone_country.dart';
import '../data/contact_model.dart';
import '../data/device_contacts_service.dart';
import 'contacts_controller.dart';
import 'discussions_controller.dart';

/// Ouvre la page « Ajouter un contact » — le SEUL chemin pour enregistrer
/// quelqu'un : encadré « pas dans tes contacts » d'une discussion, menu d'une
/// discussion inconnue, fiche contact.
///
/// Renvoie le contact enregistré côté Pokou, ou `null` si on est revenu sans
/// enregistrer.
Future<PokouContact?> openAddContact(
  BuildContext context, {
  String? suggestedName,
  String? phone,
  int? userId,
}) {
  return Navigator.of(context).push<PokouContact>(
    MaterialPageRoute(
      builder: (_) => AddContactScreen(
        suggestedName: suggestedName,
        phone: phone,
        userId: userId,
      ),
    ),
  );
}

/// Ajouter quelqu'un dont on ne connaît que l'identifiant Pokou — une
/// discussion ouverte depuis la liste ne transporte pas le numéro.
///
/// Le numéro est demandé au serveur ([peerPhoneProvider]). Masqué par la
/// personne : on ne peut ni l'écrire dans le répertoire du téléphone, ni
/// l'ajouter côté Pokou sans lui ouvrir l'accès au numéro ; on le dit, au
/// lieu d'ouvrir une page qui ne pourrait rien enregistrer.
Future<PokouContact?> openAddContactForUser(
  BuildContext context,
  WidgetRef ref, {
  required int userId,
  required String name,
  String? knownPhone,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final hiddenText = L.of(context).addContactPhoneHidden;
  final phone = knownPhone ?? await ref.read(peerPhoneProvider(userId).future);
  if (!context.mounted) return null;
  if (phone == null) {
    messenger.showSnackBar(SnackBar(content: Text(hiddenText)));
    return null;
  }
  return openAddContact(
    context,
    suggestedName: name,
    phone: phone,
    userId: userId,
  );
}

/// Le nom proposé, coupé en prénom + nom pour la fiche du téléphone.
///
/// Un « nom » qui n'est qu'un numéro (repli quand la personne n'a pas de nom
/// visible) ne pré-remplit rien : l'enregistrer tel quel donnerait une fiche
/// nommée « +228 90… » dans le répertoire.
@visibleForTesting
({String first, String last}) splitSuggestedName(String? name) {
  final trimmed = name?.trim() ?? '';
  if (trimmed.isEmpty || RegExp(r'^[+\d\s().•·-]+$').hasMatch(trimmed)) {
    return (first: '', last: '');
  }
  final parts = trimmed.split(RegExp(r'\s+'));
  return (first: parts.first, last: parts.skip(1).join(' '));
}

/// Contacts · Ajouter — une vraie page, plein écran.
///
/// Elle enregistre au DEUX endroits qui comptent :
///
/// - **le répertoire du téléphone** (case cochée par défaut). C'est la
///   source de la synchronisation : le serveur ne garde aucun numéro non
///   inscrit, et c'est en relisant le répertoire que Pokou retrouve les
///   gens (voir ContactSyncTriggers). Un contact absent du répertoire
///   n'apparaît pas non plus dans l'application Contacts du téléphone.
/// - **le carnet Pokou** (POST /contacts), pour que la discussion prenne le
///   nom choisi et que l'encadré « pas dans tes contacts » disparaisse tout
///   de suite, sans attendre la synchronisation.
///
/// Venue d'une discussion, la page reçoit le numéro et le garde en lecture
/// seule : on enregistre CETTE personne, pas un numéro retapé.
class AddContactScreen extends ConsumerStatefulWidget {
  const AddContactScreen({
    super.key,
    this.suggestedName,
    this.phone,
    this.userId,
  });

  /// Nom proposé — celui que la personne s'est choisi, modifiable.
  final String? suggestedName;

  /// Numéro connu : pré-rempli et non modifiable.
  final String? phone;

  /// Identifiant Pokou de la personne, quand on vient d'une discussion.
  final int? userId;

  @override
  ConsumerState<AddContactScreen> createState() => _AddContactScreenState();
}

enum _PhoneBookOutcome { saved, denied, failed, skipped }

class _AddContactScreenState extends ConsumerState<AddContactScreen> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  bool _saveToPhone = true;
  bool _loading = false;
  String? _error;

  bool get _phoneLocked => (widget.phone ?? '').trim().isNotEmpty;

  IsoCode? get _myIsoCode {
    final myPhone = ref.read(authControllerProvider).user?.phone;
    if (myPhone == null) return null;
    try {
      return PhoneNumber.parse(myPhone).isoCode;
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    final name = splitSuggestedName(widget.suggestedName);
    _firstNameController = TextEditingController(text: name.first);
    _lastNameController = TextEditingController(text: name.last);
    _phoneController = TextEditingController(
      text: _phoneLocked ? widget.phone!.trim() : _dialPrefix(),
    );
  }

  /// L'indicatif du pays de l'utilisateur, pour une page vide : on
  /// enregistre surtout des numéros de son pays.
  String _dialPrefix() {
    final iso = _myIsoCode;
    if (iso == null) return '+';
    final country = phoneCountryFor(iso);
    return country == null ? '+' : '+${country.dialCode} ';
  }

  String _phoneHint() {
    final iso = _myIsoCode;
    final country = iso == null ? null : phoneCountryFor(iso);
    if (country == null || country.exampleNsn.isEmpty) return '+';
    return '+${country.dialCode} ${country.exampleNsn}';
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l = L.of(context);
    final first = _firstNameController.text.trim();
    final last = _lastNameController.text.trim();
    final displayName = [first, last].where((s) => s.isNotEmpty).join(' ');
    if (displayName.isEmpty) {
      setState(() => _error = l.addContactNameRequired);
      return;
    }
    final raw = _phoneController.text.trim();
    final phone = _phoneLocked ? raw : normalizeDevicePhone(raw, _myIsoCode);
    if (phone == null || phone.replaceAll(RegExp(r'[^0-9]'), '').length < 6) {
      setState(() => _error = l.addContactInvalidPhone);
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    // Tout ce qui sert APRÈS la fermeture de la page est capturé avant : le
    // `ref` de l'écran ne survit pas à son démontage.
    final container = ProviderScope.containerOf(context, listen: false);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    // Pokou d'abord : un échec réseau laisse le répertoire intact, et on
    // peut réessayer sans créer de doublon dans le téléphone.
    final PokouContact saved;
    try {
      saved = await ref
          .read(contactsRepositoryProvider)
          .add(phone: phone, displayName: displayName);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _loading = false;
        });
      }
      return;
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = l.contactConnectFailed;
          _loading = false;
        });
      }
      return;
    }

    var outcome = _PhoneBookOutcome.skipped;
    if (_saveToPhone) {
      final service = container.read(deviceContactsServiceProvider);
      try {
        if (await service.requestWritePermission()) {
          await service.saveToDevice(
            firstName: first,
            lastName: last,
            phone: phone,
          );
          outcome = _PhoneBookOutcome.saved;
        } else {
          outcome = _PhoneBookOutcome.denied;
        }
      } catch (_) {
        outcome = _PhoneBookOutcome.failed;
      }
    }

    // Relire le répertoire tout de suite, sans attendre le prochain retour
    // au premier plan : c'est le même chemin que ContactSyncTriggers.
    unawaited(forceContactSyncIn(container));
    // Et sans attendre la synchronisation : le contact Pokou existe déjà,
    // la discussion doit prendre son nom et perdre l'encadré maintenant.
    container.invalidate(contactsProvider);
    container.invalidate(discussionsProvider);
    container.invalidate(archivedDiscussionsProvider);

    messenger.showSnackBar(switch (outcome) {
      _PhoneBookOutcome.denied => SnackBar(
        duration: const Duration(seconds: 6),
        content: Text(l.addContactPhoneDenied),
        action: SnackBarAction(
          label: l.addContactOpenSettings,
          onPressed: () => unawaited(openAppSettings()),
        ),
      ),
      _PhoneBookOutcome.failed => SnackBar(
        content: Text(l.addContactPhoneFailed),
      ),
      _ => SnackBar(content: Text(l.contactSavedToast)),
    });
    if (mounted) navigator.pop(saved);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Text(
          l.addContactTitle,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          children: [
            TextField(
              key: const Key('add-contact-first-name'),
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _firstNameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofocus: _firstNameController.text.isEmpty,
              decoration: InputDecoration(labelText: l.addContactFirstName),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('add-contact-last-name'),
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _lastNameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: _phoneLocked
                  ? TextInputAction.done
                  : TextInputAction.next,
              decoration: InputDecoration(labelText: l.addContactLastName),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('add-contact-phone'),
              contextMenuBuilder: pokouContextMenuBuilder,
              controller: _phoneController,
              readOnly: _phoneLocked,
              keyboardType: TextInputType.phone,
              style: _phoneLocked
                  ? TextStyle(color: AppColors.textSecondary)
                  : null,
              decoration: InputDecoration(
                labelText: l.addContactPhone,
                hintText: _phoneLocked ? null : _phoneHint(),
                helperText: _phoneLocked ? l.addContactPhoneLocked : null,
                suffixIcon: _phoneLocked
                    ? Icon(Icons.lock_outline, color: AppColors.textSecondary)
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            CheckboxListTile(
              key: const Key('add-contact-save-to-phone'),
              value: _saveToPhone,
              onChanged: _loading
                  ? null
                  : (value) => setState(() => _saveToPhone = value ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.accentPrimaryDark,
              title: Text(
                l.addContactSaveToPhone,
                style: TextStyle(fontSize: 15, color: AppColors.textPrimary),
              ),
              subtitle: Text(
                l.addContactSaveToPhoneHint,
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: AppColors.securityCritical),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: ElevatedButton(
            key: const Key('add-contact-save'),
            onPressed: _loading ? null : _submit,
            child: _loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(l.actionSave),
          ),
        ),
      ),
    );
  }
}
