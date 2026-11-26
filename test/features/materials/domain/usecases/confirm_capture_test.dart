import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/confirm_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/confirm_capture.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late ConfirmCapture useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = ConfirmCapture(repository);
  });

  test('returns the repository result unchanged', () async {
    final params = ConfirmCaptureParams(
      captureId: 'cap-1',
      input: ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('25038.69')),
    );
    when(
      () => repository.confirm(
        'cap-1',
        ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('25038.69')),
      ),
    ).thenAnswer((_) async => Right(capture));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), capture);
    verify(
      () => repository.confirm(
        'cap-1',
        ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('25038.69')),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    final params = ConfirmCaptureParams(
      captureId: 'cap-1',
      input: ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('25038.69')),
    );
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.confirm(
        'cap-1',
        ConfirmCaptureInput(confirmedNetAmount: Decimal.parse('25038.69')),
      ),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
