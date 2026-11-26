import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/record_client_advance.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockClientAdvancesRepository r;
  late RecordClientAdvance useCase;

  setUp(() {
    r = MockClientAdvancesRepository();
    useCase = RecordClientAdvance(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleReceipt();
    when(
      () => r.recordClientAdvance(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).thenAnswer((_) async => Right<Failure, ClientAdvance>(value));

    expect(
      await useCase(
        RecordClientAdvanceParams(
          projectId: projectId,
          draft: sampleReceiptDraft(),
          key: IdempotencyKey('k1'),
        ),
      ),
      Right<Failure, ClientAdvance>(value),
    );
    verify(
      () => r.recordClientAdvance(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.recordClientAdvance(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        RecordClientAdvanceParams(
          projectId: projectId,
          draft: sampleReceiptDraft(),
          key: IdempotencyKey('k1'),
        ),
      ),
      const Left<Failure, ClientAdvance>(failure),
    );
  });
}
