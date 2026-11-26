/// Payroll enums, mirroring `Domain/Enums/Enums.cs` in the API. Each has an
/// `unknown` value so a new server value cannot crash an older app.
library;

/// A payroll run's state: Draft → Approved → Paid, or Cancelled.
enum PayrollRunStatus { draft, approved, paid, cancelled, unknown }

/// One employee line's state: Pending → Paid, or Cancelled.
enum PayrollPaymentStatus { pending, paid, cancelled, unknown }

/// The wage basis snapshotted on a payment (`WageType`).
enum PayrollWageType { daily, monthly, unknown }

/// How a payroll payment was paid (`PaymentMode`). `unknown` is never sent.
enum PayrollPaymentMode { cash, bank, upi, cheque, unknown }

/// The business's first day of the payroll week, as C# `DayOfWeek`.
///
/// Declared Sunday first so `index` matches `DayOfWeek` (Sunday = 0), which
/// the week-boundary preview relies on. `unknown` resolves no week.
enum PayrollWeekDay {
  sunday,
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  unknown,
}

/// The state of a payroll PDF export job (`ExportStatus`). `POST /exports`
/// generates inline, so a fresh answer is completed or failed.
enum PayrollExportStatus {
  queued,
  running,
  completed,
  failed,
  expired,
  unknown,
}
