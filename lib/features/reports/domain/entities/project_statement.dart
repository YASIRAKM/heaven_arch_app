import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';

part 'project_statement.freezed.dart';

/// A project's ledger over a period (`ProjectStatementDto`).
@freezed
abstract class ProjectStatement with _$ProjectStatement {
  const factory ProjectStatement({
    required ReportMeta meta,
    required StatementProject project,
    required ProjectLedger ledger,
    required List<LedgerKindTotal> byKind,
  }) = _ProjectStatement;
}

/// The project fields a statement shows (from `ProjectDto`).
@freezed
abstract class StatementProject with _$StatementProject {
  const factory StatementProject({
    required String id,
    required String clientId,
    required String clientName,
    required String name,
    required ReportProjectStatus status,
    String? siteAddress,
    String? place,
    DateTime? startDate,
    DateTime? endDate,
  }) = _StatementProject;
}

/// Opening, credits, debits, closing and entries (`ProjectLedgerDto`).
@freezed
abstract class ProjectLedger with _$ProjectLedger {
  const factory ProjectLedger({
    required String projectId,
    required String projectName,
    required Decimal opening,
    required Decimal credits,
    required Decimal debits,
    required Decimal closing,
    required String signConvention,
    required List<ProjectLedgerEntry> entries,
    DateTime? from,
    DateTime? to,
  }) = _ProjectLedger;
}

/// One project ledger entry with the server's running balance.
@freezed
abstract class ProjectLedgerEntry with _$ProjectLedgerEntry {
  const factory ProjectLedgerEntry({
    required String id,
    required DateTime entryDate,
    required LedgerDirection direction,
    required ProjectLedgerKind kind,
    required Decimal amount,
    required String description,
    required String sourceType,
    required String sourceId,
    required bool isReversed,
    required Decimal runningBalance,
    String? reversesEntryId,
  }) = _ProjectLedgerEntry;
}

/// Credits, debits and entry count for one ledger kind (`KindTotal`). The
/// kind is server text, shown as sent.
@freezed
abstract class LedgerKindTotal with _$LedgerKindTotal {
  const factory LedgerKindTotal({
    required String kind,
    required Decimal credits,
    required Decimal debits,
    required int count,
  }) = _LedgerKindTotal;
}
