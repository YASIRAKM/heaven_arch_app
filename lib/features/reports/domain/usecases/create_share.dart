import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';
import 'package:heavens_architecture/features/reports/domain/rules/report_rules.dart';

/// Creates an expiring share link (`POST /shares`). Owner and Administrator
/// only.
///
/// Returns the API's validation failure without a request when a mirrored
/// rule fails; otherwise the repository result unchanged.
final class CreateShare implements UseCase<ShareLink, ShareRequest> {
  const CreateShare(this._repository);

  final ExportsRepository _repository;

  @override
  FutureEither<ShareLink> call(ShareRequest params) async {
    final invalid = ReportRules.shareRequest(params);
    if (invalid != null) return Left(invalid);
    return _repository.createShare(params);
  }
}
