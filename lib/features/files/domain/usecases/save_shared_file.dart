import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';

/// Downloads a public share link's file (`GET /shared/{token}`) and saves it.
/// A revoked or expired share answers 404. `Right(null)` means cancelled.
final class SaveSharedFile implements UseCase<Uri?, String> {
  const SaveSharedFile(this._repository);

  final FileTransfer _repository;

  @override
  FutureEither<Uri?> call(String params) => _repository.saveSharedFile(params);
}
