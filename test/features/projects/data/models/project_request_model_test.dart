import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/projects/data/models/project_request_model.dart';

import '../../fixtures/projects_fixtures.dart';

void main() {
  test('serializes ProjectRequest with every key, trimmed text and nulls', () {
    final json = ProjectRequestModel(sampleDraft()).toJson();

    expect(json, {
      'name': 'Greenfield Residence',
      'category': 'NewBuilding',
      'siteAddress': null,
      'place': 'Bengaluru',
      'groundFloorSqft': 1620,
      'firstFloorSqft': 1620.5,
      'totalSqftOverride': null,
      'designerName': null,
      'contractorName': null,
      'status': 'Active',
      'startDate': '2026-04-01',
      'endDate': '2027-03-31',
      'notes': null,
    });
  });

  test('sends a total area override as a number', () {
    final json = ProjectRequestModel(
      sampleDraft().copyWith(totalSqftOverride: d('3500')),
    ).toJson();

    expect(json['totalSqftOverride'], 3500);
  });
}
