// Enums from the API's `Domain/Enums/Enums.cs` used by the cashbook. Each
// ends in `unknown` so a value added on the server later cannot crash this
// app version.

/// `CashAccountType`.
enum CashAccountType { cash, bank, upi, unknown }

/// `CashDirection`.
enum CashDirection { inflow, outflow, unknown }

/// `ReconciliationState`.
enum ReconciliationState { unreconciled, reconciled, unknown }

/// The `sourceType` strings the API writes on cashbook entries
/// (`LedgerSources` and `CashbookService.ManualSource` / `TransferSource`).
/// The DTO carries a free string, so unknown values are kept as they come.
abstract final class CashSourceTypes {
  static const manualEntry = 'ManualCashEntry';
  static const transfer = 'CashTransfer';
  static const clientAdvance = 'ClientAdvance';
  static const vendorPayment = 'VendorPayment';
  static const payrollPayment = 'PayrollPayment';
  static const employeeAdvance = 'EmployeeAdvance';
  static const vehicleTransaction = 'VehicleTransaction';
  static const assetOrExpense = 'AssetOrExpense';
}
