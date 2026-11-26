import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

/// `GET /projects/{projectId}/settlements` (Owner, Admin): every saved
/// snapshot of the project. Takes the project id.
final class GetProjectSettlements implements UseCase<List<Settlement>, String> {
  const GetProjectSettlements(this._repository);

  final SettlementRepository _repository;

  @override
  FutureEither<List<Settlement>> call(String params) =>
      _repository.listForProject(params);
}
