import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/business_settings/domain/business_settings_rules.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/week_day.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/add_business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/get_business_members.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/get_business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/update_business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/update_business_settings.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/business_settings_fixtures.dart';

class _MockRepository extends Mock implements BusinessSettingsRepository {}

Map<String, List<String>> _fields(Failure? failure) =>
    failure is ValidationFailure ? failure.fields : const {};

void main() {
  group('BusinessSettingsRules.checkSettings', () {
    test('accepts the example settings', () {
      expect(BusinessSettingsRules.checkSettings(draft), isNull);
    });

    test('accepts the inclusive bounds', () {
      final edge = draft.copyWith(
        halfDayUnits: Decimal.one,
        leaveUnits: Decimal.zero,
        monthlyToDailyDivisor: Decimal.fromInt(31),
      );

      expect(BusinessSettingsRules.checkSettings(edge), isNull);
    });

    test('flags each rule from UpdateBusinessRequestValidator', () {
      final bad = draft.copyWith(
        name: ' ',
        currency: 'RUPEE',
        timeZoneId: '',
        email: 'not-an-email',
        weekStartsOn: WeekDay.unknown,
        halfDayUnits: Decimal.parse('1.5'),
        leaveUnits: Decimal.parse('-0.1'),
        monthlyToDailyDivisor: Decimal.zero,
        quotationNumberPrefix: 'QT-1',
        settlementNumberPrefix: 'ABCDEFGHIJK',
      );

      expect(_fields(BusinessSettingsRules.checkSettings(bad)).keys, {
        'name',
        'currency',
        'timeZoneId',
        'email',
        'weekStartsOn',
        'halfDayUnits',
        'leaveUnits',
        'monthlyToDailyDivisor',
        'quotationNumberPrefix',
        'settlementNumberPrefix',
      });
    });

    test('an empty email is allowed', () {
      expect(
        BusinessSettingsRules.checkSettings(draft.copyWith(email: '')),
        isNull,
      );
    });
  });

  group('BusinessSettingsRules.checkNewMember', () {
    test('accepts a complete member', () {
      expect(BusinessSettingsRules.checkNewMember(newSupervisor), isNull);
    });

    test('flags email, name and role', () {
      const bad = NewMember(email: 'x', fullName: '', role: UserRole.unknown);

      expect(_fields(BusinessSettingsRules.checkNewMember(bad)).keys, {
        'email',
        'fullName',
        'role',
      });
    });
  });

  group('use cases', () {
    late _MockRepository repository;

    setUpAll(() {
      registerFallbackValue(draft);
      registerFallbackValue(newSupervisor);
      registerFallbackValue(
        const MemberUpdate(
          userId: 'u',
          role: UserRole.viewer,
          isActive: true,
        ),
      );
    });

    setUp(() => repository = _MockRepository());

    test('GetBusinessSettings returns the repository result', () async {
      when(
        () => repository.getSettings(),
      ).thenAnswer((_) async => Right(settings));

      expect(
        await GetBusinessSettings(repository).call(const NoParams()),
        Right<Failure, BusinessSettings>(settings),
      );
    });

    test('GetBusinessMembers returns the repository result', () async {
      when(
        () => repository.getMembers(),
      ).thenAnswer((_) async => Right([owner, supervisor]));

      final result = await GetBusinessMembers(
        repository,
      ).call(const NoParams());

      expect(result.getRight().toNullable(), [owner, supervisor]);
    });

    test('UpdateBusinessSettings saves a valid draft', () async {
      when(
        () => repository.updateSettings(any()),
      ).thenAnswer((_) async => Right(settings));

      final result = await UpdateBusinessSettings(repository).call(draft);

      expect(result, Right<Failure, BusinessSettings>(settings));
      verify(() => repository.updateSettings(draft)).called(1);
    });

    test('UpdateBusinessSettings stops an invalid draft', () async {
      final result = await UpdateBusinessSettings(
        repository,
      ).call(draft.copyWith(currency: 'X'));

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.updateSettings(any()));
    });

    test('AddBusinessMember passes a duplicate through', () async {
      const failure = Failure.conflict(
        message: 'This user is already a member of the business.',
        code: 'DUPLICATE_RECORD',
      );
      when(
        () => repository.addMember(any()),
      ).thenAnswer((_) async => const Left(failure));

      final result = await AddBusinessMember(repository).call(newSupervisor);

      expect(result, const Left<Failure, BusinessMember>(failure));
    });

    test('AddBusinessMember stops an invalid member', () async {
      final result = await AddBusinessMember(
        repository,
      ).call(const NewMember(email: '', fullName: 'A', role: UserRole.viewer));

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.addMember(any()));
    });

    test('UpdateBusinessMember passes the last-owner rule through', () async {
      const failure = Failure.businessRule(
        message: 'A business must keep at least one active owner.',
      );
      when(
        () => repository.updateMember(any()),
      ).thenAnswer((_) async => const Left(failure));

      final result = await UpdateBusinessMember(repository).call(
        MemberUpdate(
          userId: owner.userId,
          role: UserRole.administrator,
          isActive: true,
        ),
      );

      expect(result, const Left<Failure, BusinessMember>(failure));
    });

    test('UpdateBusinessMember refuses an unknown role', () async {
      final result = await UpdateBusinessMember(repository).call(
        const MemberUpdate(userId: 'u', role: UserRole.unknown, isActive: true),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.updateMember(any()));
    });
  });
}
