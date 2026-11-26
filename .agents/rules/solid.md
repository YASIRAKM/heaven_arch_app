---
trigger: always_on
description: "SOLID principles enforced on every change in Heavens Architecture, with a quick review checklist."
---
# SOLID: enforced on every change

Check each principle before finishing a task. If a change breaks one, refactor before moving on.

## S: Single Responsibility
- One use case = one class = one public `call()`.
- A widget either **lays out** UI or **binds state**, not both at length. Split once a `build` passes about 80 lines.
- Repositories coordinate data sources; they do not parse JSON (models do) or format UI strings (presentation does).
- Notifiers hold UI state and call use cases; they do not build requests or touch Dio or storage.

## O: Open/Closed
- Extend through new implementations, not by editing `switch`/`if` chains on types.
  Example: add `GraphQlApiClient implements ApiClient` and leave `DioApiClient` untouched.
- New Dio behavior goes in a new `Interceptor`, not in `DioApiClient`.
- Use `sealed` classes plus exhaustive `switch` for closed sets (`Failure`). The compiler then flags every place to update.

## L: Liskov Substitution
- Every implementation must honor the interface contract: same error semantics
  (`KeyValueStorage` impls throw only `CacheException`; `ApiClient` impls throw only
  `ServerException`/`NetworkException`), no narrower inputs, no surprise side effects.
- Do not override a method only to throw `UnimplementedError` in production code.
- Mocks and fakes in tests must be valid substitutes, too.

## I: Interface Segregation
- Keep interfaces small and client-specific. Split read and write responsibilities when consumers only need one
  (e.g. `UserReader` / `UserWriter`) instead of one fat `UserService`.
- Do not add a method to a shared interface such as `ApiClient` or `KeyValueStorage` for one feature's needs.
  Create a feature-level abstraction instead.

## D: Dependency Inversion
- High-level code (use cases, repositories, notifiers) depends on **abstractions** injected
  through constructors.
- Concrete types are instantiated **only** inside `@riverpod` provider functions
  (`core/providers/core_providers.dart`, `features/*/presentation/providers/*_providers.dart`, `app/di/feature_bindings.dart`).
- Never call `Dio()`, `SharedPreferences.getInstance()`, `FlutterSecureStorage()` or
  `Connectivity()` outside a provider.
- Never `ref.read` inside domain or data classes. Pass dependencies through the constructor.

## Quick review checklist
- [ ] Does any domain file import Flutter, Riverpod or Dio? (must be no)
- [ ] Does any class have more than one reason to change?
- [ ] Is every dependency an interface passed through the constructor?
- [ ] Are concrete classes created only in providers?
- [ ] Can each implementation be swapped with a mock without changing callers?
