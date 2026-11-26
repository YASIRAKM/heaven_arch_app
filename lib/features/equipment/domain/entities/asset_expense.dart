import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';

part 'asset_expense.freezed.dart';

/// An equipment item, overhead or site expense (`AssetExpenseDto`).
@freezed
abstract class AssetExpense with _$AssetExpense {
  const factory AssetExpense({
    required String id,
    required AssetExpenseKind kind,
    required String name,
    required String category,

    /// Date only, `DateTime.utc(y, m, d)`.
    required DateTime entryDate,

    /// Quantity, scale 3.
    required Decimal quantity,
    required Decimal amount,
    required ExpenseStatus status,
    required ExpenseSourceMode sourceMode,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? vendorId,
    String? vendorName,
    String? condition,
    String? attachmentId,
    String? projectId,
    String? vehicleId,

    /// Null when the amount is owed to a vendor instead of paid from an
    /// account (`AssetExpenseService.ApplyAndPostAsync`).
    String? cashAccountId,
    ExpensePaymentMode? mode,
    String? notes,
    DateTime? voidedAtUtc,
    String? voidReason,
  }) = _AssetExpense;

  const AssetExpense._();

  bool get isVoided => status == ExpenseStatus.voided;

  /// The DTO has no `paidFromCashAccount`; the service clears the account
  /// exactly when the amount is owed to a vendor instead.
  bool get paidFromCashAccount => cashAccountId != null;
}
