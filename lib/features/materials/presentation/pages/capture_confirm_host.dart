import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/capture_detail_controller.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';

/// "Confirm & post bill" for a reviewed material-bill capture
/// (`POST /captures/{id}/confirm`). The server creates the bill from the
/// reviewed draft and posts it in one transaction, but only when the
/// confirmed net equals its own net (`EnsureConfirmedTotal`). The net is
/// taken when the dialog opens, so the user confirms exactly what they saw.
/// Pops with `true` once the server confirms.
///
/// A refused net (`fields.confirmedNetAmount`) reloads the capture, because
/// the net this dialog holds is stale; the dialog stays open and tells the
/// user to reopen it with the updated net. It never re-sends a newer net on
/// its own.
class CaptureConfirmHost extends ConsumerStatefulWidget {
  const CaptureConfirmHost({
    required this.capture,
    this.vendorName,
    this.projectName,
    super.key,
  });

  final Capture capture;
  final String? vendorName;
  final String? projectName;

  @override
  ConsumerState<CaptureConfirmHost> createState() => _CaptureConfirmHostState();
}

class _CaptureConfirmHostState extends ConsumerState<CaptureConfirmHost> {
  late final Decimal? _net = widget.capture.reviewedNetAmount;

  String get _summary {
    final draft = widget.capture.reviewed;
    final net = _net;
    return [
      draft?.billNumber ?? 'No bill number',
      widget.vendorName ?? 'No vendor',
      widget.projectName ?? 'No project',
      if (net != null) formatMoney(net),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final provider = captureDetailControllerProvider(widget.capture.id);
    ref.listen(provider, (previous, next) {
      final isConfirm =
          ref.read(provider.notifier).action == CaptureAction.confirm;
      if (!isConfirm) return;
      if (next.result != null && previous?.result == null) {
        Navigator.of(context).pop(true);
      } else if (next.failure case final failure?
          when previous?.failure == null && _isNetMismatch(failure)) {
        ref.invalidate(captureDetailProvider(widget.capture.id));
      }
    });
    final state = ref.watch(provider);
    final isConfirm =
        ref.read(provider.notifier).action == CaptureAction.confirm;
    final net = _net;
    return ConfirmActionDialog(
      title: 'Confirm & post bill',
      message:
          'Creates the bill from the reviewed draft and posts it. Vendor '
          'payable increases and, when a project is set, its material cost '
          'is debited. Posting is not a payment: no cash moves. A posted '
          'bill is corrected only by a return or by voiding it.',
      summary: _summary,
      confirmLabel: 'Confirm & post',
      keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
      isSubmitting: isConfirm && state.isRunning,
      failure: isConfirm ? _withServerReasons(state.failure) : null,
      onCancel: () => Navigator.of(context).pop(),
      // The confirm endpoint takes no idempotency key; a repeat after a
      // lost response returns the already confirmed capture.
      onConfirm: (_) {
        if (net == null) return;
        unawaited(ref.read(provider.notifier).confirm(net));
      },
    );
  }
}

/// `EnsureConfirmedTotal` refuses with `fields.confirmedNetAmount`.
bool _isNetMismatch(Failure failure) =>
    failureFieldErrors(failure).containsKey(_netField);

const _netField = 'confirmedNetAmount';

const _reloadedHint =
    'The capture has been reloaded. Close this dialog and confirm again '
    'to see the updated net.';

/// `ConfirmActionDialog` shows only the top-level message, which for a
/// server `ValidationException(field, error)` (net mismatch, missing vendor,
/// bill number, date or lines in `CaptureService.ConfirmAsync`) is the
/// generic "One or more fields are invalid."; the reason is in `fields`.
/// This folds the field reasons into the message so the dialog shows them.
Failure? _withServerReasons(Failure? failure) {
  if (failure is! ValidationFailure) return failure;
  final reasons = failureFieldErrors(failure);
  if (reasons.isEmpty) return failure;
  return Failure.validation(
    message: [
      failure.message,
      ...reasons.values,
      if (reasons.containsKey(_netField)) _reloadedHint,
    ].join('\n'),
    traceId: failure.traceId,
  );
}
