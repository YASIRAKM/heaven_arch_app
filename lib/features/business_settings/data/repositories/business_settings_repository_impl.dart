import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/data/datasources/business_settings_remote_data_source.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';

final class BusinessSettingsRepositoryImpl
    implements BusinessSettingsRepository {
  const BusinessSettingsRepositoryImpl(this._remote);

  final BusinessSettingsRemoteDataSource _remote;

  @override
  FutureEither<BusinessSettings> getSettings() =>
      guard(() async => (await _remote.getSettings()).toEntity());

  @override
  FutureEither<BusinessSettings> updateSettings(BusinessSettingsDraft draft) =>
      guard(() async => (await _remote.updateSettings(draft)).toEntity());

  @override
  FutureEither<List<BusinessMember>> getMembers() => guard(
    () async => [for (final m in await _remote.getMembers()) m.toEntity()],
  );

  @override
  FutureEither<BusinessMember> addMember(NewMember member) =>
      guard(() async => (await _remote.addMember(member)).toEntity());

  @override
  FutureEither<BusinessMember> updateMember(MemberUpdate update) =>
      guard(() async => (await _remote.updateMember(update)).toEntity());
}
