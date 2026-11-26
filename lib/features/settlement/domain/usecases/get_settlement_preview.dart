import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

/// `GET /projects/{projectId}/settlement-preview` (Owner, Admin): the live
/// calculation from the project ledger. Nothing is saved; `id` is null.
/// Takes the project id.
final class GetSettlementPreview implements UseCase<Settlement, String> {
  const GetSettlementPreview(this._repository);

  final SettlementRepository _repository;

  @override
  FutureEither<Settlement> call(String params) =>
      _repository.getPreview(params);
}
