---
trigger: glob
globs: "test/**, lib/**"
description: "Testing standards for Heavens Architecture: mirrored test/ tree, mocktail, required per-layer coverage, responsive tests, and determinism."
---
# Testing rules

- `test/` mirrors `lib/` (e.g. `lib/features/auth/domain/usecases/sign_in.dart` →
  `test/features/auth/domain/usecases/sign_in_test.dart`).
- Mocks use **mocktail**. Shared mocks go in `test/helpers/mocks.dart`, feature-specific ones next to the test.
  Call `registerFallbackValue` for custom param types used with `any()`.
- Required coverage for every feature:
  - **Use cases**: delegate to the repository and return its `Either` unchanged.
  - **Repository impls**: success → `Right(entity)`, each exception type → the matching `Left(Failure)`.
  - **Models**: `fromJson`/`toJson` round-trip and `toEntity()`.
  - **Controllers/notifiers**: with `ProviderContainer.test(overrides: [...])`, check loading → data and loading → error.
  - **Pages**: a widget test per page through `tester.pumpApp(...)` from `test/helpers/pump_app.dart`.
- Responsive UI: set `tester.view.physicalSize` and `devicePixelRatio = 1`, and `addTearDown(tester.view.reset)`.
- Tests are deterministic: no real network, no real timers (use `fakeAsync`), no real storage
  (`SharedPreferences.setMockInitialValues({})`).
- Arrange / Act / Assert. One behavior per `test`. Names describe behavior: `'returns NetworkFailure when offline'`.
- Done means: `flutter analyze` is clean and `flutter test` is green.
