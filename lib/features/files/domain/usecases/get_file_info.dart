import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';

/// Reads a stored file's name, type, size and owner
/// (`GET /files/{fileId}/info`).
final class GetFileInfo implements UseCase<FileInfo, String> {
  const GetFileInfo(this._repository);

  final FileInfoReader _repository;

  @override
  FutureEither<FileInfo> call(String params) => _repository.getFileInfo(params);
}
