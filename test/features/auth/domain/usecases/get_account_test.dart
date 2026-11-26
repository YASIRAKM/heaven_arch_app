import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/auth/domain/entities/account.dart';
import 'package:heavens_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:heavens_architecture/features/auth/domain/usecases/get_account.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/auth_fakes.dart';

class _MockRepository extends Mock implements AuthRepository {}

void main() {
  late _MockRepository repository;
  late GetAccount useCase;

  const params = NoParams();

  setUp(() {
    repository = _MockRepository();
    useCase = GetAccount(repository);
  });

  test('returns the repository result unchanged', () async {
    final expected = right<Failure, Account>(testAccount());
    when(() => repository.getAccount()).thenAnswer((_) async => expected);

    final result = await useCase(params);

    expect(result, expected);
    verify(() => repository.getAccount()).called(1);
  });

  test('passes a failure through', () async {
    const failure = Failure.network();
    when(() => repository.getAccount()).thenAnswer((_) async => left(failure));

    final result = await useCase(params);

    expect(result, left<Failure, Account>(failure));
  });
}
