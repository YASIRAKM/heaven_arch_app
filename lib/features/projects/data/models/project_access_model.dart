import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

/// Wire form of `AssignmentDto`.
final class ProjectAssignmentModel {
  const ProjectAssignmentModel(this._assignment);

  factory ProjectAssignmentModel.fromJson(Json json) => ProjectAssignmentModel(
    ProjectAssignment(
      userId: json.str('userId'),
      fullName: json.str('fullName'),
      email: json.str('email'),
      role: json.readEnum('role', MemberRole.values, MemberRole.unknown),
      assignedAtUtc: json.utc('assignedAtUtc'),
    ),
  );

  final ProjectAssignment _assignment;

  Json toJson() => {
    'userId': _assignment.userId,
    'fullName': _assignment.fullName,
    'email': _assignment.email,
    'role': enumToWire(_assignment.role),
    'assignedAtUtc': _assignment.assignedAtUtc.toUtc().toIso8601String(),
  };

  ProjectAssignment toEntity() => _assignment;
}

/// The fields of `MemberDto` the assignment picker needs.
final class BusinessMemberModel {
  const BusinessMemberModel(this._member);

  factory BusinessMemberModel.fromJson(Json json) => BusinessMemberModel(
    BusinessMember(
      userId: json.str('userId'),
      fullName: json.str('fullName'),
      email: json.str('email'),
      role: json.readEnum('role', MemberRole.values, MemberRole.unknown),
      isActive: json.boolean('isActive'),
    ),
  );

  final BusinessMember _member;

  Json toJson() => {
    'userId': _member.userId,
    'fullName': _member.fullName,
    'email': _member.email,
    'role': enumToWire(_member.role),
    'isActive': _member.isActive,
  };

  BusinessMember toEntity() => _member;
}

/// The fields of `ClientDto` the project form needs.
final class ClientOptionModel {
  const ClientOptionModel(this._client);

  factory ClientOptionModel.fromJson(Json json) => ClientOptionModel(
    ClientOption(
      id: json.str('id'),
      name: json.str('name'),
      place: json.strOrNull('place'),
      isArchived: json.boolean('isArchived'),
    ),
  );

  final ClientOption _client;

  Json toJson() => {
    'id': _client.id,
    'name': _client.name,
    'place': _client.place,
    'isArchived': _client.isArchived,
  };

  ClientOption toEntity() => _client;
}
