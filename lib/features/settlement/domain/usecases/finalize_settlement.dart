import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

/// Input for [FinalizeSettlement]. [key] is created once per intent.
@immutable
final class FinalizeSettlementParams {
  const FinalizeSettlementParams({
    required this.settlementId,
    required this.key,
  });

  final String settlementId;
  final IdempotencyKey key;

  @override
  bool operator ==(Object other) =>
      other is FinalizeSettlementParams &&
      other.settlementId == settlementId &&
      other.key == key;

  @override
  int get hashCode => Object.hash(settlementId, key);
}

/// `POST /settlements/{settlementId}/finalize` (Owner, Admin; idempotent
/// by key and by state). Only a draft finalizes (`INVALID_STATE`
/// otherwise); a closed project answers `PROJECT_CLOSED`. Closes the
/// project.
final class FinalizeSettlement
    implements UseCase<Settlement, FinalizeSettlementParams> {
  const FinalizeSettlement(this._repository);

  final SettlementRepository _repository;

  @override
  FutureEither<Settlement> call(FinalizeSettlementParams params) =>
      _repository.finalize(settlementId: params.settlementId, key: params.key);
}
