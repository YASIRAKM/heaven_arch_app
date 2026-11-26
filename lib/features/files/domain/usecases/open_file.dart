import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';

/// Opens a stored file outside the app through a freshly signed link, which
/// works without a bearer token for 30 minutes (`endpoints.md` section 5).
final class OpenFile implements UseCase<void, String> {
  const OpenFile(this._repository);

  final FileTransfer _repository;

  @override
  FutureEither<void> call(String params) => _repository.openFile(params);
}
