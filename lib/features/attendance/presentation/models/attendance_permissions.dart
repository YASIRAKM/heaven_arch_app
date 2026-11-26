import 'package:heavens_architecture/core/session/user_role.dart';

/// What the signed-in role may try in the attendance module, from the
/// `Access` column of `endpoints.md`. Usability only: the API enforces. A
/// null role (no session) gets nothing, failing closed.
abstract final class AttendancePermissions {
  static bool _fullAccess(UserRole? role) =>
      role == UserRole.owner || role == UserRole.administrator;

  /// `POST`, `PUT /attendance`: Owner, Administrator, SiteSupervisor.
  static bool canRecord(UserRole? role) =>
      _fullAccess(role) || role == UserRole.siteSupervisor;

  /// `GET /employees/{id}`: Owner, Administrator, SiteSupervisor.
  static bool canOpenEmployee(UserRole? role) => canRecord(role);

  /// `/payroll/*`: Owner, Administrator.
  static bool canOpenPayroll(UserRole? role) => _fullAccess(role);

  /// `ProjectAccessService` refuses rows with no project unless the caller
  /// is an Owner or Administrator, so a Site Supervisor must pick one.
  static bool mustAllocateProject(UserRole? role) => !_fullAccess(role);

  static const recordDeniedReason =
      'Only an Owner, Administrator or Site Supervisor can record attendance.';
}
