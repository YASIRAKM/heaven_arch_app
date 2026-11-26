import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/data/models/project_access_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  test('ProjectAssignmentModel parses and round-trips an AssignmentDto', () {
    final model = ProjectAssignmentModel.fromJson(assignmentJson());

    expect(model.toEntity(), sampleAssignment());
    expect(
      ProjectAssignmentModel.fromJson(model.toJson()).toEntity(),
      sampleAssignment(),
    );
  });

  test('BusinessMemberModel parses the MemberDto fields it needs', () {
    final member = BusinessMemberModel.fromJson(memberJson()).toEntity();

    expect(member, sampleMember);
    expect(
      BusinessMemberModel.fromJson(
        BusinessMemberModel(member).toJson(),
      ).toEntity(),
      sampleMember,
    );
  });

  test('BusinessMemberModel maps an unknown role to unknown', () {
    final member = BusinessMemberModel.fromJson(
      memberJson(role: 'Auditor'),
    ).toEntity();

    expect(member.role, MemberRole.unknown);
  });

  test('ClientOptionModel parses and round-trips a ClientDto', () {
    final model = ClientOptionModel.fromJson(clientOptionJson());

    expect(model.toEntity(), sampleClientOption);
    expect(
      ClientOptionModel.fromJson(model.toJson()).toEntity(),
      sampleClientOption,
    );
  });
}
