import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project_ledger.freezed.dart';

/// `GET /projects/{id}/ledger` (`ProjectLedgerDto`). Append-only; corrections
/// are reversal entries. Every figure, including each entry's
/// [ProjectLedgerEntry.runningBalance], comes from the server.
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

/// `ProjectLedgerEntryDto`.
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
