import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/business_settings_rules.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

/// Adds a member (`POST /business/members`, Owner only). An existing user is
/// linked; a new user gets an emailed temporary password from the server.
/// A user who is already a member answers `DUPLICATE_RECORD`.
final class AddBusinessMember implements UseCase<BusinessMember, NewMember> {
  const AddBusinessMember(this._repository);

  final BusinessSettingsWriter _repository;

  @override
  FutureEither<BusinessMember> call(NewMember params) async {
    final invalid = BusinessSettingsRules.checkNewMember(params);
    if (invalid != null) return Left(invalid);
    return _repository.addMember(params);
  }
}
