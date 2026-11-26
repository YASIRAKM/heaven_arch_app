import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/projects/data/models/project_detail_model.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  group('ProjectDetailModel', () {
    test('parses project, server balance, attachments and assignments', () {
      final detail = ProjectDetailModel.fromJson(
        projectDetailJson(),
      ).toEntity();

      expect(detail, sampleDetail());
      expect(detail.balance.balance, d('2540000'));
      expect(detail.balance.credits, d('3300000'));
    });

    test('round-trips through toJson', () {
      final json = ProjectDetailModel.fromJson(projectDetailJson()).toJson();

      expect(ProjectDetailModel.fromJson(json).toEntity(), sampleDetail());
    });

    test('maps an unknown attachment type to unknown', () {
      final json = projectDetailJson();
      ((json['attachments']! as List).first as Map<String, dynamic>)['type'] =
          'Drone';

      final detail = ProjectDetailModel.fromJson(json).toEntity();

      expect(detail.attachments.single.type, ProjectAttachmentType.unknown);
    });

    test('throws ServerException when the balance is missing', () {
      final json = projectDetailJson()..remove('balance');

      expect(
        () => ProjectDetailModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
