import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_mutation_controller.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_mutation_state.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotation_queries.dart';
import 'package:heavens_architecture/features/quotations/presentation/providers/quotations_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRepository repository;
  late ProviderContainer c;

  setUpAll(() {
    registerFallbackValue(draft());
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  setUp(() {
    repository = MockQuotationsRepository();
    when(
      () => repository.getProjectQuotations(projectId),
    ).thenAnswer((_) async => Right([summary()]));
    when(
      () => repository.getQuotation(any()),
    ).thenAnswer((_) async => Right(quotation()));
    c = ProviderContainer.test(
      overrides: [quotationsRepositoryProvider.overrideWithValue(repository)],
    )..listen(quotationMutationControllerProvider, (_, _) {});
  });

  QuotationMutationController controller() =>
      c.read(quotationMutationControllerProvider.notifier);

  QuotationMutationState state() => c.read(quotationMutationControllerProvider);

  test('starts idle', () {
    expect(state(), const QuotationMutationState());
  });

  test('submit reports running, then the saved quotation', () async {
    final saved = quotation(status: QuotationStatus.submitted);
    final completer = Completer<Either<Failure, Quotation>>();
    when(
      () => repository.submitQuotation(quotationId),
    ).thenAnswer((_) => completer.future);

    final pending = controller().submit(
      projectId: projectId,
      quotationId: quotationId,
    );
    expect(state().running, QuotationMutation.submit);

    completer.complete(Right(saved));
    final result = await pending;

    expect(result, saved);
    expect(state().completed, QuotationMutation.submit);
    expect(state().result, saved);
    expect(state().isRunning, isFalse);
  });

  test('a failed approve keeps the failure for the dialog', () async {
    const failure = Failure.conflict(
      message: 'Key reused',
      code: ApiErrorCodes.idempotencyConflict,
    );
    when(
      () => repository.approveQuotation(
        any(),
        idempotencyKey: any(named: 'idempotencyKey'),
        notes: any(named: 'notes'),
      ),
    ).thenAnswer((_) async => const Left(failure));

    final result = await controller().approve(
      projectId: projectId,
      quotationId: quotationId,
      idempotencyKey: IdempotencyKey('k-1'),
      notes: 'ok',
    );

    expect(result, isNull);
    expect(state().failureOf(QuotationMutation.approve), failure);
    expect(state().failureOf(QuotationMutation.reject), isNull);
  });

  test('approve sends the key it was given', () async {
    final key = IdempotencyKey('k-7');
    when(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: key,
      ),
    ).thenAnswer(
      (_) async => Right(quotation(status: QuotationStatus.approved)),
    );

    await controller().approve(
      projectId: projectId,
      quotationId: quotationId,
      idempotencyKey: key,
    );

    verify(
      () => repository.approveQuotation(
        quotationId,
        idempotencyKey: key,
      ),
    ).called(1);
  });

  test('ignores a second write while one is running', () async {
    final completer = Completer<Either<Failure, Quotation>>();
    when(
      () => repository.reviseQuotation(quotationId),
    ).thenAnswer((_) => completer.future);

    final first = controller().revise(
      projectId: projectId,
      quotationId: quotationId,
    );
    final second = await controller().revise(
      projectId: projectId,
      quotationId: quotationId,
    );
    completer.complete(Right(quotation(id: revisionId, version: 2)));
    await first;

    expect(second, isNull);
    verify(() => repository.reviseQuotation(quotationId)).called(1);
  });

  test('success refreshes the project list and open details', () async {
    c
      ..listen(projectQuotationsProvider(projectId), (_, _) {})
      ..listen(quotationDetailProvider(quotationId), (_, _) {});
    await c.read(projectQuotationsProvider(projectId).future);
    await c.read(quotationDetailProvider(quotationId).future);
    when(
      () => repository.rejectQuotation(quotationId, 'Scope unclear'),
    ).thenAnswer(
      (_) async => Right(quotation(status: QuotationStatus.rejected)),
    );

    await controller().reject(
      projectId: projectId,
      quotationId: quotationId,
      reason: 'Scope unclear',
    );
    await c.read(projectQuotationsProvider(projectId).future);
    await c.read(quotationDetailProvider(quotationId).future);

    verify(() => repository.getProjectQuotations(projectId)).called(2);
    verify(() => repository.getQuotation(quotationId)).called(2);
  });

  test(
    'an invalid state refusal also refreshes, a validation one does not',
    () async {
      c.listen(projectQuotationsProvider(projectId), (_, _) {});
      await c.read(projectQuotationsProvider(projectId).future);
      when(() => repository.updateQuotation(any(), any())).thenAnswer(
        (_) async => const Left(Failure.validation(message: 'Invalid')),
      );
      when(() => repository.submitQuotation(any())).thenAnswer(
        (_) async => const Left(Failure.invalidState(message: 'Not a draft')),
      );

      await controller().update(
        projectId: projectId,
        quotationId: quotationId,
        draft: draft(),
      );
      await c.read(projectQuotationsProvider(projectId).future);
      verify(() => repository.getProjectQuotations(projectId)).called(1);

      await controller().submit(projectId: projectId, quotationId: quotationId);
      await c.read(projectQuotationsProvider(projectId).future);
      verify(() => repository.getProjectQuotations(projectId)).called(1);
    },
  );

  test('a PROJECT_CLOSED refusal re-reads the project', () async {
    when(
      () => repository.getProject(projectId),
    ).thenAnswer((_) async => const Right(project));
    c.listen(quotationProjectProvider(projectId), (_, _) {});
    await c.read(quotationProjectProvider(projectId).future);
    when(
      () => repository.approveQuotation(
        any(),
        idempotencyKey: any(named: 'idempotencyKey'),
        notes: any(named: 'notes'),
      ),
    ).thenAnswer(
      (_) async =>
          const Left(Failure.invalidState(message: 'Project is closed')),
    );

    await controller().approve(
      projectId: projectId,
      quotationId: quotationId,
      idempotencyKey: IdempotencyKey('k1'),
    );
    await c.read(quotationProjectProvider(projectId).future);

    verify(() => repository.getProject(projectId)).called(2);
  });

  test('create posts under the project and returns the draft', () async {
    when(
      () => repository.createQuotation(projectId, any()),
    ).thenAnswer((_) async => Right(quotation()));

    final saved = await controller().create(
      projectId: projectId,
      draft: draft(),
    );

    expect(saved?.status, QuotationStatus.draft);
    expect(state().completed, QuotationMutation.create);
  });

  test('reset clears the last result', () async {
    when(
      () => repository.createQuotation(projectId, any()),
    ).thenAnswer((_) async => Right(quotation()));
    await controller().create(projectId: projectId, draft: draft());

    controller().reset();

    expect(state(), const QuotationMutationState());
  });
}
