import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/models/business_summary_model.dart';
import 'package:heavens_architecture/features/auth/data/models/membership_model.dart';
import 'package:heavens_architecture/features/auth/data/models/user_role_model.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';

part 'me_response_model.freezed.dart';
part 'me_response_model.g.dart';

/// Wire shape of `MeResponse` (`GET auth/me`).
@freezed
abstract class MeResponseModel with _$MeResponseModel {
  const factory MeResponseModel({
    required String id,
    required String fullName,
    required String email,
    required String? phone,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown)
    required UserRoleModel role,
    required BusinessSummaryModel business,
    required List<MembershipModel> memberships,
  }) = _MeResponseModel;

  const MeResponseModel._();

  factory MeResponseModel.fromJson(Json json) =>
      _$MeResponseModelFromJson(json);

  Account toEntity() => Account(
    id: id,
    fullName: fullName,
    email: email,
    phone: phone,
    role: role.toEntity(),
    business: business.toEntity(),
    memberships: [for (final m in memberships) m.toEntity()],
  );
}
