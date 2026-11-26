// Real payloads from `HeavenArchitecture/docs/api/api-examples.json`
// (`POST /api/v1/auth/login`, `GET /api/v1/auth/me`). Tokens are shortened
// there already.

Map<String, dynamic> authResponseJson({
  String accessToken = 'eyJhbGciOiJIUzI1NiIs…',
  String refreshToken = 'q8Zt…(opaque, 64 chars)',
  String role = 'Owner',
}) => {
  'accessToken': accessToken,
  'accessTokenExpiresAtUtc': '2026-10-26T19:27:43.0329313Z',
  'expiresInSeconds': 3599,
  'refreshToken': refreshToken,
  'refreshTokenExpiresAtUtc': '2026-11-25T18:27:43.0440917Z',
  'user': {
    'id': '11111111-1111-4111-8111-111111111111',
    'fullName': 'Heaven Architecture Owner',
    'email': 'owner@heavenarchitecture.local',
    'role': role,
    'businessId': '22222222-2222-4222-8222-222222222222',
    'businessName': 'Heaven Architecture',
  },
};

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, Object?>{},
};

Map<String, dynamic> meResponseJson({String role = 'Owner'}) => {
  'id': '11111111-1111-4111-8111-111111111111',
  'fullName': 'Heaven Architecture Owner',
  'email': 'owner@heavenarchitecture.local',
  'phone': null,
  'role': role,
  'business': {
    'id': '22222222-2222-4222-8222-222222222222',
    'name': 'Heaven Architecture',
    'currency': 'INR',
    'timeZoneId': 'Asia/Kolkata',
  },
  'memberships': [
    {
      'businessId': '22222222-2222-4222-8222-222222222222',
      'businessName': 'Heaven Architecture',
      'role': role,
      'isDefault': true,
    },
  ],
};
