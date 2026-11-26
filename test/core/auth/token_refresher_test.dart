import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/auth/token_refresher.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mocks.dart';

void main() {
  late MockApiClient api;
  late ApiTokenRefresher refresher;

  setUp(() {
    api = MockApiClient();
    refresher = ApiTokenRefresher(api);
  });

  test('posts the refresh token and parses the rotated pair', () async {
    when(
      () => api.post<Object?>('auth/refresh', data: any(named: 'data')),
    ).thenAnswer(
      (_) async => {
        'data': {
          'accessToken': 'a2',
          'accessTokenExpiresAtUtc': '2026-10-26T19:27:43.3033891Z',
          'expiresInSeconds': 3599,
          'refreshToken': 'r2',
          'refreshTokenExpiresAtUtc': '2026-11-25T18:27:43.3035348Z',
          'user': <String, Object?>{},
        },
        'meta': <String, Object?>{},
      },
    );

    final tokens = await refresher.refresh('r1');

    verify(
      () => api.post<Object?>('auth/refresh', data: {'refreshToken': 'r1'}),
    ).called(1);
    expect(tokens.accessToken, 'a2');
    expect(tokens.refreshToken, 'r2');
    expect(tokens.refreshTokenExpiresAtUtc?.isUtc, isTrue);
  });

  test('throws ServerException on a response without tokens', () async {
    when(
      () => api.post<Object?>(any(), data: any(named: 'data')),
    ).thenAnswer(
      (_) async => {
        'data': {'accessToken': 'a2'},
        'meta': <String, Object?>{},
      },
    );

    await expectLater(refresher.refresh('r1'), throwsA(isA<ServerException>()));
  });

  test('passes a 401 through for the coordinator to decide', () async {
    when(() => api.post<Object?>(any(), data: any(named: 'data'))).thenThrow(
      const ServerException('Refresh token has been revoked.', statusCode: 401),
    );

    await expectLater(
      refresher.refresh('r1'),
      throwsA(
        isA<ServerException>().having((e) => e.statusCode, 'status', 401),
      ),
    );
  });
}
