import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_party_models.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';

import '../../fixtures/advances_fixtures.dart';

void main() {
  test('AdvanceProjectModel reads the ProjectDto fields it needs', () {
    final model = AdvanceProjectModel.fromJson(advanceProjectJson());

    expect(model.toEntity(), sampleAdvanceProject);
    expect(
      AdvanceProjectModel.fromJson(model.toJson()).toEntity(),
      sampleAdvanceProject,
    );
  });

  test('AdvanceProjectModel marks a closed project', () {
    final project = AdvanceProjectModel.fromJson(
      advanceProjectJson(status: 'Closed'),
    ).toEntity();

    expect(project.status, AdvanceProjectStatus.closed);
    expect(project.isClosed, isTrue);
  });

  test('AdvanceProjectSummaryModel reads the server balance', () {
    final model = AdvanceProjectSummaryModel.fromJson(projectDetailJson());

    expect(model.toEntity(), sampleSummary());
    expect(
      AdvanceProjectSummaryModel.fromJson(model.toJson()).toEntity(),
      sampleSummary(),
    );
  });

  test('AdvanceEmployeeModel reads the open advance balance', () {
    final model = AdvanceEmployeeModel.fromJson(employeeJson());

    expect(model.toEntity(), sampleEmployee());
    expect(
      AdvanceEmployeeModel.fromJson(model.toJson()).toEntity(),
      sampleEmployee(),
    );
  });

  test('CashAccountOptionModel reads CashAccountDto', () {
    final model = CashAccountOptionModel.fromJson(cashAccountJson());

    expect(model.toEntity(), sampleAccount);
    expect(
      CashAccountOptionModel.fromJson(model.toJson()).toEntity(),
      sampleAccount,
    );
  });
}
