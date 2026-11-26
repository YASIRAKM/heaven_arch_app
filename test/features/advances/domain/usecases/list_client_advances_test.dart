import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_client_advances.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockClientAdvancesRepository r;
  late ListClientAdvances useCase;

  setUp(() {
    r = MockClientAdvancesRepository();
    useCase = ListClientAdvances(r);
  });

  test('returns the repository result unchanged', () async {
    final value = [sampleReceipt()];
    when(
      () => r.listClientAdvances(projectId),
    ).thenAnswer((_) async => Right<Failure, List<ClientAdvance>>(value));

    expect(
      await useCase(projectId),
      Right<Failure, List<ClientAdvance>>(value),
    );
    verify(() => r.listClientAdvances(projectId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.listClientAdvances(projectId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(projectId),
      const Left<Failure, List<ClientAdvance>>(failure),
    );
  });
}
