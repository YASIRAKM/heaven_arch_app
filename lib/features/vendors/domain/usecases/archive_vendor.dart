import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

/// Archives a vendor; its statement and payments are kept.
final class ArchiveVendor implements UseCase<Unit, String> {
  const ArchiveVendor(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<Unit> call(String params) => _repository.archiveVendor(params);
}
