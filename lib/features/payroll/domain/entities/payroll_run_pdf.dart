import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';

part 'payroll_run_pdf.freezed.dart';

/// A payroll run PDF created through `POST /exports`. A local, minimal view of
/// `ExportJobDto`, so payroll does not depend on the reports data layer.
///
/// [downloadUrl] is a signed link, relative to the API host, that works
/// without a bearer token and expires 30 minutes after it is issued. It is
/// shown once and never stored.
@freezed
abstract class PayrollRunPdf with _$PayrollRunPdf {
  const factory PayrollRunPdf({
    required String exportId,
    required PayrollExportStatus status,
    required DateTime expiresAtUtc,
    required DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  }) = _PayrollRunPdf;
}
