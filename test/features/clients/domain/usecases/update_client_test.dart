import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/update_client.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late UpdateClient useCase;
  const params = UpdateClientParams(clientId: 'c1', input: sampleInput);

  setUp(() {
    repository = MockClientsRepository();
    useCase = UpdateClient(repository);
  });

  test('passes id and input and returns the saved client', () async {
    final client = sampleClient();
    when(
      () => repository.updateClient('c1', sampleInput),
    ).thenAnswer((_) async => Right<Failure, Client>(client));

    expect(await useCase(params), Right<Failure, Client>(client));
    verify(() => repository.updateClient('c1', sampleInput)).called(1);
  });

  test('returns invalid state for an archived client unchanged', () async {
    const failure = Failure.invalidState(
      message: 'An archived client cannot be edited.',
      code: 'INVALID_STATE',
    );
    when(
      () => repository.updateClient('c1', sampleInput),
    ).thenAnswer((_) async => const Left(failure));

    expect(await useCase(params), const Left<Failure, Client>(failure));
  });
}
