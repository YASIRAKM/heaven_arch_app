import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_project_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_request_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_summary_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_template_model.dart';
import 'package:heavens_architecture/features/quotations/data/repositories/quotations_repository_impl.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../quotation_mocks.dart';

void main() {
  late MockQuotationsRemoteDataSource remote;
  late QuotationsRepositoryImpl repository;
  final model = QuotationModel.fromJson(quotationJson());

  setUpAll(() {
    registerFallbackValue(QuotationRequestModel.fromDraft(draft()));
    registerFallbackValue(IdempotencyKey('fallback'));
    registerFallbackValue(const PageRequest());
  });

  setUp(() {
    remote = MockQuotationsRemoteDataSource();
    repository = QuotationsRepositoryImpl(remote);
  });

  ServerException serverError(String code, int status) =>
      ServerException('server says no', statusCode: status, code: code);

  group('reads', () {
    test('maps project quotations to entities', () async {
      when(() => remote.getProjectQuotations(projectId)).thenAnswer(
        (_) async => [QuotationSummaryModel.fromJson(summaryJson())],
      );

      final result = await repository.getProjectQuotations(projectId);

      expect(
        result.getRight().toNullable()!.single.status,
        QuotationStatus.approved,
      );
    });

    test('maps a quotation to its entity', () async {
      when(
        () => remote.getQuotation(quotationId),
      ).thenAnswer((_) async => model);

      final result = await repository.getQuotation(quotationId);

      expect(result.getRight().toNullable(), model.toEntity());
    });

    test('maps templates and projects', () async {
      when(() => remote.getTemplates()).thenAnswer(
        (_) async => [QuotationTemplateModel.fromJson(templateJson())],
      );
      when(() => remote.searchProjects(any())).thenAnswer(
        (_) async => Paged(
          items: [QuotationProjectModel.fromJson(projectJson())],
          page: 1,
          pageSize: 200,
          totalCount: 1,
          totalPages: 1,
        ),
      );

      final templates = await repository.getTemplates();
      final projects = await repository.searchProjects(const PageRequest());

      expect(templates.getRight().toNullable()!.single.name, isNotEmpty);
      expect(projects.getRight().toNullable()!.items.single.id, projectId);
    });

    test('maps one project with its closed state', () async {
      when(() => remote.getProject(projectId)).thenAnswer(
        (_) async => QuotationProjectModel.fromJson({
          ...projectJson(),
          'status': 'Closed',
        }),
      );

      final result = await repository.getProject(projectId);

      expect(result.getRight().toNullable()!.isClosed, isTrue);
    });

    test('NOT_FOUND becomes NotFoundFailure', () async {
      when(
        () => remote.getQuotation(quotationId),
      ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

      final result = await repository.getQuotation(quotationId);

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });

    test('a network error becomes NetworkFailure', () async {
      when(
        () => remote.getProjectQuotations(projectId),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getProjectQuotations(projectId);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('writes', () {
    test('create sends the draft as a request model', () async {
      when(
        () => remote.createQuotation(any(), any()),
      ).thenAnswer((_) async => model);

      final result = await repository.createQuotation(projectId, draft());

      expect(result.isRight(), isTrue);
      final sent =
          verify(
                () => remote.createQuotation(projectId, captureAny()),
              ).captured.single
              as QuotationRequestModel;
      expect(sent.title, 'G+1 residence');
    });

    test('VALIDATION_ERROR keeps the field errors', () async {
      when(() => remote.createQuotation(any(), any())).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          statusCode: 400,
          code: ApiErrorCodes.validation,
          fields: {
            'phases[0].lines[0].description': [
              "'Description' must not be empty.",
            ],
          },
        ),
      );

      final result = await repository.createQuotation(projectId, draft());

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys.single, 'phases[0].lines[0].description');
    });

    test('PROJECT_CLOSED becomes InvalidStateFailure', () async {
      when(
        () => remote.updateQuotation(any(), any()),
      ).thenThrow(serverError(ApiErrorCodes.projectClosed, 409));

      final result = await repository.updateQuotation(quotationId, draft());

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('INVALID_STATE on submit becomes InvalidStateFailure', () async {
      when(
        () => remote.submitQuotation(quotationId),
      ).thenThrow(serverError(ApiErrorCodes.invalidState, 409));

      final result = await repository.submitQuotation(quotationId);

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('approve passes the idempotency key and notes', () async {
      final key = IdempotencyKey('k-1');
      when(
        () => remote.approveQuotation(
          quotationId,
          idempotencyKey: key,
          notes: 'ok',
        ),
      ).thenAnswer((_) async => model);

      final result = await repository.approveQuotation(
        quotationId,
        idempotencyKey: key,
        notes: 'ok',
      );

      expect(result.getRight().toNullable()!.status, QuotationStatus.approved);
    });

    test(
      'IDEMPOTENCY_CONFLICT becomes ConflictFailure with its code',
      () async {
        when(
          () => remote.approveQuotation(
            any(),
            idempotencyKey: any(named: 'idempotencyKey'),
            notes: any(named: 'notes'),
          ),
        ).thenThrow(serverError(ApiErrorCodes.idempotencyConflict, 409));

        final result = await repository.approveQuotation(
          quotationId,
          idempotencyKey: IdempotencyKey('k-1'),
        );

        final failure = result.getLeft().toNullable()! as ConflictFailure;
        expect(failure.code, ApiErrorCodes.idempotencyConflict);
      },
    );

    test('FORBIDDEN on reject becomes ForbiddenFailure', () async {
      when(
        () => remote.rejectQuotation(quotationId, 'no'),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.rejectQuotation(quotationId, 'no');

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('revise returns the new draft version', () async {
      final revision = QuotationModel.fromJson(
        quotationJson(id: revisionId, status: 'Draft', version: 2),
      );
      when(
        () => remote.reviseQuotation(quotationId),
      ).thenAnswer((_) async => revision);

      final result = await repository.reviseQuotation(quotationId);

      expect(result.getRight().toNullable()!.version, 2);
    });

    test('RATE_LIMITED becomes RateLimitedFailure', () async {
      when(
        () => remote.reviseQuotation(quotationId),
      ).thenThrow(serverError(ApiErrorCodes.rateLimited, 429));

      final result = await repository.reviseQuotation(quotationId);

      expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
    });
  });
}
