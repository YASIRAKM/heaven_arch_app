---
trigger: always_on
description: "Riverpod v3 codegen rules: @riverpod declarations, keepAlive usage, ref.watch/read/listen, testing overrides, and build_runner."
---
# Riverpod rules (v3, codegen)

## Declaring providers
- **Codegen only.** Every file with providers has `part '<file>.g.dart';` and uses
  `@riverpod` (auto-dispose) or `@Riverpod(keepAlive: true)`.
- Functional providers for dependencies:
  ```dart
  @riverpod
  AuthRepository authRepository(Ref ref) =>
      AuthRepositoryImpl(remote: ref.watch(authRemoteDataSourceProvider));
  ```
- Class providers (`Notifier` / `AsyncNotifier`) for mutable UI state:
  ```dart
  @riverpod
  class ProfileController extends _$ProfileController {
    @override
    Future<Profile> build() async {
      final result = await ref.watch(getProfileProvider).call(const NoParams());
      return result.fold((f) => throw f, (p) => p);
    }
  }
  ```
- Provider return types are **abstractions** (repository/data-source interfaces), never `*Impl`.
- `keepAlive: true` only for app-wide singletons (config, logger, Dio, storage, router, theme,
  session). Feature state stays auto-dispose.
- `sharedPreferencesProvider` throws until it is overridden in `bootstrap.dart`. Keep that pattern for any
  dependency that needs async initialization before `runApp`.

## Using providers
- `ref.watch` in `build` methods and provider bodies. `ref.read` only in callbacks (`onPressed`, etc.).
- `ref.listen` for side effects (snackbars, navigation), never inside `build` logic branches.
- Use `select` to rebuild on part of a state only: `ref.watch(p.select((s) => s.name))`.
- Handle `AsyncValue` with `switch`/`when` and cover loading, error and data every time.
- After an `await` inside a Notifier, check `ref.mounted` before setting `state`.
- Widgets are `ConsumerWidget`/`ConsumerStatefulWidget`. Use `Consumer` only for small rebuild scopes.

## Don'ts
- No `StateProvider`, `StateNotifierProvider` or `ChangeNotifierProvider` (legacy).
- No global mutable singletons. Everything goes through providers.
- No business logic inside widgets or provider *functions*. Put it in use cases.
- Don't pass `Ref`/`WidgetRef` into domain or data classes.

## Testing
- Unit test providers with `ProviderContainer.test(overrides: [...])`.
- Override at the abstraction: `authRepositoryProvider.overrideWithValue(MockAuthRepository())`.
- Widget tests wrap in `ProviderScope(overrides: ...)`; see `test/helpers/pump_app.dart`.

## Codegen
Run `C:\flutter\bin\dart.bat run build_runner build --force-jit` after adding or changing any
`@riverpod`, `@freezed` or `@JsonSerializable` declaration. Never edit generated files.
