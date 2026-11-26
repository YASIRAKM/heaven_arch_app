import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/party_search_params.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/search_advance_projects.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockClientAdvancesRepository r;
  late SearchAdvanceProjects useCase;

  setUp(() {
    r = MockClientAdvancesRepository();
    useCase = SearchAdvanceProjects(r);
  });

  test('returns the repository result unchanged', () async {
    final value = onePage([sampleAdvanceProject]);
    when(
      () => r.searchProjects(search: 'Green', page: 2),
    ).thenAnswer((_) async => Right<Failure, Paged<AdvanceProject>>(value));

    expect(
      await useCase(const PartySearchParams(search: 'Green', page: 2)),
      Right<Failure, Paged<AdvanceProject>>(value),
    );
    verify(() => r.searchProjects(search: 'Green', page: 2)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.searchProjects(search: 'Green', page: 2),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(const PartySearchParams(search: 'Green', page: 2)),
      const Left<Failure, Paged<AdvanceProject>>(failure),
    );
  });
}
