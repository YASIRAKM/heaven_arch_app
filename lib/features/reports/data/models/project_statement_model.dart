import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/features/reports/data/models/report_meta_model.dart';
import 'package:heavens_architecture/features/reports/data/models/wire_enum.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';

part 'project_statement_model.freezed.dart';
part 'project_statement_model.g.dart';

/// Wire form of `ProjectStatementDto`.
@freezed
abstract class ProjectStatementModel with _$ProjectStatementModel {
  const factory ProjectStatementModel({
    required ReportMetaModel meta,
    required StatementProjectModel project,
    required ProjectLedgerModel ledger,
    required List<LedgerKindTotalModel> byKind,
  }) = _ProjectStatementModel;

  const ProjectStatementModel._();

  factory ProjectStatementModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectStatementModelFromJson(json);

  ProjectStatement toEntity() => ProjectStatement(
    meta: meta.toEntity(),
    project: project.toEntity(),
    ledger: ledger.toEntity(),
    byKind: [for (final total in byKind) total.toEntity()],
  );
}

/// The `ProjectDto` fields a statement needs; other keys are ignored.
@freezed
abstract class StatementProjectModel with _$StatementProjectModel {
  const factory StatementProjectModel({
    required String id,
    required String clientId,
    required String clientName,
    required String name,
    required String status,
    String? siteAddress,
    String? place,
    @NullableDateOnlyConverter() DateTime? startDate,
    @NullableDateOnlyConverter() DateTime? endDate,
  }) = _StatementProjectModel;

  const StatementProjectModel._();

  factory StatementProjectModel.fromJson(Map<String, dynamic> json) =>
      _$StatementProjectModelFromJson(json);

  StatementProject toEntity() => StatementProject(
    id: id,
    clientId: clientId,
    clientName: clientName,
    name: name,
    status: WireEnum.parse(
      ReportProjectStatus.values,
      status,
      ReportProjectStatus.unknown,
    ),
    siteAddress: siteAddress,
    place: place,
    startDate: startDate,
    endDate: endDate,
  );
}

/// Wire form of `ProjectLedgerDto`.
@freezed
abstract class ProjectLedgerModel with _$ProjectLedgerModel {
  const factory ProjectLedgerModel({
    required String projectId,
    required String projectName,
    @DecimalConverter() required Decimal opening,
    @DecimalConverter() required Decimal credits,
    @DecimalConverter() required Decimal debits,
    @DecimalConverter() required Decimal closing,
    required String signConvention,
    required List<ProjectLedgerEntryModel> entries,
    @NullableDateOnlyConverter() DateTime? from,
    @NullableDateOnlyConverter() DateTime? to,
  }) = _ProjectLedgerModel;

  const ProjectLedgerModel._();

  factory ProjectLedgerModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectLedgerModelFromJson(json);

  ProjectLedger toEntity() => ProjectLedger(
    projectId: projectId,
    projectName: projectName,
    opening: opening,
    credits: credits,
    debits: debits,
    closing: closing,
    signConvention: signConvention,
    entries: [for (final entry in entries) entry.toEntity()],
    from: from,
    to: to,
  );
}

/// Wire form of `ProjectLedgerEntryDto`.
@freezed
abstract class ProjectLedgerEntryModel with _$ProjectLedgerEntryModel {
  const factory ProjectLedgerEntryModel({
    required String id,
    @DateOnlyConverter() required DateTime entryDate,
    required String direction,
    required String kind,
    @DecimalConverter() required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required bool isReversed,
    @DecimalConverter() required Decimal runningBalance,
    String? reversesEntryId,
  }) = _ProjectLedgerEntryModel;

  const ProjectLedgerEntryModel._();

  factory ProjectLedgerEntryModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectLedgerEntryModelFromJson(json);

  ProjectLedgerEntry toEntity() => ProjectLedgerEntry(
    id: id,
    entryDate: entryDate,
    direction: WireEnum.parse(
      LedgerDirection.values,
      direction,
      LedgerDirection.unknown,
    ),
    kind: WireEnum.parse(
      ProjectLedgerKind.values,
      kind,
      ProjectLedgerKind.unknown,
    ),
    amount: amount,
    description: description,
    sourceType: sourceType,
    sourceId: sourceId,
    isReversed: isReversed,
    runningBalance: runningBalance,
    reversesEntryId: reversesEntryId,
  );
}

/// Wire form of `KindTotal`.
@freezed
abstract class LedgerKindTotalModel with _$LedgerKindTotalModel {
  const factory LedgerKindTotalModel({
    required String kind,
    @DecimalConverter() required Decimal credits,
    @DecimalConverter() required Decimal debits,
    required int count,
  }) = _LedgerKindTotalModel;

  const LedgerKindTotalModel._();

  factory LedgerKindTotalModel.fromJson(Map<String, dynamic> json) =>
      _$LedgerKindTotalModelFromJson(json);

  LedgerKindTotal toEntity() => LedgerKindTotal(
    kind: kind,
    credits: credits,
    debits: debits,
    count: count,
  );
}
