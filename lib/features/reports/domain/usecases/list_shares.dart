import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';

/// Lists share links (`GET /shares`). Owner and Administrator only.
final class ListShares implements UseCase<List<ShareLink>, NoParams> {
  const ListShares(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<List<ShareLink>> call(NoParams params) =>
      _repository.listShares();
}
