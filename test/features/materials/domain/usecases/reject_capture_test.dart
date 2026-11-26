import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/reject_capture.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late RejectCapture useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = RejectCapture(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = RejectCaptureParams(captureId: 'cap-1', reason: 'Blurred');
    when(
      () => repository.reject('cap-1', reason: 'Blurred'),
    ).thenAnswer((_) async => Right(capture));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), capture);
    verify(() => repository.reject('cap-1', reason: 'Blurred')).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = RejectCaptureParams(captureId: 'cap-1', reason: 'Blurred');
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.reject('cap-1', reason: 'Blurred'),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
