---
name: new-usecase
description: >-
  Add a single use case to an existing feature in Heavens Architecture, including the repository method,
  data source call, provider wiring, and tests. Use when the user asks to add an action, operation,
  endpoint, or business rule to an existing feature.
---

# New use case

Input: the feature name and the action (e.g. `auth` + "refresh session").

## Steps
1. Locate `lib/features/<feature>/` and read its repository interface, impl, and providers file.
2. **Domain**
   - Add the method to `domain/repositories/<feature>_repository.dart` returning `FutureEither<T>`.
     If the interface is getting fat, or callers only need this one method, split it (ISP).
   - Create `domain/usecases/<verb>_<noun>.dart`:
     ```dart
     final class RefreshSession implements UseCase<Session, NoParams> {
       const RefreshSession(this._repository);
       final AuthRepository _repository;
       @override
       FutureEither<Session> call(NoParams params) => _repository.refreshSession();
     }
     ```
3. **Data**: add the data source method (throws `AppException`) and implement the repository
   method with `guard(() async => (await _remote.x()).toEntity())`.
4. **Presentation**: in `presentation/providers/<feature>_providers.dart` add
   ```dart
   @riverpod
   RefreshSession refreshSession(Ref ref) =>
       RefreshSession(ref.watch(authRepositoryProvider));
   ```
   and call it from the relevant controller (never directly from a widget).
5. **Tests**: use case test (mock repo with `mocktail`), repository impl tests for success and failures,
   and the controller test update.
6. Run the `codegen` skill, then the `verify` skill.
