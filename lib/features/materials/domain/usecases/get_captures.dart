import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';

/// Lists captures, newest first (Owner, Administrator, Site Supervisor).
final class GetCaptures implements UseCase<Paged<Capture>, CaptureQuery> {
  const GetCaptures(this.repository);

  final CaptureRepository repository;

  @override
  FutureEither<Paged<Capture>> call(CaptureQuery params) =>
      repository.getCaptures(params);
}
