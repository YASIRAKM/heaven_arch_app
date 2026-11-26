import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';

/// Downloads a stored file and saves it on the device (`GET /files/{fileId}`
/// with the member's bearer token). `Right(null)` means the user cancelled.
final class SaveFile implements UseCase<Uri?, String> {
  const SaveFile(this._repository);

  final FileTransfer _repository;

  @override
  FutureEither<Uri?> call(String params) => _repository.saveFile(params);
}
