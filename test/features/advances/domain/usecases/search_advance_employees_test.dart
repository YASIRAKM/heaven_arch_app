import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/search_advance_employees.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockEmployeeAdvancesRepository r;
  late SearchAdvanceEmployees useCase;

  setUp(() {
    r = MockEmployeeAdvancesRepository();
    useCase = SearchAdvanceEmployees(r);
  });

  test('returns the repository result unchanged', () async {
    final value = onePage([sampleEmployee()]);
    when(
      () => r.searchEmployees(search: 'Ravi'),
    ).thenAnswer((_) async => Right<Failure, Paged<AdvanceEmployee>>(value));

    expect(
      await useCase(const PartySearchParams(search: 'Ravi')),
      Right<Failure, Paged<AdvanceEmployee>>(value),
    );
    verify(() => r.searchEmployees(search: 'Ravi')).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.searchEmployees(search: 'Ravi'),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const PartySearchParams(search: 'Ravi')),
      const Left<Failure, Paged<AdvanceEmployee>>(failure),
    );
  });
}
