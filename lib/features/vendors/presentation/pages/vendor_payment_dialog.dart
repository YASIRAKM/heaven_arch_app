import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/record_vendor_payment_controller.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendor_read_providers.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_payment_form_fields.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';

/// Opens Record payment for [vendor]. Completes with the payment once the
/// server confirms it, or null when cancelled.
Future<VendorPayment?> showRecordVendorPaymentDialog(
  BuildContext context,
  WidgetRef ref, {
  required Vendor vendor,
}) {
  ref.read(recordVendorPaymentControllerProvider.notifier).reset();
  return showRecordFormDialog<VendorPayment>(
    context: context,
    builder: (_) => RecordVendorPaymentDialog(vendor: vendor),
  );
}

/// Binds [RecordFormDialog] to [RecordVendorPaymentController].
///
/// The form gives each submit intent one idempotency key and reuses it when
/// the same values are resubmitted, so a retried payment cannot post twice.
/// The account list loads when the dialog opens; if it fails, the account
/// can be left blank and the server pays from the default account.
class RecordVendorPaymentDialog extends ConsumerWidget {
  const RecordVendorPaymentDialog({required this.vendor, super.key});

  final Vendor vendor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(recordVendorPaymentControllerProvider, (previous, next) {
      final saved = confirmedValue(previous, next);
      if (saved != null) Navigator.of(context).pop(saved);
    });
    final state = ref.watch(recordVendorPaymentControllerProvider);
    final accounts = ref.watch(vendorCashAccountsProvider);
    // The select reads its options from the spec on every build, so accounts
    // arriving after the dialog opened appear without losing typed input.
    return RecordFormDialog(
      title: 'Record vendor payment',
      subtitle:
          '${vendor.name} · current payable '
          '${formatMoney(vendor.remainingPayable)}',
      note: _note(accounts),
      fields: VendorPaymentFormFields.fields(
        accounts.value ?? const <VendorCashAccount>[],
      ),
      initialValues: VendorPaymentFormFields.initial(today: DateTime.now()),
      submitLabel: 'Record payment',
      keyGenerator: ref.watch(idempotencyKeyGeneratorProvider),
      isSubmitting: state.isLoading,
      failure: failureOf(state),
      onSubmit: (submission) => unawaited(
        ref
            .read(recordVendorPaymentControllerProvider.notifier)
            .record(
              vendorId: vendor.id,
              draft: VendorPaymentFormFields.draftOf(
                submission.values,
                today: DateTime.now(),
              ),
              key: submission.idempotencyKey,
            ),
      ),
      onCancel: () => Navigator.of(context).pop(),
    );
  }

  static String _note(AsyncValue<List<VendorCashAccount>> accounts) {
    const base =
        'An actual payment reduces what you owe this vendor and records a '
        'cashbook outflow from the chosen account. It is separate from bill '
        'posting.';
    return switch (accounts) {
      AsyncError() =>
        '$base Accounts could not be loaded; leave "Paid from" blank to use '
            'the default account.',
      AsyncLoading() => '$base Loading accounts…',
      AsyncData() => base,
    };
  }
}
