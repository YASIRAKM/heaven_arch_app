import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/create_client.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late CreateClient useCase;

  setUp(() {
    repository = MockClientsRepository();
    useCase = CreateClient(repository);
  });

  test('passes the input and returns the created client', () async {
    final client = sampleClient();
    when(
      () => repository.createClient(sampleInput),
    ).thenAnswer((_) async => Right<Failure, Client>(client));

    expect(await useCase(sampleInput), Right<Failure, Client>(client));
    verify(() => repository.createClient(sampleInput)).called(1);
  });

  test('returns a validation failure unchanged', () async {
    const failure = Failure.validation(
      message: 'One or more fields are invalid.',
      fields: {
        'name': ["'Name' must not be empty."],
      },
    );
    when(
      () => repository.createClient(sampleInput),
    ).thenAnswer((_) async => const Left(failure));

    expect(await useCase(sampleInput), const Left<Failure, Client>(failure));
  });
}
