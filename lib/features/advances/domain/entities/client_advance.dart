import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

part 'client_advance.freezed.dart';

/// Client cash received against a project (`ClientAdvanceDto`). Recording
/// one credits the project ledger and adds a cashbook inflow, in one server
/// transaction.
@freezed
abstract class ClientAdvance with _$ClientAdvance {
  const factory ClientAdvance({
    required String id,
    required String projectId,
    required DateTime receivedDate,
    required Decimal amount,
    required PaymentMode mode,
    required String cashAccountId,
    required RecordStatus status,
    required DateTime createdAtUtc,
    String? reference,
    String? notes,
  }) = _ClientAdvance;
}

/// The fields of a new client receipt (`ClientAdvanceRequest`). A null
/// [cashAccountId] lets the server use the business's default account.
@freezed
abstract class ClientAdvanceDraft with _$ClientAdvanceDraft {
  const factory ClientAdvanceDraft({
    required DateTime receivedDate,
    required Decimal amount,
    required PaymentMode mode,
    String? cashAccountId,
    String? reference,
    String? notes,
  }) = _ClientAdvanceDraft;
}
