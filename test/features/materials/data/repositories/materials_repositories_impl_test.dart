import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_model.dart';
import 'package:heavens_architecture/features/materials/data/models/project_option_model.dart';
import 'package:heavens_architecture/features/materials/data/models/vendor_option_model.dart';
import 'package:heavens_architecture/features/materials/data/repositories/capture_repository_impl.dart';
import 'package:heavens_architecture/features/materials/data/repositories/material_bill_repository_impl.dart';
import 'package:heavens_architecture/features/materials/data/repositories/material_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/materials_fixtures.dart';
import '../../materials_mocks.dart';

ServerException _error(
  String code,
  int status, {
  Map<String, List<String>> fields = const {},
}) => ServerException(
  'Server says no',
  code: code,
  statusCode: status,
  fields: fields,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const MaterialBillQuery());
    registerFallbackValue(const CaptureQuery());
    registerFallbackValue(billInput);
    registerFallbackValue(returnInput);
    registerFallbackValue(draft);
    registerFallbackValue(CaptureTarget.materialBill);
    registerFallbackValue(IdempotencyKey('fallback'));
  });

  group('MaterialBillRepositoryImpl', () {
    late MockMaterialBillRemoteDataSource remote;
    late MaterialBillRepositoryImpl repository;

    setUp(() {
      remote = MockMaterialBillRemoteDataSource();
      repository = MaterialBillRepositoryImpl(remote);
    });

    test('getBills returns entities and keeps paging', () async {
      when(() => remote.getBills(any())).thenAnswer(
        (_) async => pageOf(
          [MaterialBillModel.fromJson(billJson())],
          totalCount: 40,
        ),
      );

      final result = await repository.getBills(const MaterialBillQuery());

      final page = result.getRight().toNullable()!;
      expect(page.items.single.id, billId);
      expect(page.totalCount, 40);
    });

    test('getBill maps NOT_FOUND to NotFoundFailure', () async {
      when(() => remote.getBill(any())).thenThrow(_error('NOT_FOUND', 404));

      final result = await repository.getBill(billId);

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });

    test('createBill maps VALIDATION_ERROR with its fields', () async {
      when(() => remote.createBill(any())).thenThrow(
        _error(
          'VALIDATION_ERROR',
          400,
          fields: {
            'lines': ['A bill needs at least one line.'],
          },
        ),
      );

      final result = await repository.createBill(billInput);

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields['lines'], ['A bill needs at least one line.']);
    });

    test('createBill maps DUPLICATE_RECORD to ConflictFailure', () async {
      when(
        () => remote.createBill(any()),
      ).thenThrow(_error('DUPLICATE_RECORD', 409));

      final result = await repository.createBill(billInput);

      expect(result.getLeft().toNullable(), isA<ConflictFailure>());
    });

    test('updateBill maps INVALID_STATE to InvalidStateFailure', () async {
      when(
        () => remote.updateBill(any(), any()),
      ).thenThrow(_error('INVALID_STATE', 409));

      final result = await repository.updateBill(billId, billInput);

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('updateBill maps PROJECT_CLOSED to InvalidStateFailure', () async {
      when(
        () => remote.updateBill(any(), any()),
      ).thenThrow(_error('PROJECT_CLOSED', 409));

      final result = await repository.updateBill(billId, billInput);

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('reviewBill returns the reviewed bill', () async {
      when(() => remote.reviewBill(billId)).thenAnswer(
        (_) async => MaterialBillModel.fromJson(billJson(status: 'Reviewed')),
      );

      final result = await repository.reviewBill(billId);

      expect(result.getRight().toNullable()!.id, billId);
    });

    test('voidBill maps FORBIDDEN to ForbiddenFailure', () async {
      when(
        () => remote.voidBill(any(), reason: any(named: 'reason')),
      ).thenThrow(_error('FORBIDDEN', 403));

      final result = await repository.voidBill(billId, reason: 'Duplicate');

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('postBill passes the idempotency key through', () async {
      final key = IdempotencyKey('post-1');
      when(
        () => remote.postBill(
          billId,
          confirmedNetAmount: Decimal.parse('5398'),
          idempotencyKey: key,
        ),
      ).thenAnswer(
        (_) async => MaterialBillModel.fromJson(billJson(status: 'Posted')),
      );

      final result = await repository.postBill(
        billId,
        confirmedNetAmount: Decimal.parse('5398'),
        idempotencyKey: key,
      );

      expect(result.isRight(), isTrue);
    });

    test('recordReturn maps BUSINESS_RULE_VIOLATION', () async {
      when(
        () => remote.recordReturn(
          any(),
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenThrow(_error('BUSINESS_RULE_VIOLATION', 400));

      final result = await repository.recordReturn(billId, returnInput);

      expect(result.getLeft().toNullable(), isA<BusinessRuleFailure>());
    });

    test('a network error becomes NetworkFailure', () async {
      when(
        () => remote.getBills(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getBills(const MaterialBillQuery());

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('CaptureRepositoryImpl', () {
    late MockCaptureRemoteDataSource remote;
    late CaptureRepositoryImpl repository;

    setUp(() {
      remote = MockCaptureRemoteDataSource();
      repository = CaptureRepositoryImpl(remote);
    });

    test('getCaptures returns entities', () async {
      when(() => remote.getCaptures(any())).thenAnswer(
        (_) async => pageOf([CaptureModel.fromJson(captureJson())]),
      );

      final result = await repository.getCaptures(const CaptureQuery());

      expect(result.getRight().toNullable()!.items.single.id, captureId);
    });

    test('reject maps INVALID_STATE to InvalidStateFailure', () async {
      when(
        () => remote.reject(any(), reason: any(named: 'reason')),
      ).thenThrow(_error('INVALID_STATE', 409));

      final result = await repository.reject(captureId, reason: 'Blurred');

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('reprocess maps PROCESSING_FAILED to ServerFailure', () async {
      when(
        () => remote.reprocess(any()),
      ).thenThrow(_error('PROCESSING_FAILED', 502));

      final result = await repository.reprocess(captureId);

      expect(result.getLeft().toNullable(), isA<ServerFailure>());
    });

    test('review maps RATE_LIMITED to RateLimitedFailure', () async {
      when(
        () => remote.review(any(), any(), target: any(named: 'target')),
      ).thenThrow(_error('RATE_LIMITED', 429));

      final result = await repository.review(captureId, draft);

      expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
    });
  });

  group('MaterialLookupRepositoryImpl', () {
    late MockMaterialLookupRemoteDataSource remote;
    late MaterialLookupRepositoryImpl repository;

    setUp(() {
      remote = MockMaterialLookupRemoteDataSource();
      repository = MaterialLookupRepositoryImpl(remote);
    });

    test('getVendors and getProjects return entities', () async {
      when(() => remote.getVendors()).thenAnswer(
        (_) async => const [
          VendorOptionModel(id: vendorId, name: 'Bright Electricals'),
        ],
      );
      when(() => remote.getProjects()).thenAnswer(
        (_) async => const [
          ProjectOptionModel(
            id: projectId,
            name: 'Villa',
            clientName: 'Northstar',
          ),
        ],
      );

      final vendorsResult = await repository.getVendors();
      final projectsResult = await repository.getProjects();

      expect(vendorsResult.getRight().toNullable()!.single.id, vendorId);
      expect(projectsResult.getRight().toNullable()!.single.id, projectId);
    });

    test('getVendors maps UNAUTHENTICATED to UnauthorizedFailure', () async {
      when(
        () => remote.getVendors(),
      ).thenThrow(_error('UNAUTHENTICATED', 401));

      final result = await repository.getVendors();

      expect(result.getLeft().toNullable(), isA<UnauthorizedFailure>());
    });
  });
}
