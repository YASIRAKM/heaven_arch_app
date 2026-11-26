import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/wire_enum.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';

part 'export_request_model.freezed.dart';
part 'export_request_model.g.dart';

/// Wire form of `ExportRequest`: every key present, nulls kept, dates as
/// `yyyy-MM-dd` and enums as PascalCase, as in `api-examples.json`.
@freezed
abstract class ExportRequestModel with _$ExportRequestModel {
  const factory ExportRequestModel({
    required String reportType,
    required String format,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
    String? projectId,
    String? vendorId,
    String? employeeId,
    String? vehicleId,
    String? accountId,
    String? quotationId,
    String? settlementId,
    String? payrollRunId,
    @Default(false) bool includeAttachments,
  }) = _ExportRequestModel;

  factory ExportRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ExportRequestModelFromJson(json);

  factory ExportRequestModel.fromEntity(ExportRequest request) =>
      ExportRequestModel(
        reportType: WireEnum.wireName(request.reportType),
        format: WireEnum.wireName(request.format),
        from: request.from,
        to: request.to,
        projectId: request.projectId,
        vendorId: request.vendorId,
        employeeId: request.employeeId,
        vehicleId: request.vehicleId,
        accountId: request.accountId,
        quotationId: request.quotationId,
        settlementId: request.settlementId,
        payrollRunId: request.payrollRunId,
        includeAttachments: request.includeAttachments,
      );
}
