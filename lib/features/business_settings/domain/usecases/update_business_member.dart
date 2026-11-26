import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

/// Changes a member's role or active state (`PUT /business/members/{userId}`,
/// Owner only). The last-active-Owner rule stays on the server.
final class UpdateBusinessMember
    implements UseCase<BusinessMember, MemberUpdate> {
  const UpdateBusinessMember(this._repository);

  final BusinessSettingsWriter _repository;

  @override
  FutureEither<BusinessMember> call(MemberUpdate params) async {
    if (params.role == UserRole.unknown) {
      return const Left(
        Failure.validation(
          message: 'Choose a role.',
          fields: {
            'role': ['Choose a role.'],
          },
        ),
      );
    }
    return _repository.updateMember(params);
  }
}
