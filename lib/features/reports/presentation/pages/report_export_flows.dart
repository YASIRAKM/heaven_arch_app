import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_family.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_labels.dart';
import 'package:heavens_architecture/features/reports/presentation/models/report_links.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/revoke_share_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/pages/share_form_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/export_result_dialog.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/share_link_dialog.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

// The flows that follow an export, shared by the preview and the export
// history: show the result, then optionally create and show a share link.

/// Copies [link] and confirms it with a snackbar.
Future<void> copyReportLink(BuildContext context, String link) async {
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) context.showSnackBar('Link copied');
}

/// Opens [link] in the platform browser or viewer via `ExternalLinkLauncher`.
Future<void> openReportLink(
  BuildContext context,
  WidgetRef ref,
  String link,
) async {
  final uri = Uri.tryParse(link);
  if (uri == null) {
    if (context.mounted) context.showSnackBar('Could not open link');
    return;
  }
  try {
    await ref.read(externalLinkLauncherProvider).open(uri);
  } on AppException catch (e) {
    if (context.mounted) context.showSnackBar(e.message);
  }
}

Future<T?> _showReportDialog<T>(BuildContext context, WidgetBuilder builder) =>
    showDialog<T>(
      context: context,
      builder: builder,
      useSafeArea: context.screenSizeClass != ScreenSize.compact,
    );

/// Shows the server's answer for [job]. Owner and Administrator can go on to
/// share a completed, unexpired export.
Future<void> showExportResult(
  BuildContext context,
  WidgetRef ref,
  ExportJob job,
) async {
  final base = ref.read(appConfigProvider).apiBaseUrl;
  final canShare =
      hasFullReportAccess(ref.read(currentUserRoleProvider)) &&
      job.status == ExportStatus.completed &&
      job.expiresAtUtc.isAfter(DateTime.now().toUtc());
  final download = job.downloadUrl;
  final share = await _showReportDialog<bool>(
    context,
    (dialogContext) => ExportResultDialog(
      job: job,
      downloadLink: download == null ? null : resolveApiLink(base, download),
      onOpenLink: (link) => unawaited(openReportLink(dialogContext, ref, link)),
      onCopyLink: (link) => unawaited(copyReportLink(dialogContext, link)),
      onClose: () => Navigator.of(dialogContext).pop(false),
      onCreateShare: canShare
          ? () => Navigator.of(dialogContext).pop(true)
          : null,
    ),
  );
  if (share != true || !context.mounted) return;
  final created = await showShareFormDialog(context, exportId: job.id);
  if (created == null || !context.mounted) return;
  context.showSnackBar('Share link created');
  await showShareLinkDetail(context, ref, created, allowRevoke: false);
}

/// Shows one share link. With [allowRevoke], an active link can be revoked
/// after a confirmation.
Future<void> showShareLinkDetail(
  BuildContext context,
  WidgetRef ref,
  ShareLink link, {
  required bool allowRevoke,
}) async {
  final url = resolveApiLink(ref.read(appConfigProvider).apiBaseUrl, link.url);
  final state = ShareLinkState.of(link, DateTime.now());
  final revoke = await _showReportDialog<bool>(
    context,
    (dialogContext) => ShareLinkDialog(
      link: link,
      url: url,
      state: state,
      onOpenLink: (value) =>
          unawaited(openReportLink(dialogContext, ref, value)),
      onCopyLink: (value) => unawaited(copyReportLink(dialogContext, value)),
      onClose: () => Navigator.of(dialogContext).pop(false),
      onRevoke: allowRevoke && state == ShareLinkState.active
          ? () => Navigator.of(dialogContext).pop(true)
          : null,
    ),
  );
  if (revoke != true || !context.mounted) return;
  final revoked = await showRecordFormDialog<bool>(
    context: context,
    builder: (_) => RevokeShareDialog(link: link),
  );
  if ((revoked ?? false) && context.mounted) {
    context.showSnackBar('Share link revoked');
  }
}
