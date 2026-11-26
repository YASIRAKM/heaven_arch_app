import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

// Labels and status tones for the advances enums, as exhaustive switches.

/// The two advance flows. They have opposite cash directions and separate
/// balances, and are never netted against each other (UX §4.10).
enum AdvanceFlow {
  client('client', 'Client receipts'),
  employee('employee', 'Employee advances')
  ;

  const AdvanceFlow(this.slug, this.label);

  final String slug;
  final String label;

  static AdvanceFlow fromSlug(String? slug) =>
      slug == employee.slug ? employee : client;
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
    RecordStatus.active => 'Posted',
    RecordStatus.voided => 'Voided',
    RecordStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    RecordStatus.active => StatusTone.success,
    RecordStatus.voided => StatusTone.neutral,
    RecordStatus.unknown => StatusTone.neutral,
  };
}

extension AdvanceStatusLabel on AdvanceStatus {
  String get label => switch (this) {
    AdvanceStatus.open => 'Outstanding',
    AdvanceStatus.recovered => 'Recovered',
    AdvanceStatus.cancelled => 'Cancelled',
    AdvanceStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    AdvanceStatus.open => StatusTone.warning,
    AdvanceStatus.recovered => StatusTone.success,
    AdvanceStatus.cancelled => StatusTone.neutral,
    AdvanceStatus.unknown => StatusTone.neutral,
  };
}

/// Where payroll stands with an advance. An advance linked to a payroll
/// payment that is not yet paid is still `Open` on the server, so the link
/// alone does not mean recovered (`PayrollService` marks it `Recovered` only
/// when the payment is marked paid).
extension EmployeeAdvanceRecoveryLabel on EmployeeAdvance {
  /// Full wording, for the detail dialog.
  String get payrollRecovery => switch (status) {
    AdvanceStatus.recovered => 'Recovered in a paid payroll payment',
    AdvanceStatus.open when isInPendingPayroll =>
      'In a payroll payment that is not yet paid',
    AdvanceStatus.open => 'Not recovered yet',
    AdvanceStatus.cancelled => 'Not recovered: cancelled',
    AdvanceStatus.unknown => '—',
  };

  /// Short wording, for the records table.
  String get payrollRecoveryShort => switch (status) {
    AdvanceStatus.recovered => 'Recovered in payroll',
    AdvanceStatus.open when isInPendingPayroll => 'In unpaid payroll',
    AdvanceStatus.open ||
    AdvanceStatus.cancelled ||
    AdvanceStatus.unknown => '—',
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

extension AdvanceProjectStatusLabel on AdvanceProjectStatus {
  String get label => switch (this) {
    AdvanceProjectStatus.planned => 'Planned',
    AdvanceProjectStatus.active => 'Active',
    AdvanceProjectStatus.onHold => 'On hold',
    AdvanceProjectStatus.closed => 'Closed',
    AdvanceProjectStatus.unknown => 'Unknown',
  };
}
