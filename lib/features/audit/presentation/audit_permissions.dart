import 'package:heavens_architecture/core/session/user_role.dart';

/// `GET /audit` is `Owner, Admin` (`ManageOperations`) in `endpoints.md`
/// section 6.7. Unknown or missing roles are not refused here: the server
/// answers, and a 403 is shown as "not allowed". Hiding is a usability aid,
/// never enforcement.
bool isAuditRefused(UserRole? role) =>
    role == UserRole.siteSupervisor || role == UserRole.viewer;
