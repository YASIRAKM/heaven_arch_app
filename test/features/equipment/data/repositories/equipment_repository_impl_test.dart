import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/data/models/asset_expense_model.dart';
import 'package:heavens_architecture/features/equipment/data/repositories/equipment_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/equipment/data/repositories/equipment_repository_impl.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/equipment_fixtures.dart';
import '../../helpers/equipment_mocks.dart';

class _MockRemote extends Mock implements EquipmentRemoteDataSource {}

class _MockLookupRemote extends Mock
    implements EquipmentLookupRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late EquipmentRepositoryImpl repository;

  setUpAll(registerEquipmentFallbacks);

  setUp(() {
    remote = _MockRemote();
    repository = EquipmentRepositoryImpl(remote);
  });

  ServerException serverError(String code, int status) =>
      ServerException('Server said no', statusCode: status, code: code);

  group('success maps the model to the entity', () {
    test('getAssetExpenses returns the page of entities', () async {
      when(() => remote.getAssetExpenses(any())).thenAnswer(
        (_) async => Paged(
          items: [AssetExpenseModel.fromJson(overheadJson())],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      );

      final result = await repository.getAssetExpenses(
        const AssetExpenseListQuery(),
      );

      expect(result.getRight().toNullable()?.items.single.id, overheadId);
    });

    test('getAssetExpense returns the entity', () async {
      when(
        () => remote.getAssetExpense(siteExpenseId),
      ).thenAnswer((_) async => AssetExpenseModel.fromJson(siteExpenseJson()));

      final result = await repository.getAssetExpense(siteExpenseId);

      expect(result.getRight().toNullable()?.projectId, projectId);
    });

    test('createAssetExpense returns the saved record', () async {
      when(
        () => remote.createAssetExpense(any()),
      ).thenAnswer((_) async => AssetExpenseModel.fromJson(overheadJson()));

      final result = await repository.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft),
      );

      expect(result.getRight().toNullable()?.amount, d('12000'));
    });

    test('voidAssetExpense returns Right on success', () async {
      when(() => remote.voidAssetExpense(any())).thenAnswer((_) async {});

      final result = await repository.voidAssetExpense(
        const VoidAssetExpenseParams(expenseId: overheadId, reason: 'x'),
      );

      expect(result.isRight(), isTrue);
    });
  });

  group('exceptions map to failures', () {
    test('NOT_FOUND (unassigned project) becomes NotFoundFailure', () async {
      when(
        () => remote.getAssetExpense(any()),
      ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

      final result = await repository.getAssetExpense(siteExpenseId);

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });

    test('FORBIDDEN on create becomes ForbiddenFailure', () async {
      when(
        () => remote.createAssetExpense(any()),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft),
      );

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('INVALID_STATE on correcting a voided record', () async {
      when(
        () => remote.correctAssetExpense(any()),
      ).thenThrow(serverError(ApiErrorCodes.invalidState, 409));

      final result = await repository.correctAssetExpense(
        CorrectAssetExpenseParams(expenseId: overheadId, draft: overheadDraft),
      );

      expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
    });

    test('PROJECT_CLOSED becomes InvalidStateFailure with its code', () async {
      when(
        () => remote.createAssetExpense(any()),
      ).thenThrow(serverError(ApiErrorCodes.projectClosed, 409));

      final result = await repository.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft),
      );

      final failure = result.getLeft().toNullable()! as InvalidStateFailure;
      expect(failure.code, ApiErrorCodes.projectClosed);
    });

    test('VALIDATION_ERROR keeps the field errors', () async {
      when(() => remote.createAssetExpense(any())).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          statusCode: 400,
          code: ApiErrorCodes.validation,
          fields: {
            'projectId': ['A site expense must be linked to a project.'],
          },
        ),
      );

      final result = await repository.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft),
      );

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['projectId']);
    });

    test('IDEMPOTENCY_CONFLICT becomes ConflictFailure', () async {
      when(
        () => remote.createAssetExpense(any()),
      ).thenThrow(serverError(ApiErrorCodes.idempotencyConflict, 409));

      final result = await repository.createAssetExpense(
        CreateAssetExpenseParams(draft: overheadDraft),
      );

      expect(result.getLeft().toNullable(), isA<ConflictFailure>());
    });

    test('NetworkException becomes NetworkFailure', () async {
      when(
        () => remote.getAssetExpenses(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getAssetExpenses(
        const AssetExpenseListQuery(),
      );

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('EquipmentLookupRepositoryImpl', () {
    late _MockLookupRemote lookup;
    late EquipmentLookupRepositoryImpl lookupRepository;

    setUp(() {
      lookup = _MockLookupRemote();
      lookupRepository = EquipmentLookupRepositoryImpl(lookup);
    });

    test('returns the vendor options', () async {
      when(
        () => lookup.getVendorOptions(),
      ).thenAnswer((_) async => [vendorOption]);

      final result = await lookupRepository.getVendorOptions();

      expect(result.getRight().toNullable(), [vendorOption]);
    });

    test('maps FORBIDDEN on vehicles to ForbiddenFailure', () async {
      when(
        () => lookup.getVehicleOptions(),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await lookupRepository.getVehicleOptions();

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });

  group('getMonthToDateOverheads', () {
    test('returns the server total', () async {
      when(
        () => remote.getMonthToDateOverheads(),
      ).thenAnswer((_) async => overheadTotal);

      final result = await repository.getMonthToDateOverheads();

      expect(result.getRight().toNullable(), overheadTotal);
    });

    test('maps FORBIDDEN to ForbiddenFailure', () async {
      when(
        () => remote.getMonthToDateOverheads(),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.getMonthToDateOverheads();

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });
}
