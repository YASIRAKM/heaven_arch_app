import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';

const openingBalanceMessage =
    "'Opening Balance' must be between 0 and 1000000000.";

/// The `OpeningBalance` rule of `VendorRequestValidator`
/// (`InclusiveBetween(0, 1_000_000_000)`), shared by create and update.
/// Null when the draft passes. Other fields are checked by the form and the
/// server.
Failure? openingBalanceViolation(VendorDraft draft) {
  final balance = draft.openingBalance;
  if (balance >= Decimal.zero && balance <= VendorLimits.maxOpeningBalance) {
    return null;
  }
  return const Failure.validation(
    message: 'One or more validation errors occurred.',
    fields: {
      'openingBalance': [openingBalanceMessage],
    },
  );
}
