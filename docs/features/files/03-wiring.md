# Files and shared links: UI and Wiring

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

No prototype screen exists for a file, so the View is built from the shared kit with its wiring (UI stage folded in).

## 1. Plan

### Goal
Any member can open `/files/{fileId}` (from an attachment link or a deep link), see the file's name, type, size,
owner and upload time, then "Open" it or "Download" it.

### Screen binding
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `FileViewerView` | proposed `/files/:fileId` (top level, outside the four destinations) | `FileInfoController(fileId)`, `FileActionController` | `GetFileInfo`, `OpenFile`, `SaveFile` (`SaveSharedFile` on the controller for later use) | any member; 404 shows "Not found, or you don't have access." with a way back |

### Actions
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| `onOpen` | `FileActionController.open` | `OpenFile` | snackbar "Opened in a new window." | danger callout with the shared failure text |
| `onSave` | `FileActionController.save` | `SaveFile` | snackbar "File saved."; silent when no location (cancel, or web download) | same |
| `onRetry` | invalidate `fileInfoControllerProvider(fileId)` | `GetFileInfo` | reload | same |
| `onBack` | pop, else go home | none | | |

One action at a time; a second tap while one runs is ignored and the buttons are disabled.

### Invalidation
None: no write changes server data.

## 2. Review
**Reviewed by:** Claude on 2026-11-21.

| Finding | Severity | Resolution |
|---|---|---|
| Snackbar from `build` would repeat | Medium | `ref.listen` on the action controller, only on the running to finished transition |
| No in-app renderer on all six platforms without a new package | Info | "Open" hands the link to the browser or platform viewer (F14 launcher); no new package |
| Not found and forbidden should not offer retry | Check | `AsyncValueView` offers "Back" instead |

### Approval
Approved by user on 2026-11-19 (direct answer): decisions 3 and 4 (see [02-logic.md](02-logic.md)).

## 3. Execution

### Changes
- `lib/features/files/presentation/files_routes.dart`, `file_labels.dart`
- `presentation/providers/file_controllers.dart`
- `presentation/pages/file_viewer_page.dart`
- `presentation/widgets/file_viewer_view.dart`
- Tests: `test/features/files/presentation/files_presentation_test.dart` (labels, controllers loading to data and to
  error, open, save with and without a location, failure kept, shared save; page details, open confirmation, failed
  download message, not found without retry, 320 px at 2x text).

### Deviations from plan
None.

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/files test/features/files` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/files` | `+34: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Integration: register the route; link attachment rows in projects, bills, fleet and equipment to it.
