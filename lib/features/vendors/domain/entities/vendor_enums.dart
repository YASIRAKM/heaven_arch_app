/// Direction of a vendor ledger entry. Credit increases what is owed; debit
/// decreases it (`LedgerDirection` in the API).
enum LedgerDirection { credit, debit, unknown }

/// What a vendor ledger entry records (`VendorLedgerKind` in the API).
enum VendorLedgerKind {
  openingBalance,
  billPosted,

  /// Goods returned after posting. The API calls it `Return`, a Dart keyword.
  goodsReturn,
  payment,
  adjustment,
  reversal,
  unknown,
}

/// How a vendor was paid (`PaymentMode` in the API).
enum PaymentMode { cash, bank, upi, cheque, unknown }

/// Whether a payment stands or was voided (`RecordStatus` in the API).
enum RecordStatus { active, voided, unknown }

/// Kind of cash account a payment is made from (`CashAccountType` in the
/// API).
enum CashAccountType { cash, bank, upi, unknown }
