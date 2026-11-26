import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/sign_out.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late SignOut useCase;

  const params = NoParams();

  setUp(() {
    repository = _MockRepository();
    useCase = SignOut(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, Unit>(unit);
    when(() => repository.signOut()).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.signOut()).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(() => repository.signOut()).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, Unit>(failure));
  });
}
