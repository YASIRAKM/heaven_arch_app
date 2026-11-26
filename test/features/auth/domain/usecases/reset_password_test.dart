import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/reset_password.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late ResetPassword useCase;

  const params = PasswordReset(email: 'a@b.c', token: '1', newPassword: 'b');

  setUp(() {
    repository = _MockRepository();
    useCase = ResetPassword(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, Unit>(unit);
    when(
      () => repository.resetPassword(params),
    ).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.resetPassword(params)).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(
      () => repository.resetPassword(params),
    ).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, Unit>(failure));
  });
}
