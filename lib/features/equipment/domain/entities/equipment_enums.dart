// Enums from `HeavenArchitecture.Domain/Enums/Enums.cs` used by
// `AssetExpenseDto`. Each has an `unknown` member so a value added on the
// server cannot crash the app.

/// `AssetExpenseKind`: equipment and tools, administration overhead, or a
/// project site cost.
enum AssetExpenseKind { asset, overhead, siteExpense, unknown }

/// `RecordStatus`: a voided record keeps its history with reversals.
enum ExpenseStatus { active, voided, unknown }

/// `PaymentMode`.
enum ExpensePaymentMode { cash, bank, upi, cheque, unknown }

/// `CaptureMode`: how the record was entered (typed, or confirmed from a
/// capture).
enum ExpenseSourceMode { manual, image, pdf, voice, unknown }
