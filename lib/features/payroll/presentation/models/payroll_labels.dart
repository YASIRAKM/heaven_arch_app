import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Display text and tone for payroll values. Tones come from exhaustive
/// switches on the enums, never from matching text (`react-to-flutter.md`).
extension PayrollRunStatusLabel on PayrollRunStatus {
  String get label => switch (this) {
    PayrollRunStatus.draft => 'Draft',
    PayrollRunStatus.approved => 'Approved · unpaid',
    PayrollRunStatus.paid => 'Paid',
    PayrollRunStatus.cancelled => 'Cancelled',
    PayrollRunStatus.unknown => 'Unknown status',
  };

  StatusTone get tone => switch (this) {
    PayrollRunStatus.draft => StatusTone.warning,
    PayrollRunStatus.approved => StatusTone.info,
    PayrollRunStatus.paid => StatusTone.success,
    PayrollRunStatus.cancelled => StatusTone.neutral,
    PayrollRunStatus.unknown => StatusTone.neutral,
  };
}

extension PayrollPaymentStatusLabel on PayrollPaymentStatus {
  String get label => switch (this) {
    PayrollPaymentStatus.pending => 'Pending',
    PayrollPaymentStatus.paid => 'Paid',
    PayrollPaymentStatus.cancelled => 'Cancelled',
    PayrollPaymentStatus.unknown => 'Unknown status',
  };

  StatusTone get tone => switch (this) {
    PayrollPaymentStatus.pending => StatusTone.warning,
    PayrollPaymentStatus.paid => StatusTone.success,
    PayrollPaymentStatus.cancelled => StatusTone.neutral,
    PayrollPaymentStatus.unknown => StatusTone.neutral,
  };
}

extension PayrollPaymentModeLabel on PayrollPaymentMode {
  String get label => switch (this) {
    PayrollPaymentMode.cash => 'Cash',
    PayrollPaymentMode.bank => 'Bank transfer',
    PayrollPaymentMode.upi => 'UPI',
    PayrollPaymentMode.cheque => 'Cheque',
    PayrollPaymentMode.unknown => 'Other',
  };
}

extension PayrollWageTypeLabel on PayrollWageType {
  String get label => switch (this) {
    PayrollWageType.daily => 'Daily wage',
    PayrollWageType.monthly => 'Monthly salary',
    PayrollWageType.unknown => 'Other wage basis',
  };
}

extension PayrollWeekDayLabel on PayrollWeekDay {
  String get label => switch (this) {
    PayrollWeekDay.sunday => 'Sunday',
    PayrollWeekDay.monday => 'Monday',
    PayrollWeekDay.tuesday => 'Tuesday',
    PayrollWeekDay.wednesday => 'Wednesday',
    PayrollWeekDay.thursday => 'Thursday',
    PayrollWeekDay.friday => 'Friday',
    PayrollWeekDay.saturday => 'Saturday',
    PayrollWeekDay.unknown => 'an unrecognised day',
  };
}

/// Formatting helpers for payroll quantities.
abstract final class PayrollFormat {
  /// Inclusive week: `06 Feb 2023 – 12 Feb 2023`.
  static String week(DateTime start, DateTime end) =>
      '${formatDate(start)} – ${formatDate(end)}';

  /// Attendance units as the server sent them (`2.5`).
  static String units(Decimal units) => units.toString();

  /// `2 h · 1 shift`, or `—` with no overtime.
  static String overtime(Decimal hours, Decimal shifts) {
    final parts = [
      if (hours != Decimal.zero) '$hours h',
      if (shifts != Decimal.zero)
        '$shifts ${shifts == Decimal.one ? 'shift' : 'shifts'}',
    ];
    return parts.isEmpty ? '—' : parts.join(' · ');
  }
}

extension PayrollExportStatusLabel on PayrollExportStatus {
  String get label => switch (this) {
    PayrollExportStatus.queued => 'Queued',
    PayrollExportStatus.running => 'Running',
    PayrollExportStatus.completed => 'Ready',
    PayrollExportStatus.failed => 'Failed',
    PayrollExportStatus.expired => 'Expired',
    PayrollExportStatus.unknown => 'Unknown status',
  };

  StatusTone get tone => switch (this) {
    PayrollExportStatus.completed => StatusTone.success,
    PayrollExportStatus.failed => StatusTone.danger,
    PayrollExportStatus.queued ||
    PayrollExportStatus.running => StatusTone.info,
    PayrollExportStatus.expired ||
    PayrollExportStatus.unknown => StatusTone.neutral,
  };
}

/// A file size for display, or "Not available" when the server sent none.
String formatPayrollFileSize(int? bytes) {
  if (bytes == null) return 'Not available';
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
  return '${(kb / 1024).toStringAsFixed(1)} MB';
}

/// Makes a server-relative signed link (`/api/v1/files/...?token=...`)
/// absolute against [apiBaseUrl] so it can be copied and opened outside the
/// app. An absolute link is returned unchanged.
String resolvePayrollApiLink(String apiBaseUrl, String link) {
  final parsed = Uri.tryParse(link);
  if (parsed == null || parsed.hasScheme) return link;
  final base = Uri.tryParse(apiBaseUrl);
  if (base == null || !base.hasScheme) return link;
  return base.resolveUri(parsed).toString();
}
