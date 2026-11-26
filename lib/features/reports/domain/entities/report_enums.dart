// Enums carried by the report and export payloads (`Domain/Enums/Enums.cs`).
// Each has an `unknown` member so a value added on the server cannot crash an
// older app. The wire form is PascalCase; the data layer maps it.

/// Project status as shown on a project statement.
enum ReportProjectStatus { planned, active, onHold, closed, unknown }

/// Credit or debit on a project or vendor ledger.
enum LedgerDirection { credit, debit, unknown }

/// Why a project ledger entry exists.
enum ProjectLedgerKind {
  quotationApproved,
  clientAdvance,
  materialCost,
  materialReturn,
  laborAllocation,
  siteExpense,
  vehicleCost,
  adjustment,
  reversal,
  unknown,
}

/// Why a vendor ledger entry exists.
enum VendorLedgerKind {
  openingBalance,
  billPosted,
  returned,
  payment,
  adjustment,
  reversal,
  unknown,
}

/// Cash, bank or UPI account.
enum CashAccountType { cash, bank, upi, unknown }

/// Money into or out of a cash account.
enum CashDirection { inflow, outflow, unknown }

/// Whether a cash entry was matched against a bank statement.
enum ReconciliationState { unreconciled, reconciled, unknown }

/// Status of a material bill listed on a vendor statement.
enum ReportBillStatus { draft, reviewed, posted, voided, unknown }

/// File format of an export.
enum ExportFormat { pdf, xlsx, csv, unknown }

/// Lifecycle of an export job.
enum ExportStatus { queued, running, completed, failed, expired, unknown }

/// The whitelisted reports and documents the API can export.
enum ExportReportType {
  dashboard,
  projectStatement,
  vendorStatement,
  payroll,
  vehicles,
  cashbook,
  profitLoss,
  quotation,
  settlement,
  payrollRun,
  unknown,
}
