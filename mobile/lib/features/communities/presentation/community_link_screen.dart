import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gal/gal.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/community_model.dart';
import 'community_controller.dart';
import 'community_widgets.dart';

/// Le lien en clair, dans sa pastille : « pokou.app/c/F7k2Qa ».
class CommunityLinkPill extends StatelessWidget {
  const CommunityLinkPill({super.key, required this.link});
  final String link;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.link, color: AppColors.accentPrimary, size: 20),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              link.replaceFirst(RegExp(r'^https?://'), ''),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// COM-16 — Lien d'invitation : code QR, copier, partager, enregistrer,
/// approbation des nouveaux membres et réinitialisation.
class CommunityLinkScreen extends ConsumerStatefulWidget {
  const CommunityLinkScreen({super.key, required this.communityId});
  final int communityId;

  @override
  ConsumerState<CommunityLinkScreen> createState() =>
      _CommunityLinkScreenState();
}

class _CommunityLinkScreenState extends ConsumerState<CommunityLinkScreen> {
  final _qrKey = GlobalKey();
  bool _busy = false;

  void _refresh() {
    ref.invalidate(communityDetailProvider(widget.communityId));
    ref.invalidate(myCommunitiesProvider);
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      _refresh();
    } catch (exc) {
      if (mounted) {
        communitySnack(
          context,
          exc is ApiException ? exc.message : L.of(context).communityActionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    final l = L.of(context);
    try {
      final boundary =
          _qrKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) return;
      await Gal.putImageBytes(data.buffer.asUint8List(), name: 'pokou-qr');
      if (mounted) communitySnack(context, l.comQrSaved);
    } catch (_) {
      if (mounted) communitySnack(context, l.communityActionFailed);
    }
  }

  Future<void> _reset(Community community) async {
    final l = L.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.comResetLink),
        content: Text(l.comResetLinkHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.comResetLinkConfirm),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _run(
      () => ref
          .read(communityRepositoryProvider)
          .createInviteLink(community.id)
          .then((_) {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final async = ref.watch(communityDetailProvider(widget.communityId));
    final community = async.valueOrNull;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommunityAppBar(
        title: l.comInviteLinkTitle,
        subtitle: community?.name,
      ),
      body: community == null
          ? Center(
              child: async.hasError
                  ? Text(l.communityUnavailable)
                  : const CircularProgressIndicator(),
            )
          : _body(context, l, community),
    );
  }

  Widget _body(BuildContext context, L l, Community community) {
    final code = community.inviteCode;
    final link = code == null ? null : communityInviteLinkFor(code);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        if (link == null)
          CommunityCard(
            padding: const EdgeInsets.all(16),
            children: [
              Text(l.comNoLink, style: TextStyle(color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              CommunityPrimaryButton(
                label: l.communityCreateLink,
                onPressed: _busy || !community.canManage
                    ? null
                    : () => _run(
                        () => ref
                            .read(communityRepositoryProvider)
                            .createInviteLink(community.id)
                            .then((_) {}),
                      ),
              ),
            ],
          )
        else ...[
          CommunityCard(
            padding: const EdgeInsets.all(18),
            children: [
              Center(
                child: RepaintBoundary(
                  key: _qrKey,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(8),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SvgPicture.string(
                          Barcode.qrCode(
                            errorCorrectLevel: BarcodeQRCorrectionLevel.high,
                          ).toSvg(link, width: 180, height: 180),
                          width: 180,
                          height: 180,
                        ),
                        CommunityAvatar(
                          name: community.name,
                          avatar: community.avatar,
                          size: 40,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                community.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Center(child: CommunityLinkPill(link: link)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CommunityActionBox(
                  icon: Icons.copy_outlined,
                  label: l.comCopy,
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: link));
                    if (context.mounted) {
                      communitySnack(context, l.comLinkCopied);
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CommunityActionBox(
                  icon: Icons.share_outlined,
                  label: l.comShare,
                  onTap: () => Share.share(link),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CommunityActionBox(
                  icon: Icons.download_outlined,
                  label: l.comSave,
                  onTap: _save,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        CommunityCard(
          children: [
            CommunityTile(
              title: l.comApproveMembers,
              subtitle: l.comApproveMembersLinkHint,
              trailing: Switch(
                value: community.joinApproval,
                activeTrackColor: AppColors.accentPrimary,
                onChanged: _busy || !community.canManage
                    ? null
                    : (value) => _run(
                        () => ref
                            .read(communityRepositoryProvider)
                            .update(
                              communityId: community.id,
                              joinApproval: value,
                            )
                            .then((_) {}),
                      ),
              ),
            ),
            if (link != null)
              CommunityTile(
                leading: communityLineIcon(Icons.refresh, danger: true),
                title: l.comResetLink,
                subtitle: l.comResetLinkHint,
                danger: true,
                onTap: _busy ? null : () => _reset(community),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
          child: Text(
            l.comLinkOutsideNote,
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
