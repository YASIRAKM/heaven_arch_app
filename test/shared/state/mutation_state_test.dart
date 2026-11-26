import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';

void main() {
  const failure = Failure.conflict(message: 'Already posted.');

  group('MutationState', () {
    test('idle, running and equality', () {
      const idle = MutationState<int>.idle();

      expect(idle.isRunning, isFalse);
      expect(idle.running().isRunning, isTrue);
      expect(
        const MutationState<int>(result: 1),
        const MutationState(result: 1),
      );
    });

    test('resultToFuture completes with the value or the Failure', () async {
      expect(await resultToFuture<int>(const Right(2)), 2);
      await expectLater(
        resultToFuture<int>(const Left(failure)),
        throwsA(failure),
      );
    });
  });

  group('async write state', () {
    test('failureOf reads a Failure error only', () {
      expect(
        failureOf(const AsyncError<Object?>(failure, StackTrace.empty)),
        failure,
      );
      expect(
        failureOf(AsyncError<Object?>(StateError('x'), StackTrace.empty)),
        isNull,
      );
      expect(failureOf(const AsyncData<Object?>(1)), isNull);
    });

    test('confirmedValue is the value after a request was in flight', () {
      expect(confirmedValue<int>(const AsyncLoading(), const AsyncData(7)), 7);
      expect(
        confirmedValue<int>(const AsyncData(null), const AsyncData(7)),
        isNull,
      );
      expect(confirmedValue<int>(null, const AsyncData(7)), isNull);
    });
  });
}
