import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_cash_accounts.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockCashAccountsRepository r;
  late ListCashAccounts useCase;

  setUp(() {
    r = MockCashAccountsRepository();
    useCase = ListCashAccounts(r);
  });

  test('returns the repository result unchanged', () async {
    const value = [sampleAccount];
    when(
      () => r.listCashAccounts(),
    ).thenAnswer(
      (_) async => const Right<Failure, List<CashAccountOption>>(value),
    );

    expect(
      await useCase(const NoParams()),
      const Right<Failure, List<CashAccountOption>>(value),
    );
    verify(() => r.listCashAccounts()).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.listCashAccounts(),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const NoParams()),
      const Left<Failure, List<CashAccountOption>>(failure),
    );
  });
}
