import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/projects/data/models/project_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  group('ProjectModel', () {
    test('parses a ProjectDto with integer and decimal-point numbers', () {
      final project = ProjectModel.fromJson(projectJson()).toEntity();

      expect(project, sampleProject());
      expect(project.groundFloorSqft, d('1620'));
      expect(project.firstFloorSqft, d('1620'));
    });

    test('keeps exact decimals such as 0.1 and 1234.5678', () {
      final project = ProjectModel.fromJson(
        projectJson(groundFloorSqft: 0.1, firstFloorSqft: 1234.5678),
      ).toEntity();

      expect(project.groundFloorSqft, d('0.1'));
      expect(project.firstFloorSqft, d('1234.5678'));
    });

    test('maps PascalCase enums and falls back to unknown', () {
      final onHold = ProjectModel.fromJson(
        projectJson(status: 'OnHold', category: 'Alteration'),
      ).toEntity();
      final future = ProjectModel.fromJson(
        projectJson(status: 'Archived', category: 'Bridge'),
      ).toEntity();

      expect(onHold.status, ProjectStatus.onHold);
      expect(onHold.category, ProjectCategory.alteration);
      expect(future.status, ProjectStatus.unknown);
      expect(future.category, ProjectCategory.unknown);
    });

    test('round-trips through toJson', () {
      final json = ProjectModel.fromJson(projectJson()).toJson();

      expect(ProjectModel.fromJson(json).toEntity(), sampleProject());
      expect(json['status'], 'Active');
      expect(json['category'], 'NewBuilding');
      expect(json['startDate'], '2026-04-01');
      expect(json['endDate'], isNull);
    });

    test('throws ServerException when a required field is missing', () {
      final json = projectJson()..remove('name');

      expect(
        () => ProjectModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });

    test('isClosed is true only for a closed project', () {
      expect(sampleProject(status: ProjectStatus.closed).isClosed, isTrue);
      expect(sampleProject().isClosed, isFalse);
    });
  });
}
