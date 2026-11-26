import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';

/// Request bodies for `/business`, in the shape of the C# records
/// (`UpdateBusinessRequest`, `AddMemberRequest`, `UpdateMemberRequest`).
/// Nulls are sent, not omitted. Blank optional text becomes null.
abstract final class BusinessRequestModels {
  static Json settings(BusinessSettingsDraft d) => {
    'name': d.name.trim(),
    'currency': d.currency.trim().toUpperCase(),
    'timeZoneId': d.timeZoneId.trim(),
    'address': _optional(d.address),
    'phone': _optional(d.phone),
    'email': _optional(d.email),
    'weekStartsOn': enumToWire(d.weekStartsOn),
    'halfDayUnits': decimalToJson(d.halfDayUnits),
    'leaveUnits': decimalToJson(d.leaveUnits),
    'monthlyToDailyDivisor': decimalToJson(d.monthlyToDailyDivisor),
    'quotationNumberPrefix': d.quotationNumberPrefix.trim(),
    'settlementNumberPrefix': d.settlementNumberPrefix.trim(),
  };

  /// `password` is always null: the server then emails a temporary password
  /// to a new user (see `NewMember`).
  static Json addMember(NewMember m) => {
    'email': m.email.trim(),
    'fullName': m.fullName.trim(),
    'phone': _optional(m.phone),
    'password': null,
    'role': enumToWire(m.role),
  };

  static Json updateMember(MemberUpdate u) => {
    'role': enumToWire(u.role),
    'isActive': u.isActive,
  };

  static String? _optional(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
