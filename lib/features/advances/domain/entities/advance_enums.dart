// Enums from the API's `Domain/Enums/Enums.cs` used by the advances flows.
// Each ends in `unknown` so a new server value cannot crash this version.

/// `PaymentMode` of a client receipt.
enum PaymentMode { cash, bank, upi, cheque, unknown }

/// `RecordStatus` of a client advance. A voided advance has been reversed.
enum RecordStatus { active, voided, unknown }

/// `AdvanceStatus` of an employee salary advance: open until payroll
/// recovers it, or cancelled (reversed) while still open.
enum AdvanceStatus { open, recovered, cancelled, unknown }

/// `CashAccountType`.
enum CashAccountType { cash, bank, upi, unknown }

/// `ProjectStatus` of the project a receipt is recorded against.
enum AdvanceProjectStatus { planned, active, onHold, closed, unknown }
