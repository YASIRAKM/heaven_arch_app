import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/network/api_error_parser.dart';

void main() {
  group('parseServerError', () {
    test('reads code, message, fields and traceId from the envelope', () {
      final e = parseServerError(
        statusCode: 400,
        body: {
          'error': {
            'code': 'VALIDATION_ERROR',
            'message': 'One or more fields are invalid.',
            'fields': {
              'name': ["'Name' must not be empty."],
              'lines[0].quantity': [
                'Must be at least 0.',
                'Too many decimals.',
              ],
            },
            'traceId': '00-abc-def-01',
          },
        },
      );

      expect(e.statusCode, 400);
      expect(e.code, 'VALIDATION_ERROR');
      expect(e.message, 'One or more fields are invalid.');
      expect(e.traceId, '00-abc-def-01');
      expect(e.fields, {
        'name': ["'Name' must not be empty."],
        'lines[0].quantity': ['Must be at least 0.', 'Too many decimals.'],
      });
    });

    test('accepts null fields and traceId', () {
      final e = parseServerError(
        statusCode: 404,
        body: {
          'error': {
            'code': 'NOT_FOUND',
            'message': "Project 'x' was not found.",
            'fields': null,
            'traceId': null,
          },
        },
      );

      expect(e.code, 'NOT_FOUND');
      expect(e.fields, isEmpty);
      expect(e.traceId, isNull);
    });

    test('decodes a JSON string body', () {
      final e = parseServerError(
        statusCode: 429,
        body:
            '{"error":{"code":"RATE_LIMITED","message":"Too many requests. Please slow down.","traceId":"t"}}',
      );

      expect(e.code, 'RATE_LIMITED');
      expect(e.message, 'Too many requests. Please slow down.');
    });

    test('falls back to the status message when error has no message', () {
      final e = parseServerError(
        statusCode: 500,
        body: {
          'error': {'code': 'INTERNAL_ERROR'},
        },
        statusMessage: 'Internal Server Error',
      );

      expect(e.message, 'Internal Server Error');
      expect(e.code, 'INTERNAL_ERROR');
    });

    test('reads a legacy top-level message', () {
      final e = parseServerError(statusCode: 400, body: {'message': 'Bad'});

      expect(e.message, 'Bad');
      expect(e.code, isNull);
    });

    test('handles a non-JSON body', () {
      final e = parseServerError(
        statusCode: 502,
        body: '<html>Bad gateway</html>',
        statusMessage: 'Bad Gateway',
      );

      expect(e.message, 'Bad Gateway');
      expect(e.statusCode, 502);
    });

    test('handles a null body with no status message', () {
      final e = parseServerError(statusCode: 503);

      expect(e.message, 'Server error');
    });

    test('ignores malformed field entries', () {
      final e = parseServerError(
        body: {
          'error': {
            'code': 'VALIDATION_ERROR',
            'message': 'x',
            'fields': {
              'a': 'single message',
              'b': [1, 'kept'],
              'c': 5,
            },
          },
        },
      );

      expect(e.fields, {
        'a': ['single message'],
        'b': ['kept'],
      });
    });
  });
}
