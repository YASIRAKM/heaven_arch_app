import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';

ServerException _server(String? code, {int? status, String message = 'm'}) =>
    ServerException(message, statusCode: status, code: code, traceId: 't-1');

void main() {
  group('mapErrorToFailure by error code', () {
    test('VALIDATION_ERROR becomes validation with fields', () {
      const e = ServerException(
        'One or more fields are invalid.',
        statusCode: 400,
        code: ApiErrorCodes.validation,
        fields: {
          'name': ["'Name' must not be empty."],
        },
        traceId: 't-1',
      );
      expect(
        mapErrorToFailure(e),
        const Failure.validation(
          message: 'One or more fields are invalid.',
          fields: {
            'name': ["'Name' must not be empty."],
          },
          traceId: 't-1',
        ),
      );
    });

    for (final code in [
      ApiErrorCodes.businessRule,
      ApiErrorCodes.fileUploadFailed,
      ApiErrorCodes.googleNotConfigured,
    ]) {
      test('$code becomes businessRule', () {
        expect(
          mapErrorToFailure(_server(code, status: 400)),
          Failure.businessRule(message: 'm', code: code, traceId: 't-1'),
        );
      });
    }

    test('UNAUTHENTICATED keeps the server message', () {
      expect(
        mapErrorToFailure(
          _server(
            ApiErrorCodes.unauthenticated,
            status: 401,
            message: 'Invalid email or password.',
          ),
        ),
        const Failure.unauthorized(
          message: 'Invalid email or password.',
          traceId: 't-1',
        ),
      );
    });

    test('FORBIDDEN becomes forbidden', () {
      expect(
        mapErrorToFailure(_server(ApiErrorCodes.forbidden, status: 403)),
        const Failure.forbidden(message: 'm', traceId: 't-1'),
      );
    });

    test('NOT_FOUND becomes notFound', () {
      expect(
        mapErrorToFailure(_server(ApiErrorCodes.notFound, status: 404)),
        const Failure.notFound(message: 'm', traceId: 't-1'),
      );
    });

    for (final code in [
      ApiErrorCodes.conflict,
      ApiErrorCodes.duplicateRecord,
      ApiErrorCodes.idempotencyConflict,
    ]) {
      test('$code becomes conflict', () {
        expect(
          mapErrorToFailure(_server(code, status: 409)),
          Failure.conflict(message: 'm', code: code, traceId: 't-1'),
        );
      });
    }

    for (final code in [
      ApiErrorCodes.invalidState,
      ApiErrorCodes.projectClosed,
    ]) {
      test('$code becomes invalidState', () {
        expect(
          mapErrorToFailure(_server(code, status: 409)),
          Failure.invalidState(message: 'm', code: code, traceId: 't-1'),
        );
      });
    }

    test('RATE_LIMITED becomes rateLimited', () {
      expect(
        mapErrorToFailure(_server(ApiErrorCodes.rateLimited, status: 429)),
        const Failure.rateLimited(message: 'm', traceId: 't-1'),
      );
    });

    for (final (code, status) in [
      (ApiErrorCodes.internalError, 500),
      (ApiErrorCodes.processingFailed, 502),
      (ApiErrorCodes.requestCancelled, 499),
    ]) {
      test('$code becomes server keeping code and trace id', () {
        expect(
          mapErrorToFailure(_server(code, status: status)),
          Failure.server(
            message: 'm',
            statusCode: status,
            code: code,
            traceId: 't-1',
          ),
        );
      });
    }

    test('code wins over status', () {
      expect(
        mapErrorToFailure(_server(ApiErrorCodes.notFound, status: 400)),
        isA<NotFoundFailure>(),
      );
    });
  });

  group('mapErrorToFailure by status when no known code', () {
    test('400 with fields becomes validation', () {
      const e = ServerException(
        'bad',
        statusCode: 400,
        fields: {
          'x': ['y'],
        },
      );
      expect(mapErrorToFailure(e), isA<ValidationFailure>());
    });

    test('400 without fields becomes server', () {
      expect(
        mapErrorToFailure(const ServerException('bad', statusCode: 400)),
        const Failure.server(message: 'bad', statusCode: 400),
      );
    });

    test('401 becomes unauthorized keeping the message', () {
      expect(
        mapErrorToFailure(const ServerException('nope', statusCode: 401)),
        const Failure.unauthorized(message: 'nope'),
      );
    });

    test('403, 404, 409 and 429 map to their cases', () {
      expect(
        mapErrorToFailure(const ServerException('a', statusCode: 403)),
        isA<ForbiddenFailure>(),
      );
      expect(
        mapErrorToFailure(const ServerException('a', statusCode: 404)),
        isA<NotFoundFailure>(),
      );
      expect(
        mapErrorToFailure(const ServerException('a', statusCode: 409)),
        isA<ConflictFailure>(),
      );
      expect(
        mapErrorToFailure(const ServerException('a', statusCode: 429)),
        isA<RateLimitedFailure>(),
      );
    });

    test('unknown code on 500 becomes server keeping the code', () {
      expect(
        mapErrorToFailure(
          const ServerException('boom', statusCode: 500, code: 'NEW_CODE'),
        ),
        const Failure.server(
          message: 'boom',
          statusCode: 500,
          code: 'NEW_CODE',
        ),
      );
    });
  });

  group('mapErrorToFailure for other errors', () {
    test('maps NetworkException to NetworkFailure', () {
      expect(
        mapErrorToFailure(const NetworkException('offline')),
        const Failure.network(message: 'offline'),
      );
    });

    test('keeps the NetworkException kind', () {
      expect(
        mapErrorToFailure(
          const NetworkException('t', kind: NetworkErrorKind.timeout),
        ),
        const Failure.network(message: 't', kind: NetworkErrorKind.timeout),
      );
    });

    test('maps CacheException to CacheFailure', () {
      expect(
        mapErrorToFailure(const CacheException('disk')),
        const Failure.cache(message: 'disk'),
      );
    });

    test('maps unknown errors to UnexpectedFailure', () {
      expect(mapErrorToFailure(StateError('x')), isA<UnexpectedFailure>());
    });
  });

  group('guard', () {
    test('returns Right on success', () async {
      final result = await guard(() async => 42);
      expect(result, const Right<Failure, int>(42));
    });

    test('returns Left on exception', () async {
      final result = await guard<int>(
        () async => throw const NetworkException('offline'),
      );
      expect(
        result,
        const Left<Failure, int>(Failure.network(message: 'offline')),
      );
    });
  });
}
