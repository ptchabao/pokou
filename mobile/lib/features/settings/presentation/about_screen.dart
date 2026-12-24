import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/legal_screen.dart';

/// Version affichée : passée au build (`--dart-define=POKOU_VERSION=…`),
/// pour ne pas embarquer un greffon natif juste pour lire un numéro.
const _version = String.fromEnvironment(
  'POKOU_VERSION',
  defaultValue: '1.21.0',
);

/// REG-11 · À propos de Pokou : présentation, sens des noms, engagement,
/// coordonnées et documents légaux.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, this.lot1 = false});

  final bool lot1;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final names = <(String, String)>[
      ('Pokou', l.aboutPokou),
      if (!lot1) ...[
        ('Kory', l.aboutKory),
        ('HONAM', l.aboutHonam),
        ('Assimé', l.aboutAssime),
        ('ABLAVI 1er', l.aboutAblavi),
        ('Kimia', l.aboutKimia),
        ('Komi', l.aboutKomi),
        ('Nana ohene', l.aboutNanaOhene),
        ('Nana ohemaa', l.aboutNanaOhemaa),
        ('Nana', l.aboutNana),
      ],
    ];
    void open(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          Center(
            child: Image.asset(
              'assets/brand/pokou_logo.png',
              width: 96,
              color: AppColors.background,
              colorBlendMode: BlendMode.multiply,
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              'Pokou',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.accentPrimaryDark,
              ),
            ),
          ),
          Center(
            child: Text(
              l.aboutVersion(_version),
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.aboutTagline,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.aboutIntro,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lot1 ? l.aboutNameTitle : l.aboutNamesTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final (name, meaning) in names)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 112,
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              meaning,
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    l.aboutNextNames,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.aboutCommitmentTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.aboutCommitmentBody,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Text(
                    l.aboutContactTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _ContactTile(
                  label: l.aboutContactSupport,
                  value: 'hotline@pokou.app',
                  uri: Uri(scheme: 'mailto', path: 'hotline@pokou.app'),
                ),
                _ContactTile(
                  label: l.aboutContactGeneral,
                  value: 'contact@pokou.app',
                  uri: Uri(scheme: 'mailto', path: 'contact@pokou.app'),
                ),
                _ContactTile(
                  label: l.aboutContactPrivacy,
                  value: 'legalite@pokou.app',
                  uri: Uri(scheme: 'mailto', path: 'legalite@pokou.app'),
                ),
                _ContactTile(
                  label: l.aboutContactPhone,
                  value: '+228 97 87 53 53',
                  uri: Uri(scheme: 'tel', path: '+22897875353'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              children: [
                ListTile(
                  title: Text(l.legalTerms),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'conditions')),
                ),
                ListTile(
                  title: Text(l.legalSales),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'ventes')),
                ),
                ListTile(
                  title: Text(l.legalPrivacyPolicy),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'confidentialite')),
                ),
                ListTile(
                  title: Text(l.aboutLicenses),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: 'Pokou',
                    applicationVersion: _version,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.label,
    required this.value,
    required this.uri,
  });

  final String label;
  final String value;
  final Uri uri;

  @override
  Widget build(BuildContext context) => ListTile(
    dense: true,
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(value, style: TextStyle(color: AppColors.accentPrimaryDark)),
    trailing: const Icon(Icons.open_in_new, size: 16),
    onTap: () => launchUrl(uri, mode: LaunchMode.externalApplication),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
