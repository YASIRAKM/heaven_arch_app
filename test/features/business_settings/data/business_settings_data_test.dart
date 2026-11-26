import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/data/datasources/business_settings_remote_data_source.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_member_model.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_request_models.dart';
import 'package:heavens_architecture/features/business_settings/data/models/business_settings_model.dart';
import 'package:heavens_architecture/features/business_settings/data/repositories/business_settings_repository_impl.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/mocks.dart';
import '../fixtures/business_settings_fixtures.dart';

class _MockRemote extends Mock implements BusinessSettingsRemoteDataSource {}

Map<String, Object?> _envelope(Object? data) => {
  'data': data,
  'meta': <String, Object?>{},
};

void main() {
  group('models', () {
    test('settings read the example payload, numbers with a decimal point', () {
      expect(
        BusinessSettingsModel.fromJson(settingsJson()).toEntity(),
        settings,
      );
    });

    test('settings read whole numbers (the PUT response form)', () {
      final json = settingsJson()
        ..['leaveUnits'] = 0
        ..['monthlyToDailyDivisor'] = 26;

      expect(BusinessSettingsModel.fromJson(json).toEntity(), settings);
    });

    test('an unknown week day falls back to unknown', () {
      final json = settingsJson()..['weekStartsOn'] = 'Funday';

      expect(
        BusinessSettingsModel.fromJson(json).weekStartsOn,
        WeekDay.unknown,
      );
    });

    test('settings round-trip through toJson', () {
      final model = BusinessSettingsModel.fromJson(settingsJson());

      expect(
        BusinessSettingsModel.fromJson(model.toJson()).toEntity(),
        settings,
      );
      expect(model.toJson()['weekStartsOn'], 'Monday');
    });

    test('members read PascalCase roles and null logins', () {
      expect(BusinessMemberModel.fromJson(ownerJson()).toEntity(), owner);
      expect(
        BusinessMemberModel.fromJson(supervisorJson()).toEntity(),
        supervisor,
      );
    });

    test('an unknown role falls back to unknown', () {
      final json = supervisorJson()..['role'] = 'Accountant';

      expect(BusinessMemberModel.fromJson(json).role, UserRole.unknown);
    });

    test('members round-trip through toJson', () {
      final model = BusinessMemberModel.fromJson(ownerJson());

      expect(BusinessMemberModel.fromJson(model.toJson()).toEntity(), owner);
    });
  });

  group('BusinessRequestModels', () {
    test('settings match the UpdateBusinessRequest example', () {
      expect(BusinessRequestModels.settings(draft), {
        'name': 'Heaven Architecture',
        'currency': 'INR',
        'timeZoneId': 'Asia/Kolkata',
        'address': 'Bengaluru',
        'phone': null,
        'email': 'owner@heavenarchitecture.local',
        'weekStartsOn': 'Monday',
        'halfDayUnits': 0.5,
        'leaveUnits': 0,
        'monthlyToDailyDivisor': 26,
        'quotationNumberPrefix': 'QT',
        'settlementNumberPrefix': 'ST',
      });
    });

    test('blank optional text is sent as null and currency upper-cased', () {
      final json = BusinessRequestModels.settings(
        draft.copyWith(phone: '  ', currency: 'inr', halfDayUnits: Decimal.one),
      );

      expect(json['phone'], isNull);
      expect(json['currency'], 'INR');
      expect(json['halfDayUnits'], 1);
    });

    test('addMember never sends a password', () {
      expect(BusinessRequestModels.addMember(newSupervisor), {
        'email': 'supervisor+1793039265@test.local',
        'fullName': 'Postman Supervisor',
        'phone': null,
        'password': null,
        'role': 'SiteSupervisor',
      });
    });

    test('updateMember sends role and active state', () {
      expect(
        BusinessRequestModels.updateMember(
          const MemberUpdate(
            userId: 'u',
            role: UserRole.administrator,
            isActive: false,
          ),
        ),
        {'role': 'Administrator', 'isActive': false},
      );
    });
  });

  group('BusinessSettingsRemoteDataSourceImpl', () {
    late MockApiClient client;
    late BusinessSettingsRemoteDataSourceImpl source;

    setUp(() {
      client = MockApiClient();
      source = BusinessSettingsRemoteDataSourceImpl(client);
    });

    test('getSettings calls GET business', () async {
      when(
        () => client.get<Object>(any()),
      ).thenAnswer((_) async => _envelope(settingsJson()));

      expect((await source.getSettings()).toEntity(), settings);
      verify(() => client.get<Object>('business')).called(1);
    });

    test('updateSettings calls PUT business with the request', () async {
      when(
        () => client.put<Object>(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => _envelope(settingsJson()));

      await source.updateSettings(draft);

      verify(
        () => client.put<Object>(
          'business',
          data: BusinessRequestModels.settings(draft),
        ),
      ).called(1);
    });

    test('getMembers reads the unpaged list', () async {
      when(() => client.get<Object>(any())).thenAnswer(
        (_) async => _envelope([ownerJson(), supervisorJson()]),
      );

      final members = await source.getMembers();

      expect(members.map((m) => m.toEntity()), [owner, supervisor]);
      verify(() => client.get<Object>('business/members')).called(1);
    });

    test('addMember posts to business/members', () async {
      when(
        () => client.post<Object>(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => _envelope(supervisorJson()));

      expect((await source.addMember(newSupervisor)).toEntity(), supervisor);
      verify(
        () => client.post<Object>(
          'business/members',
          data: BusinessRequestModels.addMember(newSupervisor),
        ),
      ).called(1);
    });

    test('updateMember puts to business/members/{userId}', () async {
      when(
        () => client.put<Object>(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => _envelope(supervisorJson()));

      await source.updateMember(
        MemberUpdate(
          userId: supervisor.userId,
          role: UserRole.siteSupervisor,
          isActive: true,
        ),
      );

      verify(
        () => client.put<Object>(
          'business/members/${supervisor.userId}',
          data: {'role': 'SiteSupervisor', 'isActive': true},
        ),
      ).called(1);
    });
  });

  group('BusinessSettingsRepositoryImpl', () {
    late _MockRemote remote;
    late BusinessSettingsRepositoryImpl repository;

    setUpAll(() {
      registerFallbackValue(draft);
      registerFallbackValue(newSupervisor);
      registerFallbackValue(
        const MemberUpdate(userId: 'u', role: UserRole.viewer, isActive: true),
      );
    });

    setUp(() {
      remote = _MockRemote();
      repository = BusinessSettingsRepositoryImpl(remote);
    });

    test('getSettings maps the model', () async {
      when(
        () => remote.getSettings(),
      ).thenAnswer((_) async => BusinessSettingsModel.fromJson(settingsJson()));

      expect(
        (await repository.getSettings()).getRight().toNullable(),
        settings,
      );
    });

    test('getMembers maps every model', () async {
      when(() => remote.getMembers()).thenAnswer(
        (_) async => [
          BusinessMemberModel.fromJson(ownerJson()),
          BusinessMemberModel.fromJson(supervisorJson()),
        ],
      );

      expect((await repository.getMembers()).getRight().toNullable(), [
        owner,
        supervisor,
      ]);
    });

    for (final (code, status, type) in [
      (ApiErrorCodes.forbidden, 403, ForbiddenFailure),
      (ApiErrorCodes.validation, 400, ValidationFailure),
      (ApiErrorCodes.businessRule, 400, BusinessRuleFailure),
      (ApiErrorCodes.duplicateRecord, 409, ConflictFailure),
      (ApiErrorCodes.notFound, 404, NotFoundFailure),
    ]) {
      test('maps $code on a write to $type', () async {
        when(() => remote.updateMember(any())).thenThrow(
          ServerException('No', statusCode: status, code: code),
        );

        final result = await repository.updateMember(
          const MemberUpdate(
            userId: 'u',
            role: UserRole.viewer,
            isActive: true,
          ),
        );

        expect(result.getLeft().toNullable().runtimeType, type);
      });
    }

    test('maps a network error on save to NetworkFailure', () async {
      when(
        () => remote.updateSettings(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.updateSettings(draft);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test('addMember maps the model', () async {
      when(
        () => remote.addMember(any()),
      ).thenAnswer((_) async => BusinessMemberModel.fromJson(supervisorJson()));

      expect(
        (await repository.addMember(newSupervisor)).getRight().toNullable(),
        supervisor,
      );
    });
  });
}
