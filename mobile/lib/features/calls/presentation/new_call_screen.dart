import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/identity_avatar.dart';
import '../../../l10n/app_localizations.dart';
import '../../contacts/presentation/contacts_controller.dart';
import 'call_controller.dart';
import 'call_screen.dart';

/// Discussions · 21 › « Nouvel appel » : on choisit audio ou vidéo, puis une
/// personne (appel à deux) ou plusieurs (appel de groupe), et l'appel part.
class NewCallScreen extends ConsumerStatefulWidget {
  const NewCallScreen({super.key});

  @override
  ConsumerState<NewCallScreen> createState() => _NewCallScreenState();
}

class _NewCallScreenState extends ConsumerState<NewCallScreen> {
  bool _video = false;
  bool _starting = false;
  String _query = '';
  final Set<int> _picked = {};

  Future<void> _start() async {
    if (_picked.isEmpty || _starting) return;
    final ids = _picked.toList();
    setState(() => _starting = true);
    try {
      final token = await ref
          .read(callRepositoryProvider)
          .startCall(ids, isVideo: _video);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CallScreen(
            livekitUrl: token.livekitUrl,
            token: token.token,
            room: token.room,
            otherParticipantIds: ids,
            startWithVideo: _video,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _starting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(L.of(context).contactCallFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final contacts = ref.watch(contactsProvider);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l.callsNewCall),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.call),
                    label: Text(l.callsNewCallAudio),
                  ),
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.videocam),
                    label: Text(l.callVideoShort),
                  ),
                ],
                selected: {_video},
                onSelectionChanged: (v) => setState(() => _video = v.first),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (v) =>
                    setState(() => _query = v.trim().toLowerCase()),
                decoration: InputDecoration(
                  hintText: l.callsSearchHint,
                  prefixIcon: const Icon(Icons.search, size: 20),
                  isDense: true,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l.callsNewCallHint,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            Expanded(
              child: contacts.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Center(child: Text(l.contactConnectFailed)),
                data: (all) {
                  final list = all
                      .where(
                        (c) =>
                            c.isRegistered &&
                            c.contactUserId != null &&
                            (_query.isEmpty ||
                                c.displayName.toLowerCase().contains(_query)),
                      )
                      .toList();
                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final c = list[i];
                      final id = c.contactUserId!;
                      return CheckboxListTile(
                        value: _picked.contains(id),
                        onChanged: (v) => setState(() {
                          v == true ? _picked.add(id) : _picked.remove(id);
                        }),
                        secondary: IdentityAvatar(
                          userId: id,
                          avatar: c.avatar,
                          displayName: c.displayName,
                          size: 40,
                          showStatusRing: false,
                        ),
                        title: Text(c.displayName),
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _picked.isEmpty || _starting ? null : _start,
                  icon: Icon(_video ? Icons.videocam : Icons.call),
                  label: Text(
                    _picked.length > 1
                        ? l.callsNewCallStartGroup(_picked.length)
                        : l.callsNewCallStart,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
