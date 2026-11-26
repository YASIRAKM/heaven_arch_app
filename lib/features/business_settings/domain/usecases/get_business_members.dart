import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

/// Lists the business's members (`GET /business/members`, Owner and
/// Administrator).
final class GetBusinessMembers
    implements UseCase<List<BusinessMember>, NoParams> {
  const GetBusinessMembers(this._repository);

  final BusinessSettingsReader _repository;

  @override
  FutureEither<List<BusinessMember>> call(NoParams params) =>
      _repository.getMembers();
}
