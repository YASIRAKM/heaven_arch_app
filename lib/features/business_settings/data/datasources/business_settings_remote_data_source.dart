import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/network/api_client.dart';
import 'package:heavens_architecture/core/network/api_envelope.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_member_model.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_request_models.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_settings_model.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';

/// Calls `/business` (`BusinessController.cs`). Throws `ServerException` or
/// `NetworkException`.
abstract interface class BusinessSettingsRemoteDataSource {
  Future<BusinessSettingsModel> getSettings();

  Future<BusinessSettingsModel> updateSettings(BusinessSettingsDraft draft);

  Future<List<BusinessMemberModel>> getMembers();

  Future<BusinessMemberModel> addMember(NewMember member);

  Future<BusinessMemberModel> updateMember(MemberUpdate update);
}

final class BusinessSettingsRemoteDataSourceImpl
    implements BusinessSettingsRemoteDataSource {
  const BusinessSettingsRemoteDataSourceImpl(this._client);

  static const _business = 'business';
  static const _members = '$_business/members';

  final ApiClient _client;

  @override
  Future<BusinessSettingsModel> getSettings() async {
    final body = await _client.get<Object>(_business);
    return unwrapObject(body, BusinessSettingsModel.fromJson);
  }

  @override
  Future<BusinessSettingsModel> updateSettings(
    BusinessSettingsDraft draft,
  ) async {
    final body = await _client.put<Object>(
      _business,
      data: BusinessRequestModels.settings(draft),
    );
    return unwrapObject(body, BusinessSettingsModel.fromJson);
  }

  @override
  Future<List<BusinessMemberModel>> getMembers() async {
    final body = await _client.get<Object>(_members);
    return unwrapList(body, BusinessMemberModel.fromJson);
  }

  @override
  Future<BusinessMemberModel> addMember(NewMember member) async {
    final body = await _client.post<Object>(
      _members,
      data: BusinessRequestModels.addMember(member),
    );
    return unwrapObject(body, BusinessMemberModel.fromJson);
  }

  @override
  Future<BusinessMemberModel> updateMember(MemberUpdate update) async {
    final body = await _client.put<Object>(
      '$_members/${Uri.encodeComponent(update.userId)}',
      data: BusinessRequestModels.updateMember(update),
    );
    return unwrapObject(body, BusinessMemberModel.fromJson);
  }
}
