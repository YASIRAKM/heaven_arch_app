import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/data/models/user_role_model.dart';
import 'package:heavens_architecture/features/auth/domain/entities/membership.dart';

part 'membership_model.freezed.dart';
part 'membership_model.g.dart';

/// Wire shape of `MembershipDto`.
@freezed
abstract class MembershipModel with _$MembershipModel {
  const factory MembershipModel({
    required String businessId,
    required String businessName,
    @JsonKey(unknownEnumValue: UserRoleModel.unknown)
    required UserRoleModel role,
    required bool isDefault,
  }) = _MembershipModel;

  const MembershipModel._();

  factory MembershipModel.fromJson(Json json) =>
      _$MembershipModelFromJson(json);

  Membership toEntity() => Membership(
    businessId: businessId,
    businessName: businessName,
    role: role.toEntity(),
    isDefault: isDefault,
  );
}
