import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/capture_action_rules.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_confirm_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_reject_host.dart';
import 'package:heavens_architecture/features/materials/presentation/pages/capture_review_host.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_providers.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/capture_detail_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

/// `/operations/materials/:captureId`: one capture and its review actions.
/// Review and reject open dialogs that show their own failures; reprocess
/// reports through a snackbar.
class CaptureDetailPage extends ConsumerWidget {
  const CaptureDetailPage({
    required this.captureId,
    required this.uri,
    super.key,
  });

  final String captureId;
  final Uri uri;

  static const _label = 'Capture review';

  static String? _name(Map<String, String> names, String? id) =>
      id == null ? null : names[id];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = captureDetailControllerProvider(captureId);
    ref.listen(controller, (previous, next) {
      final action = ref.read(controller.notifier).action;
      if (action != CaptureAction.reprocess) return;
      if (next.result != null && previous?.result == null) {
        context.showSnackBar('Reprocessing finished. Check the new draft.');
      } else if (next.failure case final failure?
          when previous?.failure == null) {
        context.showSnackBar(failureMessage(failure));
      }
    });

    final permissions = MaterialsPermissions(
      ref.watch(currentUserRoleProvider),
    );
    final capture = ref.watch(captureDetailProvider(captureId));
    final mutation = ref.watch(controller);
    final vendors = ref.watch(materialVendorOptionsProvider).value ?? const [];
    final projects =
        ref.watch(materialProjectOptionsProvider).value ?? const [];
    final rules = switch (capture.value) {
      final Capture value => CaptureActionRules(value, permissions),
      null => null,
    };
    final returnContext = ReturnContext.fromUri(uri);

    Future<void> openDialog(Widget dialog, String success) async {
      ref.read(controller.notifier).reset();
      final done = await showRecordFormDialog<bool>(
        context: context,
        builder: (_) => dialog,
      );
      if (!context.mounted || done != true) return;
      context.showSnackBar(success);
    }

    final vendorNames = {for (final v in vendors) v.id: v.name};
    final projectNames = {for (final p in projects) p.id: p.name};
    final value = capture.value;
    final billId = value?.resultMaterialBillId;
    return CaptureDetailView(
      capture: capture,
      vendorNames: vendorNames,
      projectNames: projectNames,
      busy: mutation.isRunning,
      onRetry: () => ref.invalidate(captureDetailProvider(captureId)),
      onBack: () => context.go(
        Uri(
          path: AppRoutes.materials,
          queryParameters: {
            MaterialsQueryKeys.view: MaterialsQueryKeys.capturesView,
          },
        ).toString(),
      ),
      returnContext: returnContext,
      onReturn: returnContext == null
          ? null
          : () => context.go(returnContext.path),
      onReview: value != null && (rules?.canReview ?? false)
          ? () => unawaited(
              openDialog(
                CaptureReviewHost(capture: value),
                'Review saved. Nothing is posted yet.',
              ),
            )
          : null,
      showConfirm: rules?.showConfirm ?? false,
      confirmBlockedReason: rules?.confirmBlockedReason,
      onConfirm: value != null && (rules?.showConfirm ?? false)
          ? () => unawaited(
              openDialog(
                CaptureConfirmHost(
                  capture: value,
                  vendorName:
                      _name(vendorNames, value.reviewed?.vendorId) ??
                      value.reviewed?.vendorName,
                  projectName: _name(projectNames, value.reviewed?.projectId),
                ),
                'Bill created and posted. Vendor payable and project '
                'material cost are updated.',
              ),
            )
          : null,
      onReject: rules?.canReject ?? false
          ? () => unawaited(
              openDialog(
                CaptureRejectHost(captureId: captureId),
                'Capture rejected.',
              ),
            )
          : null,
      onReprocess: rules?.canReprocess ?? false
          ? () {
              ref.read(controller.notifier).reset();
              unawaited(ref.read(controller.notifier).reprocess());
            }
          : null,
      onOpenBill: billId == null
          ? null
          : () => context.goNamed(
              AppRoutes.billDetailName,
              pathParameters: {RouteParams.billId: billId},
              queryParameters: ReturnContext(
                path: uri.toString(),
                label: _label,
              ).toQueryParameters(),
            ),
      onOpenAttachment: (file) => context.goNamed(
        AppRoutes.fileViewerName,
        pathParameters: {RouteParams.fileId: file.id},
        queryParameters: ReturnContext(
          path: uri.toString(),
          label: _label,
        ).toQueryParameters(),
      ),
    );
  }
}
