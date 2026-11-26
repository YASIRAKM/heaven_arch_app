import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/voice_capture_input.dart';
import 'package:heavens_architecture/features/materials/domain/usecases/capture_voice.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

void main() {
  late MockCaptureRepository repository;
  late CaptureVoice useCase;

  setUp(() {
    repository = MockCaptureRepository();
    useCase = CaptureVoice(repository);
  });

  test('returns the repository result unchanged', () async {
    const params = VoiceCaptureInput(
      target: CaptureTarget.materialBill,
      transcript: 'cement 50 bags',
    );
    when(
      () => repository.createVoice(params),
    ).thenAnswer((_) async => Right(capture));

    final result = await useCase(params);

    expect(result.getRight().toNullable(), capture);
    verify(() => repository.createVoice(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const params = VoiceCaptureInput(
      target: CaptureTarget.materialBill,
      transcript: 'cement 50 bags',
    );
    const failure = Failure.notFound(message: 'Missing');
    when(
      () => repository.createVoice(params),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase(params);

    expect(result.getLeft().toNullable(), failure);
  });
}
