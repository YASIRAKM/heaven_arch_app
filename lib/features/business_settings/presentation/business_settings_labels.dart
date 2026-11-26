import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Role rules from the `Access` column of `endpoints.md` section 6.1. Hiding
/// a control is a usability aid; the API enforces access.
abstract final class BusinessSettingsAccess {
  /// `PUT /business`, `POST /business/members`,
  /// `PUT /business/members/{userId}`: Owner.
  static bool canEdit(UserRole? role) => role == UserRole.owner;

  /// `GET /business/members`: Owner and Administrator.
  static bool canReadMembers(UserRole? role) =>
      role == UserRole.owner || role == UserRole.administrator;
}

/// Roles an Owner can give, in the API's `UserRole` order.
const assignableRoles = <UserRole>[
  UserRole.owner,
  UserRole.administrator,
  UserRole.siteSupervisor,
  UserRole.viewer,
];

extension UserRoleLabel on UserRole {
  String get label => switch (this) {
    UserRole.owner => 'Owner',
    UserRole.administrator => 'Administrator',
    UserRole.siteSupervisor => 'Site supervisor',
    UserRole.viewer => 'Viewer',
    UserRole.unknown => 'Unknown role',
  };
}

extension WeekDayLabel on WeekDay {
  String get label => switch (this) {
    WeekDay.sunday => 'Sunday',
    WeekDay.monday => 'Monday',
    WeekDay.tuesday => 'Tuesday',
    WeekDay.wednesday => 'Wednesday',
    WeekDay.thursday => 'Thursday',
    WeekDay.friday => 'Friday',
    WeekDay.saturday => 'Saturday',
    WeekDay.unknown => 'Unknown',
  };
}

/// Active or inactive, with a tone and text (never colour alone).
(String, StatusTone) memberStatus({required bool isActive}) => isActive
    ? ('Active', StatusTone.success)
    : ('Inactive', StatusTone.neutral);

/// A setting number as typed, without trailing zeros (`26.0` → `26`).
String decimalText(Decimal value) => value.toString();
