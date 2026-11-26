import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

/// `GET /settlements/{settlementId}` (Owner, Admin). Takes the settlement
/// id.
final class GetSettlement implements UseCase<Settlement, String> {
  const GetSettlement(this._repository);

  final SettlementRepository _repository;

  @override
  FutureEither<Settlement> call(String params) => _repository.get(params);
}
