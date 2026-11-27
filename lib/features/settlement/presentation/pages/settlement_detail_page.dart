import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_mapper.dart';
import 'package:heavens_architecture/features/settlement/presentation/pages/settlement_dialogs.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_certificate_controller.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_permissions.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_queries.dart';
import 'package:heavens_architecture/features/settlement/presentation/widgets/settlement_detail_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/money/settlement/:settlementId`: one saved settlement with Finalize
/// (draft) and Reopen (the finalized snapshot that closed a still-closed
/// project). The settlement is re-fetched by id, so a refresh or deep link
/// works.
class SettlementDetailPage extends ConsumerWidget {
  const SettlementDetailPage({
    required this.settlementId,
    required this.uri,
    super.key,
  });

  final String settlementId;
  final Uri uri;

  void _snack(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _finalize(
    BuildContext context,
    WidgetRef ref,
    Settlement settlement,
  ) async {
    final done = await showFinalizeSettlementDialog(
      context,
      ref,
      settlement: settlement,
    );
    if (done != null && context.mounted) {
      _snack(context, 'Settlement finalized. The project is closed.');
    }
  }

  Future<void> _reopen(
    BuildContext context,
    WidgetRef ref,
    Settlement settlement,
  ) async {
    final project = await showReopenProjectDialog(
      context,
      ref,
      projectId: settlement.projectId,
      projectName: settlement.projectName,
    );
    if (project != null && context.mounted) {
      _snack(context, 'Project reopened.');
    }
  }

  /// Reports the end of a certificate download. On web the browser takes
  /// the file without a local path (null).
  void _onCertificateChanged(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<Uri?>? previous,
    AsyncValue<Uri?> next,
  ) {
    if (previous == null || !previous.isLoading || next.isLoading) return;
    switch (next) {
      case AsyncError(:final Failure error):
        _snack(context, failureMessage(error));
      case AsyncData(:final Uri? value):
        if (value != null) {
          _snack(context, 'Certificate saved.');
        } else if (ref.read(platformInfoProvider).isWeb) {
          _snack(context, 'Certificate download started.');
        }
      case _:
        break;
    }
  }

  void _openProject(BuildContext context, String projectId) => context.goNamed(
    AppRoutes.settlementName,
    queryParameters: {SettlementQuery.projectId: projectId},
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissions = SettlementPermissions(
      ref.watch(currentUserRoleProvider),
    );
    final settlement = ref.watch(settlementDetailProvider(settlementId));
    final loaded = settlement.value;
    final projectId = loaded?.projectId;
    final project = projectId == null
        ? null
        : ref.watch(settlementProjectProvider(projectId)).value;
    final history = projectId == null
        ? null
        : ref.watch(projectSettlementHistoryProvider(projectId)).value;
    ref.listen(
      settlementCertificateControllerProvider,
      (previous, next) => _onCertificateChanged(context, ref, previous, next),
    );
    final certificate = ref.watch(settlementCertificateControllerProvider);
    final loadedId = loaded?.id;
    final back = ReturnContext.fromUri(uri);
    return SettlementDetailView(
      settlement: settlement.whenData(settlementViewData),
      onOpenProject: () {
        if (projectId != null) _openProject(context, projectId);
      },
      onFinalize: loaded != null && permissions.canManage
          ? () => unawaited(_finalize(context, ref, loaded))
          : null,
      finalizeDisabledReason: permissions.finalizeDisabledReason,
      onReopenProject: loaded != null && permissions.canReopen
          ? () => unawaited(_reopen(context, ref, loaded))
          : null,
      reopenDisabledReason: permissions.reopenDisabledReason,
      onDownloadCertificate: loadedId != null && permissions.canManage
          ? () => unawaited(
              ref
                  .read(settlementCertificateControllerProvider.notifier)
                  .download(
                    settlementId: loadedId,
                    settlementNumber: loaded?.settlementNumber,
                  ),
            )
          : null,
      certificateDisabledReason: permissions.certificateDisabledReason,
      isDownloadingCertificate: certificate.isLoading,
      projectStatus: project == null
          ? null
          : settlementProjectStatusView(project.project.status),
      closedProject:
          loaded != null &&
          history != null &&
          closedTheProject(loaded, history),
      returnContext: back,
      onReturn: back == null ? null : () => context.go(back.path),
      onBack: () => context.goNamed(AppRoutes.settlementName),
      onRetry: () => ref.invalidate(settlementDetailProvider(settlementId)),
    );
  }
}
