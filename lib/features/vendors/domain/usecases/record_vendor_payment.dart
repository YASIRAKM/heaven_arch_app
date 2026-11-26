import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';

@immutable
final class RecordVendorPaymentParams {
  const RecordVendorPaymentParams({
    required this.vendorId,
    required this.draft,
    required this.key,
  });

  final String vendorId;
  final VendorPaymentDraft draft;

  /// One per user intent; reused when the same submit is retried.
  final IdempotencyKey key;
}

/// Records an actual payment to a vendor (`POST /vendors/{id}/payments`):
/// a vendor ledger debit plus a cashbook outflow, posted by the server.
///
/// Mirrors `VendorPaymentRequestValidator` (amount above zero, a known mode,
/// reference up to 200 and notes up to 1000 characters) so a bad request
/// fails without a call. Project-open and account checks stay on the server
/// (`PROJECT_CLOSED`, `NOT_FOUND`, `BUSINESS_RULE_VIOLATION`).
final class RecordVendorPayment
    implements UseCase<VendorPayment, RecordVendorPaymentParams> {
  const RecordVendorPayment(this._repository);

  static const amountMessage = "'Amount' must be greater than '0'.";
  static const modeMessage =
      "'Mode' has a range of values which does not "
      'include the chosen value.';
  static const referenceMessage =
      "The length of 'Reference' must be 200 characters or fewer.";
  static const notesMessage =
      "The length of 'Notes' must be 1000 characters or fewer.";

  final VendorsRepository _repository;

  @override
  FutureEither<VendorPayment> call(RecordVendorPaymentParams params) async {
    final draft = params.draft;
    final reference = draft.reference;
    final notes = draft.notes;
    final fields = <String, List<String>>{
      if (draft.amount <= Decimal.zero) 'amount': [amountMessage],
      if (draft.mode == PaymentMode.unknown) 'mode': [modeMessage],
      if (reference != null &&
          reference.length > VendorLimits.paymentReferenceMaxLength)
        'reference': [referenceMessage],
      if (notes != null && notes.length > VendorLimits.paymentNotesMaxLength)
        'notes': [notesMessage],
    };
    if (fields.isNotEmpty) {
      return Left(
        Failure.validation(
          message: 'One or more validation errors occurred.',
          fields: fields,
        ),
      );
    }
    return _repository.recordVendorPayment(
      params.vendorId,
      draft,
      params.key,
    );
  }
}
