import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/business_settings_rules.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

/// Saves the business settings (`PUT /business`, Owner only).
///
/// Mirrors the server's field rules first, so an invalid draft never
/// reaches the API; the server's answer still decides.
final class UpdateBusinessSettings
    implements UseCase<BusinessSettings, BusinessSettingsDraft> {
  const UpdateBusinessSettings(this._repository);

  final BusinessSettingsWriter _repository;

  @override
  FutureEither<BusinessSettings> call(BusinessSettingsDraft params) async {
    final invalid = BusinessSettingsRules.checkSettings(params);
    if (invalid != null) return Left(invalid);
    return _repository.updateSettings(params);
  }
}
