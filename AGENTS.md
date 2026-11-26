# Heavens Architecture

Flutter app for **Android, iOS, Web, Windows, macOS and Linux**, built with
**Riverpod (codegen)**, **Clean Architecture** (feature-first) and strict **SOLID**.

Detailed rules live in `.agents/rules/` and load automatically (either always-on or glob-scoped):
`architecture.md`, `solid.md`, `riverpod.md`, `code-style.md`, `testing.md`, `platforms.md`,
`workflow.md`, `flutter-quality.md`, `react-to-flutter.md`, `dotnet-to-flutter.md`, `wiring.md`.

Project skills in `.agents/skills/`: `new-feature`, `new-usecase`, `codegen`, `verify`,
`feature-workflow`, `port-react-ui`, `port-dotnet-logic`, `wire-feature`, `rules`.
Use the `rules` skill to list or load any rule on demand outside its glob scope.

## Workflow policy (read first)
Every change goes **plan → review → execute**, then verify and document. See
`.agents/rules/workflow.md`. Wait for approval after review. Progress is tracked in
`docs/features/README.md`, which also lists foundation work that must land before features.

This app is the Flutter port of WorkLedger: UI from `../workledger-operations` (React prototype, fake
data), logic from `../HeavenArchitecture` (ASP.NET Core API, the source of truth).

## Toolchain gotchas (read first)
- A standalone Dart 3.2.3 at `C:\dart-sdk` shadows Flutter's Dart on PATH. **Always call
  Flutter's Dart** for `dart` commands: `C:\flutter\bin\dart.bat` (or `flutter pub run ...`).
- `build_runner` must run with `--force-jit` (AOT compile fails on packages with native build hooks).
  `--delete-conflicting-outputs` is obsolete in this `build_runner` version.
- Riverpod packages are pinned to the newest versions compatible with Flutter 3.38 / Dart 3.10.
  `riverpod_lint` / `custom_lint` are NOT installed (need Dart >= 3.12). Do not add them
  until Flutter is upgraded.

## Commands
```sh
flutter pub get
C:\flutter\bin\dart.bat run build_runner build --force-jit   # codegen (one-off)
C:\flutter\bin\dart.bat run build_runner watch --force-jit   # codegen (watch)
C:\flutter\bin\dart.bat format lib test
flutter analyze                                             # must report "No issues found!"
flutter test                                                # all tests must pass
flutter run -d chrome | -d windows | -d <device-id>
flutter build web | windows | apk
```
Run with config: `--dart-define=FLAVOR=dev|staging|prod --dart-define=API_BASE_URL=https://...`

## Layout
```
lib/
  main.dart · bootstrap.dart        entry point, error zones, ProviderScope overrides
  app/                              App widget, router (go_router), shell, theme, di/
  core/                             cross-cutting: config, error, network, storage, usecase,
                                    logging, platform, providers (composition root)
  shared/                           reusable UI: responsive breakpoints, adaptive widgets
  features/<feature>/               domain/ · data/ · presentation/
test/                               mirrors lib/; helpers/ has mocks + pumpApp
```

## Non-negotiables
1. Dependency rule: `presentation → domain ← data`. Domain is pure Dart (no Flutter, Dio, Riverpod).
2. Depend on abstractions (`ApiClient`, `KeyValueStorage`, `NetworkInfo`, `AppLogger`, repositories).
   Concrete classes are wired **only** in Riverpod providers.
3. Repositories return `FutureEither<T>` (wrap with `guard()`); never throw across layers.
4. Riverpod codegen only (`@riverpod` / `@Riverpod(keepAlive: true)`); no hand-written providers.
5. No business logic in widgets. No `dart:io` in shared code. No `print`.
6. Every new use case, repository and notifier gets a unit test. After changes run the `verify` skill.
7. Never edit `*.g.dart` / `*.freezed.dart`; regenerate them via the `codegen` skill.
