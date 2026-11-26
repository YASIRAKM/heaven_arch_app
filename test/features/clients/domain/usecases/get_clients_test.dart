import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/domain/entities/clients_query.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/get_clients.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/clients_fixtures.dart';
import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late GetClients useCase;
  const query = ClientsQuery(includeArchived: true);

  setUp(() {
    repository = MockClientsRepository();
    useCase = GetClients(repository);
  });

  test('returns the repository page unchanged', () async {
    final page = pageOf([sampleClient()]);
    when(
      () => repository.getClients(query),
    ).thenAnswer((_) async => Right<Failure, Paged<Client>>(page));

    final result = await useCase(query);

    expect(result, Right<Failure, Paged<Client>>(page));
    verify(() => repository.getClients(query)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.network();
    when(
      () => repository.getClients(query),
    ).thenAnswer((_) async => const Left(failure));

    expect(await useCase(query), const Left<Failure, Paged<Client>>(failure));
  });
}
