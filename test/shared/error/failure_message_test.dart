import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';

void main() {
  group('failureMessage', () {
    test('shows server-authored messages as they are', () {
      const failures = <Failure>[
        Failure.validation(message: 'v'),
        Failure.businessRule(message: 'b'),
        Failure.unauthorized(message: 'Invalid email or password.'),
        Failure.forbidden(message: 'f'),
        Failure.conflict(message: 'c'),
        Failure.invalidState(message: 'i'),
        Failure.rateLimited(message: 'r'),
      ];
      expect(failures.map(failureMessage), [
        'v',
        'b',
        'Invalid email or password.',
        'f',
        'c',
        'i',
        'r',
      ]);
    });

    test('not found says it may be an access problem', () {
      expect(
        failureMessage(
          const Failure.notFound(message: "Project 'x' was not found."),
        ),
        "Not found, or you don't have access.",
      );
    });

    test('server failure adds the trace id as a reference', () {
      expect(
        failureMessage(
          const Failure.server(
            message: 'An unexpected error occurred.',
            traceId: '00-abc',
          ),
        ),
        'An unexpected error occurred.\nReference: 00-abc',
      );
    });

    test('server failure without trace id is just the message', () {
      expect(failureMessage(const Failure.server(message: 'Nope')), 'Nope');
    });
  });

  group('failureFieldErrors', () {
    test('returns the first message per field', () {
      expect(
        failureFieldErrors(
          const Failure.validation(
            message: 'x',
            fields: {
              'email': ['Required.', 'Invalid.'],
              'name': ['Too long.'],
              'empty': [],
            },
          ),
        ),
        {'email': 'Required.', 'name': 'Too long.'},
      );
    });

    test('is empty for other failures', () {
      expect(failureFieldErrors(const Failure.network()), isEmpty);
    });
  });

  group('failureMessage for network failures', () {
    test('never shows the diagnostic message', () {
      expect(
        failureMessage(
          const Failure.network(message: 'The connection errored: XHR'),
        ),
        'No internet connection',
      );
    });

    test('has a fixed message for every kind', () {
      final messages = {
        for (final kind in NetworkErrorKind.values)
          failureMessage(Failure.network(message: 'dio text', kind: kind)),
      };
      expect(messages, hasLength(NetworkErrorKind.values.length));
      expect(messages.any((m) => m.contains('dio text')), isFalse);
    });

    test('words a timeout differently from no connection', () {
      expect(
        failureMessage(const Failure.network(kind: NetworkErrorKind.timeout)),
        contains('too long'),
      );
    });
  });
}
