import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// Confirms a consequential action such as approve, post, pay or close
/// (React `ConfirmationDialog`).
///
/// The UX spec asks the confirmation to name the record, parties, amount or
/// effect and the consequence; the module supplies that wording in
/// [message] and [summary]. One idempotency key is made when the dialog
/// opens and reused for retries, so a retry after a timeout cannot post
/// twice. It is replaced after an `IDEMPOTENCY_CONFLICT`.
class ConfirmActionDialog extends StatefulWidget {
  const ConfirmActionDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.keyGenerator,
    required this.onConfirm,
    required this.onCancel,
    this.summary,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final String title;

  /// What will happen, for example "Posting debits project credit and
  /// increases vendor payable. It is not a payment."
  final String message;

  /// The record line, for example "MB-018 · Kaveri Cement · ₹6,40,000.00".
  final String? summary;
  final String confirmLabel;
  final IdempotencyKeyGenerator keyGenerator;
  final ValueChanged<IdempotencyKey> onConfirm;
  final VoidCallback onCancel;
  final bool isSubmitting;
  final Failure? failure;

  @override
  State<ConfirmActionDialog> createState() => _ConfirmActionDialogState();
}

class _ConfirmActionDialogState extends State<ConfirmActionDialog> {
  late IdempotencyKey _key;

  @override
  void initState() {
    super.initState();
    _key = widget.keyGenerator.generate();
  }

  @override
  void didUpdateWidget(ConfirmActionDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    final failure = widget.failure;
    if (failure != oldWidget.failure &&
        failure is ConflictFailure &&
        failure.code == ApiErrorCodes.idempotencyConflict) {
      _key = widget.keyGenerator.generate();
    }
  }

  void _confirm() {
    if (!widget.isSubmitting) widget.onConfirm(_key);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final busy = widget.isSubmitting;
    final failure = widget.failure;
    final summary = widget.summary;
    return ModuleDialogFrame(
      title: widget.title,
      busy: busy,
      maxWidth: 540,
      onClose: widget.onCancel,
      onSubmitShortcut: _confirm,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: widget.confirmLabel,
          isSubmitting: busy,
          onPressed: _confirm,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          if (failure != null)
            Callout(message: failureMessage(failure), tone: CalloutTone.danger),
          Text(
            widget.message,
            style: context.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          if (summary != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                summary,
                style: AppTypography.amount.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
