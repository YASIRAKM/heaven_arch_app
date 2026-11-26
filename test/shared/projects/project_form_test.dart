import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/pages/project_workspace_dialogs.dart';
import 'package:heavens_architecture/shared/projects/project_form.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

import '../../features/projects/fixtures/projects_fixtures.dart';

void main() {
  group('ProjectFormFields', () {
    test('never offers Closed as a status', () {
      final values = ProjectFormFields.status.options.map((o) => o.value);

      expect(values, isNot(contains(ProjectStatus.closed)));
    });

    test('edit leaves a derived total blank so the server keeps deriving', () {
      final values = ProjectFormFields.initialForEdit(sampleProject());

      expect(values.get(ProjectFormFields.totalSqftOverride), isNull);
      expect(values.get(ProjectFormFields.name), 'Greenfield Residence');
    });

    test('draftOf sends blank areas as zero', () {
      final values = const RecordFormValues.empty()
          .set(ProjectFormFields.name, 'Lakeview Renovation')
          .set(ProjectFormFields.category, ProjectCategory.renovation)
          .set(ProjectFormFields.status, ProjectStatus.planned);

      final draft = ProjectFormFields.draftOf(values);

      expect(draft.groundFloorSqft, Decimal.zero);
      expect(draft.firstFloorSqft, Decimal.zero);
      expect(draft.totalSqftOverride, isNull);
      expect(draft.status, ProjectStatus.planned);
    });

    test('create preselects the client when opened from one', () {
      final values = ProjectFormFields.initialForCreate(clientId: clientId);

      expect(ProjectFormFields.clientIdOf(values), clientId);
    });
  });

  group('assignableMembers', () {
    test('keeps active, unassigned supervisors and viewers only', () {
      const owner = BusinessMember(
        userId: 'o',
        fullName: 'Owner',
        email: 'o@x',
        role: MemberRole.owner,
        isActive: true,
      );
      const inactive = BusinessMember(
        userId: 'i',
        fullName: 'Gone',
        email: 'i@x',
        role: MemberRole.viewer,
        isActive: false,
      );
      const assigned = BusinessMember(
        userId: 'user-sup',
        fullName: 'Suresh',
        email: 's@x',
        role: MemberRole.siteSupervisor,
        isActive: true,
      );

      final result = assignableMembers(
        [owner, inactive, assigned, sampleMember],
        ['user-sup'],
      );

      expect(result, [sampleMember]);
    });
  });

  group('formatArea', () {
    test('groups digits the Indian way and drops zero decimals', () {
      expect(formatArea(d('3240')), '3,240 sq ft');
      expect(formatArea(d('123456.50')), '1,23,456.5 sq ft');
    });
  });
}
