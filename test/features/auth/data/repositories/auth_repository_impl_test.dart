import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/auth/auth_tokens.dart';
import 'package:heavens_architecture/core/auth/persistent_token_store.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:heavens_architecture/features/auth/data/models/auth_response_model.dart';
import 'package:heavens_architecture/features/auth/data/models/me_response_model.dart';
import 'package:heavens_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_change.dart';
import 'package:heavens_architecture/features/auth/domain/entities/password_reset.dart';
import 'package:heavens_architecture/features/auth/domain/entities/registration.dart';
import 'package:heavens_architecture/features/auth/domain/entities/sign_in_credentials.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/auth_fakes.dart';
import '../auth_wire_fixtures.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

const _registration = Registration(
  businessName: 'New Co',
  fullName: 'Asha Rao',
  email: 'asha@example.com',
  password: 'Passw0rd!123',
);

void main() {
  late _MockRemote remote;
  late InMemoryKeyValueStorage storage;
  late PersistentTokenStore store;
  late AuthRepositoryImpl repository;

  const credentials = SignInCredentials(email: 'a@b.c', password: 'pw');

  AuthResponseModel response({String access = 'a2', String refresh = 'r2'}) =>
      AuthResponseModel.fromJson(
        authResponseJson(accessToken: access, refreshToken: refresh),
      );

  setUp(() {
    remote = _MockRemote();
    storage = InMemoryKeyValueStorage();
    store = PersistentTokenStore(storage, persistAccessToken: true);
    repository = AuthRepositoryImpl(remote: remote, tokens: store);
    when(() => remote.logout(any())).thenAnswer((_) async {});
  });

  group('signIn', () {
    test('saves the token pair and returns the user', () async {
      when(() => remote.login(any())).thenAnswer((_) async => response());

      final result = await repository.signIn(credentials);

      expect(result.getRight().toNullable()?.role, UserRole.owner);
      final saved = await store.read();
      expect(saved?.accessToken, 'a2');
      expect(saved?.refreshToken, 'r2');
    });

    test('sends the optional businessId', () async {
      when(() => remote.login(any())).thenAnswer((_) async => response());

      await repository.signIn(
        const SignInCredentials(
          email: 'a@b.c',
          password: 'pw',
          businessId: 'b',
        ),
      );

      final body = verify(() => remote.login(captureAny())).captured.single;
      expect((body as Map)['businessId'], 'b');
    });

    test('returns UnauthorizedFailure with the server text on 401', () async {
      when(() => remote.login(any())).thenThrow(
        const ServerException(
          'Invalid email or password.',
          statusCode: 401,
          code: ApiErrorCodes.unauthenticated,
        ),
      );

      final result = await repository.signIn(credentials);

      expect(
        result.getLeft().toNullable(),
        const Failure.unauthorized(message: 'Invalid email or password.'),
      );
      expect(await store.read(), isNull);
    });

    test('returns ForbiddenFailure with no active membership', () async {
      when(() => remote.login(any())).thenThrow(
        const ServerException(
          'No active membership.',
          statusCode: 403,
          code: ApiErrorCodes.forbidden,
        ),
      );

      final result = await repository.signIn(credentials);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('returns NetworkFailure when offline', () async {
      when(
        () => remote.login(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.signIn(credentials);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test('still signs in when the token write fails', () async {
      storage.failWrites = true;
      when(() => remote.login(any())).thenAnswer((_) async => response());

      final result = await repository.signIn(credentials);

      expect(result.isRight(), isTrue);
      expect((await store.read())?.refreshToken, 'r2');
    });
  });

  test('getAccount maps the me response', () async {
    when(
      () => remote.me(),
    ).thenAnswer((_) async => MeResponseModel.fromJson(meResponseJson()));

    final result = await repository.getAccount();

    expect(result.getRight().toNullable()?.business.currency, 'INR');
  });

  test('register maps DUPLICATE_RECORD to ConflictFailure', () async {
    when(() => remote.register(any())).thenThrow(
      const ServerException(
        'Email already registered.',
        statusCode: 409,
        code: ApiErrorCodes.duplicateRecord,
      ),
    );

    final result = await repository.register(_registration);

    expect(result.getLeft().toNullable(), isA<ConflictFailure>());
  });

  group('switchBusiness', () {
    setUp(() async {
      await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
    });

    test('saves the new pair and revokes the old refresh token', () async {
      when(
        () => remote.switchBusiness('b-2'),
      ).thenAnswer((_) async => response());

      final result = await repository.switchBusiness('b-2');

      expect(result.isRight(), isTrue);
      expect((await store.read())?.refreshToken, 'r2');
      verify(() => remote.logout('r1')).called(1);
    });

    test('keeps the old session when the switch is forbidden', () async {
      when(() => remote.switchBusiness('b-2')).thenThrow(
        const ServerException('Not a member.', statusCode: 403),
      );

      final result = await repository.switchBusiness('b-2');

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
      expect((await store.read())?.refreshToken, 'r1');
      verifyNever(() => remote.logout(any()));
    });
  });

  group('signOut', () {
    test('revokes the stored token and clears local tokens', () async {
      await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));

      final result = await repository.signOut();

      expect(result, right<Failure, Unit>(unit));
      verify(() => remote.logout('r1')).called(1);
      expect(await store.read(), isNull);
      expect(storage.values, isEmpty);
    });

    test('clears local tokens even when offline', () async {
      await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
      when(
        () => remote.logout(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.signOut();

      expect(result.isRight(), isTrue);
      expect(await store.read(), isNull);
    });

    test('never calls logout without a token', () async {
      final result = await repository.signOut();

      expect(result.isRight(), isTrue);
      verifyNever(() => remote.logout(any()));
    });

    test('also revokes a token rotated during the logout call', () async {
      await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
      when(() => remote.logout('r1')).thenAnswer((_) async {
        await store.save(
          const AuthTokens(accessToken: 'a2', refreshToken: 'r2'),
        );
      });

      await repository.signOut();

      verify(() => remote.logout('r2')).called(1);
      expect(await store.read(), isNull);
    });
  });

  group('password', () {
    setUp(() async {
      await store.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));
    });

    test('change clears local tokens on success', () async {
      when(() => remote.changePassword(any())).thenAnswer((_) async {});

      final result = await repository.changePassword(
        const PasswordChange(currentPassword: 'a', newPassword: 'b'),
      );

      expect(result.isRight(), isTrue);
      expect(await store.read(), isNull);
    });

    test('change keeps tokens and returns field errors on 400', () async {
      when(() => remote.changePassword(any())).thenThrow(
        const ServerException(
          'Validation failed.',
          statusCode: 400,
          code: ApiErrorCodes.validation,
          fields: {
            'currentPassword': ['Current password is incorrect.'],
          },
        ),
      );

      final result = await repository.changePassword(
        const PasswordChange(currentPassword: 'a', newPassword: 'b'),
      );

      final failure = result.getLeft().toNullable();
      expect(failure, isA<ValidationFailure>());
      expect(
        (failure! as ValidationFailure).fields,
        contains('currentPassword'),
      );
      expect((await store.read())?.refreshToken, 'r1');
    });

    test('reset clears local tokens on success', () async {
      when(() => remote.resetPassword(any())).thenAnswer((_) async {});

      final result = await repository.resetPassword(
        const PasswordReset(email: 'a@b.c', token: '1', newPassword: 'b'),
      );

      expect(result.isRight(), isTrue);
      expect(await store.read(), isNull);
    });

    test('forgot returns RateLimitedFailure on 429', () async {
      when(() => remote.forgotPassword(any())).thenThrow(
        const ServerException(
          'Too many requests.',
          statusCode: 429,
          code: ApiErrorCodes.rateLimited,
        ),
      );

      final result = await repository.requestPasswordReset('a@b.c');

      expect(result.getLeft().toNullable(), isA<RateLimitedFailure>());
    });
  });

  test('hasSavedSession reflects the token store', () async {
    expect(await repository.hasSavedSession(), right<Failure, bool>(false));

    await store.save(const AuthTokens(accessToken: null, refreshToken: 'r1'));

    expect(await repository.hasSavedSession(), right<Failure, bool>(true));
  });
}
