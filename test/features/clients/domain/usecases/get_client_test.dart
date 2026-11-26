import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/get_client.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late GetClient useCase;

  setUp(() {
    repository = MockClientsRepository();
    useCase = GetClient(repository);
  });

  test('returns the repository client unchanged', () async {
    final client = sampleClient();
    when(
      () => repository.getClient('c1'),
    ).thenAnswer((_) async => Right<Failure, Client>(client));

    expect(await useCase('c1'), Right<Failure, Client>(client));
  });

  test('returns not found unchanged', () async {
    const failure = Failure.notFound(message: 'Client not found.');
    when(
      () => repository.getClient('c1'),
    ).thenAnswer((_) async => const Left(failure));

    expect(await useCase('c1'), const Left<Failure, Client>(failure));
  });
}
