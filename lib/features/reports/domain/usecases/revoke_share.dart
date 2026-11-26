import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';

/// Revokes a share link at once (`DELETE /shares/{shareId}`).
///
/// [call] takes the share id.
final class RevokeShare implements UseCase<void, String> {
  const RevokeShare(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<void> call(String params) => _repository.revokeShare(params);
}
