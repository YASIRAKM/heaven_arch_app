import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/has_saved_session.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late HasSavedSession useCase;

  const params = NoParams();

  setUp(() {
    repository = _MockRepository();
    useCase = HasSavedSession(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, bool>(true);
    when(() => repository.hasSavedSession()).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.hasSavedSession()).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(
      () => repository.hasSavedSession(),
    ).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, bool>(failure));
  });
}
