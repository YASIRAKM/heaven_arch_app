// Enums from `HeavenArchitecture.Domain/Enums/Enums.cs`. Each has an
// `unknown` member so a value added on the server cannot crash the app.

/// `VehicleOwnership`.
enum VehicleOwnership { owned, leased, hired, unknown }

/// `VehicleStatus`.
enum VehicleStatus { active, inactive, sold, unknown }

/// `VehicleTransactionDirection`: income is a cashbook inflow, expense an
/// outflow (plus a project debit when allocated).
enum VehicleTransactionDirection { income, expense, unknown }

/// `VehicleTransactionCategory`. [income] is the only category allowed for
/// income entries, and the only one not allowed for expenses.
enum VehicleTransactionCategory {
  income,
  fuel,
  driverBata,
  maintenance,
  parts,
  insurance,
  permitFitness,
  toll,
  other,
  unknown,
}

/// `PaymentMode`.
enum PaymentMode { cash, bank, upi, cheque, unknown }

/// `RecordStatus`: voided records keep their history with reversals.
enum RecordStatus { active, voided, unknown }
