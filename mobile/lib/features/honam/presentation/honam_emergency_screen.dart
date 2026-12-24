import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/widgets/pokou_sheet.dart';
import '../../../l10n/app_localizations.dart';
import '../../kory/presentation/kory_ui.dart';
import '../data/honam_models.dart';
import 'honam_controller.dart';
import 'honam_send_screen.dart' show currentPosition;

/// Le nom d'un service d'urgence connu (police, pompiers…).
String honamEmergencyLabel(L l, EmergencyNumber service) =>
    switch (service.key) {
      'samu' => l.honamUiSamu,
      'pompiers' => l.honamUiFire,
      'police' => l.honamUiPolice,
      'gendarmerie' => l.hnxEmergencyGendarmerie,
      'unique' => l.hnxEmergencyUnique,
      _ => service.label ?? service.key ?? '',
    };

/// Honam patient 10 · Urgences du pays : tous les numéros des secours du
/// pays où l'on se trouve (sa position, si elle est déjà autorisée ; sinon
/// le pays du numéro), et « Changer » pour un autre pays. L'appel part du
/// téléphone, jamais par Pokou.
class HonamEmergencyScreen extends ConsumerStatefulWidget {
  const HonamEmergencyScreen({super.key, this.useLocation = true});

  /// `false` : seulement le pays du numéro (tests, ou position indisponible).
  final bool useLocation;

  @override
  ConsumerState<HonamEmergencyScreen> createState() =>
      _HonamEmergencyScreenState();
}

enum _Source { phone, position, chosen }

class _HonamEmergencyScreenState extends ConsumerState<HonamEmergencyScreen> {
  EmergencyInfo? _info;
  _Source _source = _Source.phone;
  String? _place;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _detect();
  }

  /// Le pays de la position (sans jamais demander l'autorisation ici), à
  /// défaut celui du numéro.
  Future<void> _detect() async {
    final repository = ref.read(honamRepositoryProvider);
    if (!widget.useLocation) return _load(null, _Source.phone);
    try {
      final position = await currentPosition(ask: false);
      if (position != null) {
        final reverse =
            await ref
                    .read(apiClientProvider)
                    .get(
                      '/geo/reverse?lat=${position.latitude}&lon=${position.longitude}',
                    )
                    .timeout(const Duration(seconds: 8))
                as Map<String, dynamic>;
        final code = reverse['country_code'] as String?;
        if (code != null && code.length == 2) {
          final info = await repository.emergencyFor(code.toUpperCase());
          if (!info.isEmpty) {
            if (!mounted) return;
            setState(() {
              _info = info;
              _source = _Source.position;
              _place = (reverse['city'] ?? reverse['label']) as String?;
              _loading = false;
            });
            return;
          }
        }
      }
    } catch (_) {}
    await _load(null, _Source.phone);
  }

  Future<void> _load(String? country, _Source source) async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final info = await ref
          .read(honamRepositoryProvider)
          .emergencyFor(country);
      if (!mounted) return;
      setState(() {
        _info = info;
        _source = source;
        _loading = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = true;
        });
      }
    }
  }

  Future<void> _change() async {
    final l = L.of(context);
    List<({String code, String name})> countries;
    try {
      countries = await ref.read(honamRepositoryProvider).emergencyCountries();
    } catch (_) {
      if (mounted) koryToast(context, l.honamFailed);
      return;
    }
    if (!mounted) return;
    final picked = await showPokouSheet<String>(
      context: context,
      scrollable: true,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.bottomSheet),
      builder: (sheet) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheet).height * 0.7,
          ),
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  l.hnxEmergencyPickCountry,
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              for (final c in countries)
                ListTile(
                  title: Text(c.name),
                  trailing: c.code == _info?.country
                      ? Icon(Icons.check, color: AppColors.accentPrimary)
                      : null,
                  onTap: () => Navigator.pop(sheet, c.code),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null && mounted) await _load(picked, _Source.chosen);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final info = _info;
    final source = switch (_source) {
      _Source.position =>
        _place == null || _place!.isEmpty
            ? l.hnxEmergencyByPhone
            : l.hnxEmergencyByPosition(_place!),
      _Source.chosen => l.hnxEmergencyChosen,
      _Source.phone => l.hnxEmergencyByPhone,
    };
    return KoryPage(
      title: l.hnxEmergencyScreenTitle,
      subtitle: l.hnxEmergencyScreenSub,
      loading: _loading && info == null,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          KoryNotice(
            tone: KoryTone.warning,
            icon: Icons.warning_amber_rounded,
            text: l.hnxEmergencyWarning,
          ),
          const SizedBox(height: 12),
          KoryCard(
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: AppColors.accentPrimaryDark,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info?.countryName ?? info?.country ?? '—',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        source,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: _loading ? null : _change,
                  child: Text(l.honamChange),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (_failed)
            KoryNotice(tone: KoryTone.danger, text: l.honamFailed)
          else if (info != null && info.isEmpty)
            KoryNotice(text: l.hnxEmergencyNone)
          else if (info != null)
            KoryCard(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (final service in [...info.services, ...info.others])
                    _ServiceRow(service: service),
                ],
              ),
            ),
          if (info != null && info.lowReliability) ...[
            const SizedBox(height: 12),
            KoryNotice(
              tone: KoryTone.warning,
              icon: Icons.warning_amber_rounded,
              text: l.hnxEmergencyLowReliability,
            ),
          ],
          const SizedBox(height: 12),
          Text(
            l.hnxEmergencyFootnote,
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// Une ligne : l'icône du service, son nom, et le bouton rouge qui appelle.
class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service});

  final EmergencyNumber service;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final icon = switch (service.key) {
      'police' => Icons.shield_outlined,
      'pompiers' => Icons.local_fire_department_outlined,
      'samu' => Icons.medical_services_outlined,
      'gendarmerie' => Icons.verified_user_outlined,
      _ => Icons.info_outline,
    };
    final numbers = [service.number, ...service.alternatives];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.securityCritical.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: AppColors.securityCritical),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  honamEmergencyLabel(l, service),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (service.note != null)
                  Text(
                    service.note!,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            alignment: WrapAlignment.end,
            children: [
              for (final number in numbers)
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.feedbackDanger,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(64, 40),
                    shape: const StadiumBorder(),
                    elevation: 0,
                  ),
                  onPressed: () => launchUrl(Uri.parse('tel:$number')),
                  icon: const Icon(Icons.call, size: 16),
                  label: Text(
                    number,
                    semanticsLabel: l.hnxEmergencyCall(number),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
