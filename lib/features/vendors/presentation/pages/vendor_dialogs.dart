import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/archive_vendor_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_editor_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens Add vendor (no [vendor]) or Edit vendor. Completes with the saved
/// vendor once the server confirms, or null when cancelled.
Future<Vendor?> showVendorEditorDialog(
  BuildContext context,
  WidgetRef ref, {
  Vendor? vendor,
}) {
  ref.read(vendorEditorControllerProvider.notifier).reset();
  return showRecordFormDialog<Vendor>(
    context: context,
    builder: (_) => VendorEditorDialog(vendor: vendor),
  );
}

/// Opens the archive confirmation. Completes with true once archived.
Future<bool?> showArchiveVendorDialog(
  BuildContext context,
  WidgetRef ref, {
  required Vendor vendor,
}) {
  ref.read(archiveVendorControllerProvider.notifier).reset();
  return showRecordFormDialog<bool>(
    context: context,
    builder: (_) => ArchiveVendorDialog(vendor: vendor),
  );
}

/// Binds [RecordFormDialog] to [VendorEditorController].
class VendorEditorDialog extends ConsumerWidget {
  const VendorEditorDialog({this.vendor, super.key});

  final Vendor? vendor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(vendorEditorControllerProvider, (previous, next) {
      if (next case AsyncData(
        :final value?,
      ) when previous?.isLoading ?? false) {
        Navigator.of(context).pop(value);
      }
    });
    final state = ref.watch(vendorEditorControllerProvider);
    final existing = vendor;
    final error = state.error;
    return RecordFormDialog(
      title: existing == null ? 'Add vendor' : 'Edit vendor',
      subtitle: existing?.name,
      note: existing == null
          ? 'A non-zero opening balance is posted to the vendor statement '
                'as what you already owed. Posted bills add to the payable.'
          : vendorEditNote(
              ref.watch(vendorOpeningAlreadyCorrectedProvider(existing.id)),
            ),
      fields: existing == null
          ? VendorFormFields.forCreate
          : VendorFormFields.forEdit,
      initialValues: existing == null
          ? VendorFormFields.initialForCreate
          : VendorFormFields.valuesOf(existing),
      submitLabel: 'Save vendor',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: error is Failure ? error : null,
      onSubmit: (submission) {
        final draft = VendorFormFields.draftOf(
          submission.values,
          existing: existing,
        );
        final controller = ref.read(vendorEditorControllerProvider.notifier);
        if (existing == null) {
          unawaited(controller.create(draft));
        } else {
          unawaited(controller.update(existing, draft));
        }
      },
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}

/// The Edit vendor note for whether the opening balance was already
/// corrected ([corrected], from the all-dates statement).
///
/// The server reverses only the original opening entry. After one
/// correction, a further change to the opening balance or its date adds
/// another opening credit and the payable double counts (API defect,
/// 02-logic.md §4.1 Q1). Until that is decided the form warns rather than
/// blocks: blocking would be a client-side rule the API does not have.
String vendorEditNote(AsyncValue<bool> corrected) => switch (corrected) {
  AsyncData(value: false) =>
    'Changing the opening balance or its date reverses the original opening '
        'entry and posts a corrected one. Correct it only once: the server '
        'cannot reverse a corrected opening entry, so a second change would '
        'count the opening balance twice.',
  AsyncData(value: true) =>
    'Warning: this opening balance was already corrected once. Changing the '
        'opening balance or its date again does not reverse the corrected '
        'entry; the server adds another opening credit and the payable would '
        'count it twice. Leave both unchanged until this is resolved.',
  AsyncError() =>
    'Could not check the statement for an earlier opening-balance '
        'correction. If it was corrected before, changing the opening balance '
        'or its date again would count it twice. Leave both unchanged unless '
        'you are sure.',
  _ =>
    'Checking the statement for an earlier opening-balance correction. If '
        'it was corrected before, changing it again would count it twice.',
};

/// Binds [ConfirmActionDialog] to [ArchiveVendorController].
class ArchiveVendorDialog extends ConsumerWidget {
  const ArchiveVendorDialog({required this.vendor, super.key});

  final Vendor vendor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(archiveVendorControllerProvider, (previous, next) {
      if (next case AsyncData(value: true) when previous?.isLoading ?? false) {
        Navigator.of(context).pop(true);
      }
    });
    final state = ref.watch(archiveVendorControllerProvider);
    final error = state.error;
    return ConfirmActionDialog(
      title: 'Archive vendor',
      message:
          'The vendor leaves the active directory. Its statement and payment '
          'history are kept, and an archived vendor cannot be edited.',
      summary: vendor.name,
      confirmLabel: 'Archive vendor',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: error is Failure ? error : null,
      // Archive is not an idempotent endpoint, so the dialog's key is unused.
      onConfirm: (_) => unawaited(
        ref.read(archiveVendorControllerProvider.notifier).archive(vendor.id),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }
}
