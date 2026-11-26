import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

/// PascalCase wire values for the payroll enums.
///
/// Models read enum fields as strings and map them here, so the domain stays
/// free of JSON annotations and an unrecognised value becomes `unknown`
/// instead of failing the whole response.
abstract final class PayrollWire {
  static PayrollRunStatus runStatus(String? value) => switch (value) {
    'Draft' => PayrollRunStatus.draft,
    'Approved' => PayrollRunStatus.approved,
    'Paid' => PayrollRunStatus.paid,
    'Cancelled' => PayrollRunStatus.cancelled,
    _ => PayrollRunStatus.unknown,
  };

  /// The query value for a status filter. `unknown` has none.
  static String? runStatusToWire(PayrollRunStatus status) => switch (status) {
    PayrollRunStatus.draft => 'Draft',
    PayrollRunStatus.approved => 'Approved',
    PayrollRunStatus.paid => 'Paid',
    PayrollRunStatus.cancelled => 'Cancelled',
    PayrollRunStatus.unknown => null,
  };

  static PayrollPaymentStatus paymentStatus(String? value) => switch (value) {
    'Pending' => PayrollPaymentStatus.pending,
    'Paid' => PayrollPaymentStatus.paid,
    'Cancelled' => PayrollPaymentStatus.cancelled,
    _ => PayrollPaymentStatus.unknown,
  };

  static PayrollWageType wageType(String? value) => switch (value) {
    'Daily' => PayrollWageType.daily,
    'Monthly' => PayrollWageType.monthly,
    _ => PayrollWageType.unknown,
  };

  /// Null stays null (an unpaid payment has no mode).
  static PayrollPaymentMode? paymentMode(String? value) => switch (value) {
    null => null,
    'Cash' => PayrollPaymentMode.cash,
    'Bank' => PayrollPaymentMode.bank,
    'Upi' => PayrollPaymentMode.upi,
    'Cheque' => PayrollPaymentMode.cheque,
    _ => PayrollPaymentMode.unknown,
  };

  /// Throws [ArgumentError] for `unknown`, which must never be sent.
  static String paymentModeToWire(PayrollPaymentMode mode) => switch (mode) {
    PayrollPaymentMode.cash => 'Cash',
    PayrollPaymentMode.bank => 'Bank',
    PayrollPaymentMode.upi => 'Upi',
    PayrollPaymentMode.cheque => 'Cheque',
    PayrollPaymentMode.unknown => throw ArgumentError.value(
      mode,
      'mode',
      'An unknown payment mode cannot be sent',
    ),
  };

  static PayrollWeekDay weekDay(Object? value) => switch (value) {
    'Sunday' => PayrollWeekDay.sunday,
    'Monday' => PayrollWeekDay.monday,
    'Tuesday' => PayrollWeekDay.tuesday,
    'Wednesday' => PayrollWeekDay.wednesday,
    'Thursday' => PayrollWeekDay.thursday,
    'Friday' => PayrollWeekDay.friday,
    'Saturday' => PayrollWeekDay.saturday,
    _ => PayrollWeekDay.unknown,
  };

  static PayrollExportStatus exportStatus(String? value) => switch (value) {
    'Queued' => PayrollExportStatus.queued,
    'Running' => PayrollExportStatus.running,
    'Completed' => PayrollExportStatus.completed,
    'Failed' => PayrollExportStatus.failed,
    'Expired' => PayrollExportStatus.expired,
    _ => PayrollExportStatus.unknown,
  };
}
