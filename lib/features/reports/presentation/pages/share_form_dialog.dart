import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_action_controller.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// Opens the share form for a completed export. Completes with the new link
/// once the server has created it, or null when cancelled.
Future<ShareLink?> showShareFormDialog(
  BuildContext context, {
  required String exportId,
}) => showRecordFormDialog<ShareLink>(
  context: context,
  builder: (_) => ShareFormDialog(exportId: exportId),
);

/// Binds [ShareActionController] to the share form (`POST /shares`).
/// Owner and Administrator only; the caller offers it only to them.
class ShareFormDialog extends ConsumerWidget {
  const ShareFormDialog({required this.exportId, super.key});

  final String exportId;

  /// `ShareRequest.ExpiresInHours`, 1 to 168; the API's default is 24.
  static const hours = NumberFieldSpec(
    key: 'expiresInHours',
    label: 'Expires in',
    unit: 'hours',
    required: true,
    rule: NumberRule.positive,
    scale: 0,
    helperText: '1 to ${ReportRules.maxShareHours} hours (7 days at most)',
  );

  static const label = TextFieldSpec(
    key: 'label',
    label: 'Label',
    maxLength: ReportRules.maxShareLabelLength,
    helperText: 'Optional. Helps you recognise the link later',
  );

  static ShareRequest requestFrom(String exportId, RecordFormValues values) {
    final text = values.get(label)?.trim();
    return ShareRequest(
      exportId: exportId,
      expiresInHours: values.get(hours)?.toBigInt().toInt(),
      label: text == null || text.isEmpty ? null : text,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(shareActionControllerProvider, (_, next) {
      if (next case ReportMutationDone<ShareLink>(:final value)) {
        Navigator.of(context).pop(value);
      }
    });
    final state = ref.watch(shareActionControllerProvider);
    return RecordFormDialog(
      title: 'Create share link',
      subtitle: 'A public link to this export file',
      note:
          'Anyone with the link can download the file until it expires or '
          'you revoke it.',
      fields: const [hours, label],
      initialValues: const RecordFormValues.empty().set(
        hours,
        Decimal.fromInt(24),
      ),
      submitLabel: 'Create link',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isRunning,
      failure: state.failure,
      onSubmit: (submission) => unawaited(
        ref
            .read(shareActionControllerProvider.notifier)
            .create(requestFrom(exportId, submission.values)),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
