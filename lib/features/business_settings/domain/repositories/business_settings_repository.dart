import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';

/// Reads the business settings (any member) and its members (Owner and
/// Administrator) from `/business`.
abstract interface class BusinessSettingsReader {
  FutureEither<BusinessSettings> getSettings();

  /// Ordered by role, then name, as the server returns them.
  FutureEither<List<BusinessMember>> getMembers();
}

/// Owner-only writes on `/business`. Every one is audited on the server.
abstract interface class BusinessSettingsWriter {
  FutureEither<BusinessSettings> updateSettings(BusinessSettingsDraft draft);

  FutureEither<BusinessMember> addMember(NewMember member);

  FutureEither<BusinessMember> updateMember(MemberUpdate update);
}

/// The business settings feature's full repository.
abstract interface class BusinessSettingsRepository
    implements BusinessSettingsReader, BusinessSettingsWriter {}
