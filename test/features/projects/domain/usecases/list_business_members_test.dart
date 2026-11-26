import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_business_members.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectAccessRepository r;
  late ListBusinessMembers useCase;

  setUp(() {
    r = MockProjectAccessRepository();
    useCase = ListBusinessMembers(r);
  });

  test('returns the repository result unchanged', () async {
    const value = [sampleMember];
    when(
      () => r.listMembers(),
    ).thenAnswer(
      (_) async => const Right<Failure, List<BusinessMember>>(value),
    );

    expect(
      await useCase(const NoParams()),
      const Right<Failure, List<BusinessMember>>(value),
    );
    verify(() => r.listMembers()).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(() => r.listMembers()).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const NoParams()),
      const Left<Failure, List<BusinessMember>>(failure),
    );
  });
}
