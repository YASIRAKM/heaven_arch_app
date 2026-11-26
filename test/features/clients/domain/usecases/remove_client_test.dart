import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client_removal.dart';
import 'package:heavens_architecture/features/clients/domain/usecases/remove_client.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/clients_mocks.dart';

void main() {
  late MockClientsRepository repository;
  late RemoveClient useCase;

  setUp(() {
    repository = MockClientsRepository();
    useCase = RemoveClient(repository);
  });

  test('returns what the server did', () async {
    when(() => repository.removeClient('c1')).thenAnswer(
      (_) async => const Right<Failure, ClientRemoval>(ClientRemoval.archived),
    );

    expect(
      await useCase('c1'),
      const Right<Failure, ClientRemoval>(ClientRemoval.archived),
    );
  });

  test('returns forbidden unchanged', () async {
    const failure = Failure.forbidden(message: 'Forbidden.');
    when(
      () => repository.removeClient('c1'),
    ).thenAnswer((_) async => const Left(failure));

    expect(await useCase('c1'), const Left<Failure, ClientRemoval>(failure));
  });
}
