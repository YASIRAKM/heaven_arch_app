import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';

part 'equipment_params.freezed.dart';

/// `GET /assets-and-expenses` query (`AssetExpenseListQuery`).
@freezed
abstract class AssetExpenseListQuery with _$AssetExpenseListQuery {
  const factory AssetExpenseListQuery({
    @Default(PageRequest()) PageRequest page,
    AssetExpenseKind? kind,
    ExpenseStatus? status,
    String? category,
    String? projectId,
    DateTime? from,
    DateTime? to,
  }) = _AssetExpenseListQuery;
}

/// `AssetExpenseRequest`, for create and correction.
@freezed
abstract class AssetExpenseDraft with _$AssetExpenseDraft {
  const factory AssetExpenseDraft({
    required AssetExpenseKind kind,
    required String name,
    required String category,

    /// Date only, `DateTime.utc(y, m, d)`.
    required DateTime entryDate,
    required Decimal quantity,
    required Decimal amount,

    /// True: the amount leaves a cash or bank account. False: it is owed to
    /// [vendorId].
    @Default(true) bool paidFromCashAccount,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,

    /// Null lets the server use the default account.
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
  }) = _AssetExpenseDraft;
}

/// Creates a record. [idempotencyKey] is one per user intent.
@freezed
abstract class CreateAssetExpenseParams with _$CreateAssetExpenseParams {
  const factory CreateAssetExpenseParams({
    required AssetExpenseDraft draft,
    IdempotencyKey? idempotencyKey,
  }) = _CreateAssetExpenseParams;
}

/// Corrects a record: the server reverses its postings and posts again.
@freezed
abstract class CorrectAssetExpenseParams with _$CorrectAssetExpenseParams {
  const factory CorrectAssetExpenseParams({
    required String expenseId,
    required AssetExpenseDraft draft,
  }) = _CorrectAssetExpenseParams;
}

/// Voids a record with an audited reason.
@freezed
abstract class VoidAssetExpenseParams with _$VoidAssetExpenseParams {
  const factory VoidAssetExpenseParams({
    required String expenseId,
    String? reason,
  }) = _VoidAssetExpenseParams;
}
