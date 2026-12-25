import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/l10n/app_locales.dart';
import '../core/router/app_router.dart' show rootNavigatorKey;
import '../core/settings/app_settings.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/brightness_repaint.dart';
import '../features/chat/presentation/chat_screen.dart';
import '../l10n/app_localizations.dart';
import 'desktop_session.dart';
import 'linking/desktop_link_screen.dart';
import 'shell/desktop_shell.dart';

/// Le routeur de l'ordinateur : une seule page, la coquille. La conversation
/// s'affiche DANS la troisième colonne, sans pousser de route ; `/chat/:id`
/// n'existe que parce que des écrans partagés avec le téléphone (Baba) y
/// naviguent par `context.push`.
final desktopRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const DesktopRoot()),
      GoRoute(
        path: '/chat/:monitorId',
        builder: (context, state) => ChatScreen(
          monitorId: int.parse(state.pathParameters['monitorId']!),
          contactName: state.extra as String? ?? 'Baba',
        ),
      ),
    ],
  );
});

/// L'application ordinateur : mêmes thèmes, mêmes langues, même réglage
/// clair/sombre que le téléphone (voir `PokouApp`), autre coquille.
class DesktopPokouApp extends ConsumerWidget {
  const DesktopPokouApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(desktopRouterProvider);
    final localeCode = ref.watch(
      appSettingsProvider.select((settings) => settings.localeCode),
    );
    final themeMode = ref.watch(
      appSettingsProvider.select((settings) => settings.themeMode),
    );
    // Même mécanique que sur le téléphone : la palette globale bascule AVANT
    // la construction de l'arbre (voir app_colors.dart).
    final brightness = switch (themeMode) {
      ThemeMode.light => Brightness.light,
      ThemeMode.dark => Brightness.dark,
      ThemeMode.system => MediaQuery.platformBrightnessOf(context),
    };
    AppColors.applyBrightness(brightness);
    repaintTreeOnBrightnessChange(brightness);

    return MaterialApp.router(
      title: 'Pokou',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: router,
      locale: localeCode == null ? null : Locale(localeCode),
      supportedLocales: L.supportedLocales,
      localeResolutionCallback: appLocaleResolution,
      localizationsDelegates: const [
        L.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}

/// Le QR code tant que l'ordinateur n'est pas associé, la coquille ensuite.
class DesktopRoot extends ConsumerWidget {
  const DesktopRoot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(desktopSessionProvider);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: switch (mode) {
        DesktopSessionMode.unlinked => const DesktopLinkScreen(
          key: ValueKey('desktop-link'),
        ),
        DesktopSessionMode.demo || DesktopSessionMode.linked => DesktopShell(
          key: ValueKey('desktop-shell-${mode.name}'),
        ),
      },
    );
  }
}
