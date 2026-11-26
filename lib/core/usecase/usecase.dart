import 'package:heavens_architecture/core/utils/typedefs.dart';

/// A single application action (Single Responsibility).
///
/// Every use case:
/// * lives in `features/<feature>/domain/usecases/`,
/// * depends only on abstract repositories (Dependency Inversion),
/// * returns a [FutureEither] and never throws.
// ignore: one_member_abstracts
abstract interface class UseCase<T, Params> {
  FutureEither<T> call(Params params);
}

/// Same as [UseCase] but emits a stream of results.
// ignore: one_member_abstracts
abstract interface class StreamUseCase<T, Params> {
  StreamEither<T> call(Params params);
}

/// Parameter object for use cases that need no input.
final class NoParams {
  const NoParams();
}
