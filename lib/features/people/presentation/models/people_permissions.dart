import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may try in the people module, from the `Access`
/// column of `endpoints.md` (`/employees`). Usability only: the API enforces.
/// A null role (no session) gets nothing, failing closed.
abstract final class PeoplePermissions {
  /// `POST`, `PUT`, `DELETE /employees`: Owner, Administrator.
  static bool canManage(UserRole? role) =>
      role == UserRole.owner || role == UserRole.administrator;

  /// `GET /attendance`: Owner, Administrator, SiteSupervisor.
  static bool canOpenAttendance(UserRole? role) =>
      canManage(role) || role == UserRole.siteSupervisor;

  /// `/payroll/*`: Owner, Administrator.
  static bool canOpenPayroll(UserRole? role) => canManage(role);

  static const manageDeniedReason =
      'Only an Owner or Administrator can add or change employees.';
}
