import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project_access.freezed.dart';

/// A member who can see an assigned project (`AssignmentDto`). Owners and
/// Administrators see every project; assignments matter for Site
/// Supervisors and Viewers.
@freezed
abstract class ProjectAssignment with _$ProjectAssignment {
  const factory ProjectAssignment({
    required String userId,
    required String fullName,
    required String email,
    required MemberRole role,
    required DateTime assignedAtUtc,
  }) = _ProjectAssignment;
}

/// A member of the business (`MemberDto` from `GET /business/members`), used
/// to pick who to assign.
@freezed
abstract class BusinessMember with _$BusinessMember {
  const factory BusinessMember({
    required String userId,
    required String fullName,
    required String email,
    required MemberRole role,
    required bool isActive,
  }) = _BusinessMember;
}

/// A client a project can be created under (`ClientDto`, reduced).
@freezed
abstract class ClientOption with _$ClientOption {
  const factory ClientOption({
    required String id,
    required String name,
    required bool isArchived,
    String? place,
  }) = _ClientOption;
}
