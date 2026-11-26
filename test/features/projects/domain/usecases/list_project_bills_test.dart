import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_project_bills.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectWorkspaceRepository r;
  late ListProjectBills useCase;

  setUp(() {
    r = MockProjectWorkspaceRepository();
    useCase = ListProjectBills(r);
  });

  test('returns the repository result unchanged', () async {
    final value = onePage([sampleBill()]);
    when(
      () => r.listBills(projectId: projectId, page: 2),
    ).thenAnswer((_) async => Right<Failure, Paged<ProjectBill>>(value));

    expect(
      await useCase(const ProjectBillsParams(projectId: projectId, page: 2)),
      Right<Failure, Paged<ProjectBill>>(value),
    );
    verify(() => r.listBills(projectId: projectId, page: 2)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.listBills(projectId: projectId, page: 2),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const ProjectBillsParams(projectId: projectId, page: 2)),
      const Left<Failure, Paged<ProjectBill>>(failure),
    );
  });
}
