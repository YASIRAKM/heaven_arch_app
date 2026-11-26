import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/change_password.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late ChangePassword useCase;

  const params = PasswordChange(currentPassword: 'a', newPassword: 'b');

  setUp(() {
    repository = _MockRepository();
    useCase = ChangePassword(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, Unit>(unit);
    when(
      () => repository.changePassword(params),
    ).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.changePassword(params)).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(
      () => repository.changePassword(params),
    ).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, Unit>(failure));
  });
}
