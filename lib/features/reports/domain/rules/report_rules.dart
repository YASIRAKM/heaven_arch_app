import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';

/// The API's simple request checks, mirrored for fast feedback. The server
/// still decides; these only stop a request that it would certainly reject.
///
/// Field keys and messages are the API's own (`DateRange.Resolve`,
/// `ExportRequestValidator`, `ShareRequestValidator`), so a mirrored error
/// reads the same as the server's and lands on the same form field.
abstract final class ReportRules {
  /// `DateRange.Resolve`: at most this many days between `from` and `to`.
  static const int maxRangeDays = 366 * 3;

  /// `ExportLimits.MaxShareHours`.
  static const maxShareHours = 168;

  /// `ShareRequestValidator`: label length.
  static const maxShareLabelLength = 200;

  static const _message = 'One or more fields are invalid.';

  /// Null when [from] and [to] are acceptable. Only checks when both are
  /// given; a missing date takes the server's default.
  static ValidationFailure? period(DateTime? from, DateTime? to) {
    if (from == null || to == null) return null;
    final start = DateTime.utc(from.year, from.month, from.day);
    final end = DateTime.utc(to.year, to.month, to.day);
    if (start.isAfter(end)) {
      return _invalid('from', "'from' must be on or before 'to'.");
    }
    if (end.difference(start).inDays > maxRangeDays) {
      return _invalid('to', 'Date range cannot exceed three years.');
    }
    return null;
  }

  /// Null when [request] passes `ExportRequestValidator` and the period rule.
  static ValidationFailure? exportRequest(ExportRequest request) {
    final missing = switch (request.reportType) {
      ExportReportType.projectStatement when request.projectId == null => (
        'projectId',
        'projectId is required for a project statement.',
      ),
      ExportReportType.vendorStatement when request.vendorId == null => (
        'vendorId',
        'vendorId is required for a vendor statement.',
      ),
      ExportReportType.quotation when request.quotationId == null => (
        'quotationId',
        'quotationId is required.',
      ),
      ExportReportType.settlement when request.settlementId == null => (
        'settlementId',
        'settlementId is required.',
      ),
      ExportReportType.payrollRun when request.payrollRunId == null => (
        'payrollRunId',
        'payrollRunId is required.',
      ),
      _ => null,
    };
    if (missing != null) return _invalid(missing.$1, missing.$2);
    if (request.reportType == ExportReportType.unknown) {
      return _invalid('reportType', 'Choose a report to export.');
    }
    if (request.format == ExportFormat.unknown) {
      return _invalid('format', 'Choose a format.');
    }
    return period(request.from, request.to);
  }

  /// Null when [request] passes `ShareRequestValidator`.
  static ValidationFailure? shareRequest(ShareRequest request) {
    if ((request.exportId == null) == (request.attachmentId == null)) {
      return _invalid(
        'exportId',
        'Provide exactly one of exportId or attachmentId.',
      );
    }
    final hours = request.expiresInHours;
    if (hours != null && (hours < 1 || hours > maxShareHours)) {
      return _invalid(
        'expiresInHours',
        "'Expires In Hours' must be between 1 and $maxShareHours.",
      );
    }
    final label = request.label;
    if (label != null && label.length > maxShareLabelLength) {
      return _invalid(
        'label',
        "The length of 'Label' must be $maxShareLabelLength characters "
            'or fewer.',
      );
    }
    return null;
  }

  static ValidationFailure _invalid(String field, String message) =>
      ValidationFailure(
        message: _message,
        fields: {
          field: [message],
        },
      );
}
