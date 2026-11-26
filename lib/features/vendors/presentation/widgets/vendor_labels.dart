import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Display text and tone for vendor enums. Exhaustive switches, so a new
/// enum value is a compile error here until it has a label.
extension VendorStatusLabel on Vendor {
  String get statusLabel => isArchived ? 'Archived' : 'Active';

  StatusTone get statusTone =>
      isArchived ? StatusTone.neutral : StatusTone.success;

  /// The best single way to reach the vendor, for the directory column.
  String? get contactLine {
    final parts = [
      contactPerson,
      phone ?? email,
    ].whereType<String>().where((p) => p.trim().isNotEmpty).toList();
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

extension VendorLedgerKindLabel on VendorLedgerKind {
  String get label => switch (this) {
    VendorLedgerKind.openingBalance => 'Opening balance',
    VendorLedgerKind.billPosted => 'Bill posted',
    VendorLedgerKind.goodsReturn => 'Return',
    VendorLedgerKind.payment => 'Payment',
    VendorLedgerKind.adjustment => 'Adjustment',
    VendorLedgerKind.reversal => 'Reversal',
    VendorLedgerKind.unknown => 'Other',
  };
}

extension PaymentModeLabel on PaymentMode {
  String get label => switch (this) {
    PaymentMode.cash => 'Cash',
    PaymentMode.bank => 'Bank transfer',
    PaymentMode.upi => 'UPI',
    PaymentMode.cheque => 'Cheque',
    PaymentMode.unknown => 'Other',
  };
}

extension RecordStatusLabel on RecordStatus {
  String get label => switch (this) {
    RecordStatus.active => 'Active',
    RecordStatus.voided => 'Voided',
    RecordStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    RecordStatus.active => StatusTone.success,
    RecordStatus.voided => StatusTone.danger,
    RecordStatus.unknown => StatusTone.neutral,
  };
}

extension CashAccountTypeLabel on CashAccountType {
  String get label => switch (this) {
    CashAccountType.cash => 'Cash',
    CashAccountType.bank => 'Bank',
    CashAccountType.upi => 'UPI',
    CashAccountType.unknown => 'Account',
  };
}
