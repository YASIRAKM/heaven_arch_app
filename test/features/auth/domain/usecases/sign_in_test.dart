import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/sign_in.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late SignIn useCase;

  const params = SignInCredentials(email: 'a@b.c', password: 'pw');

  setUp(() {
    repository = _MockRepository();
    useCase = SignIn(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, SignedInUser>(
      const SignedInUser(
        id: 'u',
        fullName: 'A',
        email: 'a@b.c',
        role: UserRole.owner,
        businessId: 'b',
        businessName: 'B',
      ),
    );
    when(() => repository.signIn(params)).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.signIn(params)).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(
      () => repository.signIn(params),
    ).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, SignedInUser>(failure));
  });
}
