import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../auth_wire_fixtures.dart';

void main() {
  late MockApiClient api;
  late AuthRemoteDataSourceImpl source;

  setUp(() {
    api = MockApiClient();
    source = AuthRemoteDataSourceImpl(api);
  });

  void stubPost(Object? body) => when(
    () => api.post<Object?>(any(), data: any(named: 'data')),
  ).thenAnswer((_) async => body);

  test('login posts the body to auth/login and parses tokens', () async {
    stubPost(envelope(authResponseJson()));

    final response = await source.login({'email': 'a@b.c'});

    verify(
      () => api.post<Object?>('auth/login', data: {'email': 'a@b.c'}),
    ).called(1);
    expect(response.tokens.refreshToken, 'q8Zt…(opaque, 64 chars)');
  });

  test('register posts to auth/register', () async {
    stubPost(envelope(authResponseJson()));

    await source.register({'businessName': 'X'});

    verify(
      () => api.post<Object?>('auth/register', data: {'businessName': 'X'}),
    ).called(1);
  });

  test('me gets auth/me and parses the account', () async {
    when(
      () => api.get<Object?>('auth/me'),
    ).thenAnswer((_) async => envelope(meResponseJson()));

    final me = await source.me();

    expect(me.business.name, 'Heaven Architecture');
  });

  test('switchBusiness sends the businessId', () async {
    stubPost(envelope(authResponseJson()));

    await source.switchBusiness('b-2');

    verify(
      () => api.post<Object?>(
        'auth/switch-business',
        data: {'businessId': 'b-2'},
      ),
    ).called(1);
  });

  test('logout always sends the refresh token', () async {
    stubPost(null);

    await source.logout('r1');

    verify(
      () => api.post<Object?>('auth/logout', data: {'refreshToken': 'r1'}),
    ).called(1);
  });

  test('forgotPassword trims the email', () async {
    stubPost({'message': 'sent'});

    await source.forgotPassword(' a@b.c ');

    verify(
      () => api.post<Object?>('auth/forgot-password', data: {'email': 'a@b.c'}),
    ).called(1);
  });

  test('change and reset password post to their paths', () async {
    stubPost(null);

    await source.changePassword({'currentPassword': 'a'});
    await source.resetPassword({'token': '1'});

    verify(
      () => api.post<Object?>(
        'auth/change-password',
        data: {'currentPassword': 'a'},
      ),
    ).called(1);
    verify(
      () => api.post<Object?>('auth/reset-password', data: {'token': '1'}),
    ).called(1);
  });

  test('passes ServerException through', () async {
    when(
      () => api.post<Object?>(any(), data: any(named: 'data')),
    ).thenThrow(const ServerException('Invalid', statusCode: 401));

    await expectLater(
      source.login(const {}),
      throwsA(isA<ServerException>()),
    );
  });
}
