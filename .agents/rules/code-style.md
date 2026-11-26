---
trigger: always_on
description: "Dart/Flutter lints, package imports, formatting, immutability, class modifiers, error handling, and logging conventions."
---
# Code style

- Lints: `very_good_analysis` (see `analysis_options.yaml`). `flutter analyze` must be clean.
  Avoid `// ignore:`. When it really can't be avoided, add a reason comment on the same line.
- Imports: always `package:heavens_architecture/...` in `lib/`. No relative imports in `lib/`.
- Format with `C:\flutter\bin\dart.bat format` (the Antigravity `PostToolUse` hook runs this automatically on edited `.dart` files).
- Immutability: entities, models, states and params are `@freezed` or `final class` with `final` fields.
  Use `const` constructors wherever possible.
- Class modifiers: prefer `final class` for implementations, `abstract interface class` for contracts,
  `sealed class` for closed hierarchies, `abstract final class` for static-only holders.
- Errors: data layer throws `AppException` subclasses, domain and presentation use `Failure`. Never
  `catch (e)` without `on`. Use `on Object catch` only at boundaries (`guard`, storage wrappers).
- Logging: inject `AppLogger` (via `appLoggerProvider`). Never use `print`/`debugPrint`.
- Strings and paths: route paths only in `app/router/routes.dart`, storage keys only in
  `core/constants/app_constants.dart` (`StorageKeys`).
- Widgets: keep each one small, extract private widgets as classes (not methods returning
  widgets), pass only the data a widget needs.
- Theming: read colors and text styles from `Theme`/`context.colorScheme`/`context.textTheme`.
  No hard-coded colors outside `app/theme/`.
- Comments explain *why*, not *what*. Public abstractions get a short `///` doc.
- Futures: don't drop them. Use `await` or wrap fire-and-forget calls in `unawaited(...)`.
