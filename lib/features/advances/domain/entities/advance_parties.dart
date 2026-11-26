import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

part 'advance_parties.freezed.dart';

// The parties and accounts the advances flows choose from. They are reduced
// views of other modules' records (projects, employees, cash accounts),
// kept local because the advances feature may not use another feature's
// data layer.

/// A project a client receipt can be recorded against (`ProjectDto`).
@freezed
abstract class AdvanceProject with _$AdvanceProject {
  const factory AdvanceProject({
    required String id,
    required String name,
    required String clientId,
    required String clientName,
    required AdvanceProjectStatus status,
  }) = _AdvanceProject;

  const AdvanceProject._();

  /// The server rejects receipts on a closed project (`PROJECT_CLOSED`).
  bool get isClosed => status == AdvanceProjectStatus.closed;
}

/// A project with its server balance (`GET /projects/{id}`):
/// [advancesReceived] is the sum of active client advances.
@freezed
abstract class AdvanceProjectSummary with _$AdvanceProjectSummary {
  const factory AdvanceProjectSummary({
    required AdvanceProject project,
    required Decimal advancesReceived,
    required Decimal balance,
  }) = _AdvanceProjectSummary;
}

/// An employee who can receive a salary advance (`EmployeeDto`).
/// [openAdvances] is the server's sum of open advances.
@freezed
abstract class AdvanceEmployee with _$AdvanceEmployee {
  const factory AdvanceEmployee({
    required String id,
    required String fullName,
    required bool isActive,
    required Decimal openAdvances,
    String? role,
  }) = _AdvanceEmployee;
}

/// A cash, bank or UPI account (`CashAccountDto`).
@freezed
abstract class CashAccountOption with _$CashAccountOption {
  const factory CashAccountOption({
    required String id,
    required String name,
    required CashAccountType type,
    required bool isDefault,
    required bool isActive,
  }) = _CashAccountOption;
}
