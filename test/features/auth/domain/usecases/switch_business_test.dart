import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/domain/entities/signed_in_user.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/switch_business.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late SwitchBusiness useCase;

  const params = 'b-2';

  setUp(() {
    repository = _MockRepository();
    useCase = SwitchBusiness(repository);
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
    when(
      () => repository.switchBusiness(params),
    ).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.switchBusiness(params)).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(
      () => repository.switchBusiness(params),
    ).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, SignedInUser>(failure));
  });
}
