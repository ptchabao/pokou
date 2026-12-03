import 'dart:async';

import 'package:flutter/widgets.dart';

/// Le retour dans l'appli après la page de paiement du site.
///
/// Les achats numériques se règlent sur pokou.app/paiement, dans le
/// navigateur : l'appli n'en voit pas l'issue. Elle attend donc d'être
/// rouverte, puis RELIT l'état du paiement auprès du serveur — seule source
/// de vérité, puisque seul le webhook signé du fournisseur confirme.
///
/// [readStatus] lit l'état (`pending`, `confirmed`, `failed`) ; [timeout]
/// est la durée de vie du lien de paiement (30 min). Renvoie l'état relu,
/// ou `null` si l'appli n'a pas été rouverte à temps.
Future<String?> awaitPaymentReturn(
  Future<String?> Function() readStatus, {
  Duration timeout = const Duration(minutes: 30),
  int attempts = 5,
  Duration interval = const Duration(seconds: 2),
}) async {
  final resumed = Completer<void>();
  final listener = AppLifecycleListener(
    onResume: () {
      if (!resumed.isCompleted) resumed.complete();
    },
  );
  try {
    await resumed.future.timeout(timeout);
  } on TimeoutException {
    return null;
  } finally {
    listener.dispose();
  }
  // Le webhook peut arriver quelques secondes après le retour : quelques
  // relectures, puis on rend ce qu'on sait.
  String? status;
  for (var attempt = 0; attempt < attempts; attempt++) {
    try {
      status = await readStatus();
    } catch (_) {
      // Réseau momentanément absent : on réessaie.
    }
    if (status != null && status != 'pending') return status;
    if (attempt < attempts - 1) await Future<void>.delayed(interval);
  }
  return status;
}
