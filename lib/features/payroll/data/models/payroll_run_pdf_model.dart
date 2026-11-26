import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';

part 'payroll_run_pdf_model.freezed.dart';
part 'payroll_run_pdf_model.g.dart';

/// The fields of `ExportJobDto` the payroll PDF action reads.
@freezed
abstract class PayrollRunPdfModel with _$PayrollRunPdfModel {
  const factory PayrollRunPdfModel({
    required String id,
    required String status,
    @UtcDateTimeConverter() required DateTime expiresAtUtc,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    String? fileName,
    int? sizeBytes,
    String? downloadUrl,
    String? error,
  }) = _PayrollRunPdfModel;

  const PayrollRunPdfModel._();

  factory PayrollRunPdfModel.fromJson(Map<String, dynamic> json) =>
      _$PayrollRunPdfModelFromJson(json);

  /// The `ExportRequest` body for one run's PDF. Every key is sent, as the
  /// reports feature does, so the server never sees a partial record.
  static Map<String, dynamic> requestJson(String runId) => {
    'reportType': 'PayrollRun',
    'format': 'Pdf',
    'from': null,
    'to': null,
    'projectId': null,
    'vendorId': null,
    'employeeId': null,
    'vehicleId': null,
    'accountId': null,
    'quotationId': null,
    'settlementId': null,
    'payrollRunId': runId,
    'includeAttachments': false,
  };

  PayrollRunPdf toEntity() => PayrollRunPdf(
    exportId: id,
    status: PayrollWire.exportStatus(status),
    expiresAtUtc: expiresAtUtc,
    createdAtUtc: createdAtUtc,
    fileName: fileName,
    sizeBytes: sizeBytes,
    downloadUrl: downloadUrl,
    error: error,
  );
}
