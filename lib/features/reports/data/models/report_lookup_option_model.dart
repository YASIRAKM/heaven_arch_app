import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';

part 'report_lookup_option_model.freezed.dart';
part 'report_lookup_option_model.g.dart';

/// A report filter choice read from another module's list endpoint. Each
/// list has its own DTO, so `fromRecord` picks the id, name and detail fields
/// per kind; any other field is ignored.
@freezed
abstract class ReportLookupOptionModel with _$ReportLookupOptionModel {
  const factory ReportLookupOptionModel({
    required String id,
    required String label,
    String? detail,
    @Default(false) bool isArchived,
  }) = _ReportLookupOptionModel;

  const ReportLookupOptionModel._();

  factory ReportLookupOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ReportLookupOptionModelFromJson(json);

  /// `ClientDto` (name, place), `ProjectDto` (name, clientName),
  /// `VendorDto` (name, category), `EmployeeDto` (fullName, role),
  /// `VehicleDto` (name, registrationNumber), `CashAccountDto` (name, type).
  /// `isArchived` is read where the DTO has it (clients, projects, vendors).
  factory ReportLookupOptionModel.fromRecord(ReportLookupKind kind, Json json) {
    final (labelKey, detailKey) = switch (kind) {
      ReportLookupKind.client => ('name', 'place'),
      ReportLookupKind.project => ('name', 'clientName'),
      ReportLookupKind.vendor => ('name', 'category'),
      ReportLookupKind.employee => ('fullName', 'role'),
      ReportLookupKind.vehicle => ('name', 'registrationNumber'),
      ReportLookupKind.account => ('name', 'type'),
    };
    final id = json['id'];
    final label = json[labelKey];
    final detail = json[detailKey];
    final archived = json['isArchived'];
    if (id is! String || label is! String) {
      throw const ServerException('Unexpected response from the server.');
    }
    return ReportLookupOptionModel(
      id: id,
      label: label,
      detail: detail is String && detail.trim().isNotEmpty ? detail : null,
      isArchived: archived is bool && archived,
    );
  }

  ReportLookupOption toEntity() => ReportLookupOption(
    id: id,
    label: label,
    detail: detail,
    isArchived: isArchived,
  );
}
