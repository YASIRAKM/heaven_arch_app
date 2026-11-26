import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/usecases/list_client_options.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/projects_fixtures.dart';
import '../../helpers/projects_mocks.dart';

void main() {
  late MockProjectsRepository r;
  late ListClientOptions useCase;

  setUp(() {
    r = MockProjectsRepository();
    useCase = ListClientOptions(r);
  });

  test('returns the repository result unchanged', () async {
    final value = onePage([sampleClientOption]);
    when(
      () => r.listClientOptions(search: 'North'),
    ).thenAnswer((_) async => Right<Failure, Paged<ClientOption>>(value));

    expect(await useCase('North'), Right<Failure, Paged<ClientOption>>(value));
    verify(() => r.listClientOptions(search: 'North')).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.notFound(message: 'Not found.');
    when(
      () => r.listClientOptions(search: 'North'),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase('North'),
      const Left<Failure, Paged<ClientOption>>(failure),
    );
  });
}
