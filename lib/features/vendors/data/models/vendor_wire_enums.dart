import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';

// The API sends enums as PascalCase strings. Models keep the raw string and
// these mappers turn it into the domain enum, so a value this app version does
// not know becomes `unknown` instead of failing the whole response.

LedgerDirection ledgerDirectionFromWire(String? value) => switch (value) {
  'Credit' => LedgerDirection.credit,
  'Debit' => LedgerDirection.debit,
  _ => LedgerDirection.unknown,
};

VendorLedgerKind vendorLedgerKindFromWire(String? value) => switch (value) {
  'OpeningBalance' => VendorLedgerKind.openingBalance,
  'BillPosted' => VendorLedgerKind.billPosted,
  'Return' => VendorLedgerKind.goodsReturn,
  'Payment' => VendorLedgerKind.payment,
  'Adjustment' => VendorLedgerKind.adjustment,
  'Reversal' => VendorLedgerKind.reversal,
  _ => VendorLedgerKind.unknown,
};

PaymentMode paymentModeFromWire(String? value) => switch (value) {
  'Cash' => PaymentMode.cash,
  'Bank' => PaymentMode.bank,
  'Upi' => PaymentMode.upi,
  'Cheque' => PaymentMode.cheque,
  _ => PaymentMode.unknown,
};

RecordStatus recordStatusFromWire(String? value) => switch (value) {
  'Active' => RecordStatus.active,
  'Voided' => RecordStatus.voided,
  _ => RecordStatus.unknown,
};

/// The API's name for [mode]. [PaymentMode.unknown] is never sent: the use
/// case rejects it first.
String paymentModeToWire(PaymentMode mode) => switch (mode) {
  PaymentMode.cash => 'Cash',
  PaymentMode.bank => 'Bank',
  PaymentMode.upi => 'Upi',
  PaymentMode.cheque => 'Cheque',
  PaymentMode.unknown => throw ArgumentError.value(mode, 'mode'),
};

CashAccountType cashAccountTypeFromWire(String? value) => switch (value) {
  'Cash' => CashAccountType.cash,
  'Bank' => CashAccountType.bank,
  'Upi' => CashAccountType.upi,
  _ => CashAccountType.unknown,
};
