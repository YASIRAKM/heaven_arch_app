---
name: codegen
description: >-
  Run build_runner code generation for Riverpod, freezed, and json_serializable in Heavens Architecture
  and fix generator errors. Use after adding or changing @riverpod, @freezed, or @JsonSerializable code,
  or when *.g.dart / *.freezed.dart files are missing or stale.
---

# Codegen

Run from the `heavens_architecture` project root using **Flutter's** Dart (not `C:\dart-sdk`):

```powershell
C:\flutter\bin\dart.bat run build_runner build --force-jit
```

- `--force-jit` is required. AOT mode fails with `"'dart compile' does not support build hooks"`.
- `--delete-conflicting-outputs` is obsolete in this `build_runner` version; don't pass it.
- If `dart` reports SDK 3.2.3 or `"requires SDK version ^3.10.7"`, the wrong Dart is on `PATH`.
  Use the full path above.

## Fixing failures
- `part '<file>.g.dart';` / `part '<file>.freezed.dart';` must match the file name exactly.
- `freezed` 3 classes must be declared `sealed class X with _$X` (unions) or
  `abstract class X with _$X` (single constructor).
- Riverpod functional providers take `Ref ref` as their first parameter. Notifier classes extend `_$ClassName`.
- After generation, run `flutter analyze` and fix any errors in hand-written code. Never edit generated files.
