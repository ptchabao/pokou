import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'community_create_screens.dart';

/// Créer une communauté, depuis « Nouvelle discussion » (COM-3 → COM-4).
///
/// Ce n'est plus une feuille : la maquette fait passer par une présentation
/// puis trois étapes (community_create_screens.dart). Le nom est gardé pour
/// les appelants existants.
Future<void> showCreateCommunitySheet(
  BuildContext context,
  WidgetRef ref, {
  required int myUserId,
}) => openCommunityIntro(context, myUserId: myUserId);
