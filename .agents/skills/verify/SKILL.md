---
name: verify
description: >-
  Verify Heavens Architecture is healthy: format, static analysis, tests, architecture-boundary checks,
  and optional web/windows builds. Use before declaring any task done, or when the user asks to check,
  verify, validate, or make sure everything works.
---

# Verify

Run these steps in order from `heavens_architecture` and stop at the first failure. Fix it, then re-run from that step.

1. **Format**: `C:\flutter\bin\dart.bat format lib test`
2. **Analyze**: `flutter analyze`. It must print `No issues found!`.
3. **Architecture boundaries**:
   a. **Import-boundary script** (must exit 0 and print `PASS`). Run from `heavens_architecture`:
      ```powershell
      powershell -NoProfile -ExecutionPolicy Bypass -File .agents\skills\verify\check_boundaries.ps1
      "exit code: $LASTEXITCODE"
      ```
      See [check_boundaries.ps1](./check_boundaries.ps1). It skips `*.g.dart` / `*.freezed.dart`, prints every hit as `path:line: import`, and exits 1 on any of:
      - a file in `lib/features/<x>/` importing or exporting
        `package:heavens_architecture/features/<y>/(data|presentation|di)/` where `<y>` is not `<x>`
        (cross-feature use is domain only; bind interfaces in `lib/app/di/feature_bindings.dart`);
      - a file in `lib/shared/` or `lib/core/` importing any feature's `data/`, `presentation/`, or `di/`;
      - a file in any `domain/` folder under `lib/` importing `package:flutter/`, `flutter_riverpod`, `riverpod`,
        `riverpod_annotation`, `hooks_riverpod`, or `dio`;
      - a relative import (`'./'` or `'../'`) anywhere in `lib/`, which would also bypass the checks above.
      Paste the script output into the stage doc's Verify section.
   b. Also search `lib/` (with `rg` / `Select-String`). Each search must return no matches:
      - `/data/` imports inside `lib/features/*/presentation/pages/**` or `widgets/**`
      - `dart:io` anywhere in `lib/` (outside files with conditional imports)
      - `print(` in `lib/`
      - `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, or `Connectivity(`
        outside `lib/core/providers/` and `lib/bootstrap.dart`
4. **Tests**: `flutter test`. All must pass.
5. **Builds** (when platform code, plugins, or `pubspec.yaml` changed, or the user asks):
   - `flutter build web`
   - `flutter build windows`
   iOS and macOS can't be built on this Windows machine. Say so instead of claiming they were verified.

Report each step with pass or fail. When something fails, include the relevant output lines.
