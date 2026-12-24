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

/// REG-11 · À propos de Pokou (maquette du 21 déc., Réglages 11) : présentation,
/// deux pages (« Le sens de nos noms », « Notre engagement ») et coordonnées.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, this.lot1 = false});

  final bool lot1;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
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
              l.aboutVersion(_version),
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              l.aboutTagline,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l.aboutIntro,
            style: TextStyle(color: AppColors.textSecondary, height: 1.45),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    lot1 ? l.aboutNameTitle : l.aboutNamesTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(_NamesScreen(lot1: lot1)),
                ),
                Divider(height: 1, color: AppColors.border),
                ListTile(
                  title: Text(
                    l.aboutCommitmentTitle,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const _CommitmentScreen()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.aboutContactTitle,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
          _Copyright(text: l.aboutCopyright),
        ],
      ),
    );
  }
}

/// Réglages 11b · Le sens de nos noms (À propos de Pokou).
class _NamesScreen extends StatelessWidget {
  const _NamesScreen({required this.lot1});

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
        ('Nana Ohene', l.aboutNanaOhene),
        ('Nana Ohemaa', l.aboutNanaOhemaa),
        ('Nana', l.aboutNana),
      ],
    ];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lot1 ? l.aboutNameTitle : l.aboutNamesTitle),
            Text(
              l.aboutTitle,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Card(
            child: Column(
              children: [
                for (var i = 0; i < names.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: AppColors.border),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          names[i].$1,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.accentPrimaryDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _capitalized(names[i].$2),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (!lot1) ...[
            const SizedBox(height: 12),
            Text(
              l.aboutNextNames,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _capitalized(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

/// Réglages 11c · Notre engagement : le texte, puis les trois documents.
class _CommitmentScreen extends StatelessWidget {
  const _CommitmentScreen();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    // Le texte tient en trois paragraphes : l'exploitant, puis deux
    // engagements, chacun dans sa carte.
    final parts = l.aboutCommitmentBody.split('\n\n');
    void open(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.aboutCommitmentTitle),
            Text(
              l.aboutTitle,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (parts.isNotEmpty)
            Text(parts.first, style: const TextStyle(height: 1.4)),
          for (final part in parts.skip(1)) ...[
            const SizedBox(height: 12),
            _Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(part, style: const TextStyle(height: 1.4)),
              ),
            ),
          ],
          const SizedBox(height: 12),
          _Card(
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    l.legalTerms,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'conditions')),
                ),
                ListTile(
                  title: Text(
                    l.legalSales,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'ventes')),
                ),
                ListTile(
                  title: Text(
                    l.legalPrivacyPolicy,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => open(const LegalScreen(name: 'confidentialite')),
                ),
                ListTile(
                  title: Text(
                    l.aboutLicenses,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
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
          const SizedBox(height: 16),
          _Copyright(text: l.aboutCopyright),
        ],
      ),
    );
  }
}

class _Copyright extends StatelessWidget {
  const _Copyright({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(color: AppColors.textMuted, fontSize: 12),
    ),
  );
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
