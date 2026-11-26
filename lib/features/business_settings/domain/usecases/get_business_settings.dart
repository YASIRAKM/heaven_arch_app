import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

/// Reads the business profile, payroll rules and numbering (`GET /business`).
final class GetBusinessSettings implements UseCase<BusinessSettings, NoParams> {
  const GetBusinessSettings(this._repository);

  final BusinessSettingsReader _repository;

  @override
  FutureEither<BusinessSettings> call(NoParams params) =>
      _repository.getSettings();
}
