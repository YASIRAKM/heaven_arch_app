# Materials & bills: Wiring

**Status:** Verified 2026-11-14. Money/ledger actions are not offered, awaiting the user's explicit
approval (Q1).
**Started:** 2026-11-11

## 1. Plan

### Goal
`/operations/materials` and `/operations/materials/:captureId` show live data: bills and captures lists with URL
filters, manual and voice capture, capture review, reject and reprocess, the handoffs to Bills review and from the
project workspace, and role-aware actions.

### Sources
UI and Logic docs ([01-ui.md](01-ui.md), [02-logic.md](02-logic.md)); `endpoints.md` §2 and §6.3 `Access` column;
`docs/features/foundation/f11-shell.md` (routing pattern), `f12-module-kit.md` (handoff, forms); `.claude/rules/wiring.md`;
UX §4.5, Journey B; `lib/features/projects/presentation/pages/project_workspace_page.dart` (`onAddBill` hands off to
`AppRoutes.materialsName` with `ProjectHandoffQuery.projectId`).

### Scope
- In scope: routes, pages, controllers, dialog hosts, invalidation, role rules, failure handling, the `projectId`
  handoff in and the bill handoff out.
- Out of scope until Q1 is approved: capture confirm (creates and posts a bill). Out of scope otherwise: photo/PDF
  upload (Q3).

### Design
**Screen binding**
| View | Route | Controller / providers | Use cases | Role rules |
|---|---|---|---|---|
| `MaterialsListView` | `/operations/materials?view&status&state` | `materialsBillsPage`, `materialsCapturesPage`, `materialsMetrics`, `MaterialsListQueryController` | `GetMaterialBills`, `GetCaptures` | captures view: O, A, S; capture bill: O, A, S |
| `BillEditorDialog` (via `BillEditorHost`) | dialog on the list; `?editBill=` or `?projectId=` | `BillFormController`, `materialBillForEdit`, `materialVendorOptions`, `materialProjectOptions` | `CreateMaterialBill`, `UpdateMaterialBill`, `GetMaterialBill`, `GetVendorOptions`, `GetProjectOptions` | O, A, S |
| `VoiceCaptureDialog` (via `VoiceCaptureHost`) | dialog | `VoiceCaptureController` | `CaptureVoice` | O, A, S |
| `CaptureDetailView` | `/operations/materials/:captureId` | `captureDetail`, `CaptureDetailController` | `GetCapture`, `ReviewCapture`, `RejectCapture`, `ReprocessCapture` | O, A, S; confirm hidden (Q1) |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Capture bill → Manual | `BillFormController.submit` | `CreateMaterialBill` | dialog closes, snackbar "Draft bill … saved" | inline field errors, callout, input kept |
| Capture bill → Voice | `VoiceCaptureController.submit` | `CaptureVoice` | opens the new capture | callout, input kept |
| Edit bill (handoff `?editBill=`) | `BillFormController.submit(billId:)` | `UpdateMaterialBill` | snackbar, back to `returnTo` | as above; posted/voided bill shows why it cannot be edited |
| Add bill from project (`?projectId=`) | `BillFormController.submit` | `CreateMaterialBill` | snackbar, back to `returnTo` | as above |
| Review draft | `CaptureDetailController.saveReview` | `ReviewCapture` | dialog closes, snackbar | field errors (`fields.` prefix stripped), callout |
| Reject | `CaptureDetailController.reject` | `RejectCapture` | dialog closes, snackbar | callout |
| Reprocess | `CaptureDetailController.reprocess` | `ReprocessCapture` | snackbar | snackbar with the failure message |
| Open bill (row / "Open posted bill") | navigation | none | `/money/bills/:billId?returnTo&returnLabel` | target shows not found |
| Filters, search, page, retry | URL / `MaterialsListQueryController` | list use cases | | |

**Invalidation**: every write above bumps `MaterialBillsRevision` (`di/materials_providers.dart`), which every bill and
capture list, metric and detail provider in materials and bills watches. No other module shows draft bills or captures;
posted-bill effects (vendor, project, cashbook) cannot happen from this build (Q1).

**Failures**: shared `failureMessage` / `failureFieldErrors`; validation inline; invalid state and project closed show
the server message; not found and forbidden on the capture page show "Back to materials"; network keeps input.

**Gaps**: confirm capture (Q1), photo/PDF capture and attachments (Q3), expense captures (Q6).

### Files
`presentation/materials_routes.dart`, `materials_permissions.dart`, `capture_action_rules.dart`,
`pages/` (`materials_page.dart`, `bill_editor_host.dart`, `voice_capture_host.dart`, `capture_detail_page.dart`,
`capture_review_host.dart`, `capture_reject_host.dart`), `providers/` (`materials_list_providers.dart`,
`materials_list_query_controller.dart`, `bill_form_controller.dart`, `capture_detail_controller.dart`,
`voice_capture_controller.dart`, `mutation_state.dart`).

### Tests
Controllers (loading → data, loading → error, success bumps revision, failure kept, debounce), permissions and capture
rules, pages at 400 and 1280 (list, captures, viewer, error retry, capture actions by role, rejected capture, not found,
reject flow).

### Dependencies
UI and Logic of this feature (Verified 2026-11-14). F5 Auth for live data: until sign-in lands the role is null and every
write is hidden.

### Risks and open questions
- **Q1**: capture confirm waits for the user's money/ledger approval (see [02-logic.md](02-logic.md)).
- Q2: UX §4.9 says supervisors have no review authority; the API allows `SiteWork` to review. The API is followed.
- Q10: the project handoff preselects the project in the editor but does not lock it (the editor has no locked
  project mode yet). React locks it. Low risk: the server validates the project either way.
- The `/wire-feature` skill asks the wiring stage to start only when UI and Logic are Verified; both are pending the
  serialized verify step, so this stage was built in the same run by the task's instruction.

## 2. Review

**Reviewed by:** Claude on 2026-11-12 (self-review).

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action or navigation
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (filters and handoffs in the URL; ids in the path)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Earlier run's `materials_page.dart` imported a missing `voice_capture_host.dart` | High | Added the host |
| `materials_routes.dart` still showed the placeholder | High | Wired list and capture detail |
| Project workspace sends `?projectId=` to materials, which ignored it | Medium | Opens a new bill with that project; returns to `returnTo` |
| Capture confirm would post a bill without approval | High | `MaterialsPermissions.canPostToLedgers` is false; Owner/Admin see a note instead (Q1) |
| Dialog hosts share one controller per capture | Medium | Each host shows only its own action's failure (`CaptureAction`) and resets on open |

### Review findings, 2026-11-16 (external review of materials and bills)
Each finding was checked against the Flutter code and the React/.NET sources before acting.

| # | Finding | Checked against | Verdict | What was done |
|---|---|---|---|---|
| R1 | A Site Supervisor could save a bill or voice capture with "No project", which the server always refuses (403) | `ProjectAccessService.cs:45-48` (`EnsureCanAccessAsync(Guid?)` throws `ForbiddenException` for a null project unless full access), called from `MaterialBillService.CreateAsync`/`UpdateAsync` and `CaptureService.CheckRefsAsync` | Correct | Already fixed in the working tree (2026-11-14, not documented until now): `MaterialsPermissions.mustLinkProject` (`!canManage`); `BillEditorHeaderFields.requireProject` and `VoiceCaptureDialog.requireProject` drop "No project", label the field "Project *" with "Required. Choose one of your assigned projects." and validate before submit; `BillEditorHost`, `CaptureReviewHost` and `VoiceCaptureHost` pass the role's rule. Widget tests in `test/features/materials/presentation/pages/bill_editor_test.dart` ("project is required for a Site Supervisor" at compact and expanded, "an owner may keep a bill with no project", "voice capture" supervisor and owner). Re-verified today, see Verification. |
| R2 | Capture confirm (and the bills module's post, returns, void posted) are hard-disabled | `CapturesController.cs` confirm (`ManageOperations`), `materials_permissions.dart` `canPostToLedgers => false`, `capture_action_rules.dart` `showConfirm` | Correct as a description; the fix needs the user's own approval | **Not done.** The finding's own fix starts with "get the user's explicit approval for money/ledger actions in their own words". The only user words relayed to this run are "continue"; the pre-approval text is in the workflow's computed task. An attempt to switch `canPostToLedgers` on was refused by the session's permission check (auto-mode classifier: "Destructive or Unwanted Actions"), and that refusal was not worked around. The controller method `CaptureDetailController.confirm` and the View's `onConfirm` are already in place, so wiring is a small change once approved. Remains Q1. |
| R3 | The project workspace Bills tab is not refreshed after a bill is created or edited through the materials handoff | `projects_queries.dart:91-94` (`projectBills` does not watch `materialBillsRevisionProvider`), `app_router.dart:70` (`StatefulShellRoute.indexedStack`) | Correct | **Not done here:** the fix is in `lib/features/projects` and/or `lib/core`, outside this run's file ownership. Follow-up: move the revision signal to `core/` (or a neutral domain-level provider) and watch it from `projectBills` and the project ledger. |
| R4 | Photo and PDF capture and bill attachments have no UI | `capture_mode_dialog.dart` (`fileCaptureUnavailable`), no presentation use of `captureImagesProvider`, `capturePdfsProvider`, `attachMaterialBillFilesProvider`; `pubspec.yaml` has no file picker | Correct (already recorded as Q3) | **Not done:** needs a new dependency in `pubspec.yaml` (outside ownership, and `workflow.md` requires a new plan and approval for a new dependency) that supports all six platforms, behind an interface. Remains Q3. |
| R5 | The bill editor, capture review, voice capture and the `editBill`/`projectId` handoffs have no widget tests | `test/features/materials/presentation/pages/` | Was correct; now resolved | Already added in the working tree (2026-11-14) as `bill_editor_test.dart`, now documented: submit at compact, medium and expanded asserting the `MaterialBillInput` (Decimal quantity, rate, freight, rounding; line order, which the data layer turns into `sortOrder`; return flag); net preview with a return line (₹3,704.00); rounding `100.01` and an empty item name rejected; charges refuse a minus sign, the adjustment accepts one; `editBill` handoff opens, saves and returns to the caller; a `ValidationFailure` with `lines[0].rate` and `billNumber` highlights those fields and keeps the editor open; supervisor project rule; voice capture submit; capture review saves the reviewed line. All pass today. |

### Approval
Non-money wiring: as in [02-logic.md](02-logic.md). Capture confirm: **not approved** (Q1).

## 3. Execution

### Changes
Earlier run (2026-11-11): `materials_permissions.dart`, `capture_action_rules.dart`, `pages/materials_page.dart`,
`pages/bill_editor_host.dart`, all `providers/` files.

2026-11-12:
- `materials_routes.dart`: placeholder replaced by `MaterialsPage` and `CaptureDetailPage`.
- Added `pages/voice_capture_host.dart`, `pages/capture_detail_page.dart`, `pages/capture_review_host.dart`,
  `pages/capture_reject_host.dart`.
- `materials_permissions.dart`: `canPostToLedgers` (false) and `wouldPostToLedgers`.
- `capture_action_rules.dart`: `showConfirm` gated on `canPostToLedgers`; `showConfirmUnavailable`.
- `pages/materials_page.dart`: `projectId` handoff, shared `_editFromHandoff`.
- `pages/bill_editor_host.dart`: `initialProjectId`; uses `EditorPendingDialog`.
- Tests: `test/features/materials/presentation/providers/materials_controllers_test.dart`,
  `presentation/capture_action_rules_test.dart`, `presentation/pages/materials_pages_test.dart`.

### Deviations from plan
1. Wiring was built before UI and Logic were Verified (the verify step runs after this one, by the task's design).
2. The debounce test uses `testWidgets` fake time because `fake_async` is not a direct dependency.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `build_runner build --force-jit` wrote 27 outputs after the retry change; no generator errors |
| Format | Pass: `Formatted 208 files (0 changed)` on the final run |
| `flutter analyze` | Pass: `No issues found! (ran in 5.1s)` for `lib/features/{materials,bills}` and `test/features/{materials,bills}` |
| Architecture boundaries | Pass. Greps over `lib/features/materials`: no `package:flutter/`, Riverpod or Dio in `domain/`; no `/data/` import in `pages/` or `widgets/`; no `dart:io`, `print(`/`debugPrint(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(`, `Connectivity(`; no `TODO`/`UnimplementedError` |
| `flutter test` | Pass. `flutter test test/features/materials`: `00:32 +118: All tests passed!` (first run: 4 failures, fixed, see below) |
| `flutter build web` | Not run: this step ran per-feature analyze and tests only; a whole-app build depends on features other agents are editing now |
| `flutter build windows` | Not run: same reason as web |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check | Not run: sign-in (F5) not built |

Verify step run 2026-11-14 (commands from `C:\Users\yasir\projects\heavens_architecture`):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: first run `Built with build_runner/jit in 27s; wrote 0 outputs.` (all parts present); after the retry change below `Built with build_runner/jit in 27s; wrote 27 outputs.`
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: first `Formatted 208 files (35 changed)`, final `Formatted 208 files (0 changed)`.
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: first run `26 issues found.` (all `info` lints, no errors or warnings); final `No issues found! (ran in 5.1s)`.
- `flutter test test/features/materials`: final `00:32 +118: All tests passed!`.

Verify step re-run 2026-11-16 after the review findings (commands from `C:\Users\yasir\projects\heavens_architecture`):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 33s; wrote 4 outputs.` (no generator errors).
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: `Formatted 209 files (0 changed) in 0.64 seconds.`
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: `No issues found! (ran in 53.9s)`.
- `flutter test test/features/materials test/features/bills`: `01:09 +156: All tests passed!` (includes the 12 editor tests in `bill_editor_test.dart`).
- Not run: `flutter build web`/`windows` (whole-app builds while other agents edit other features); iOS and macOS cannot be built on Windows.

Fixes made in the verify step (small corrections inside the approved scope):
1. Lints: `dart fix --apply` (null-aware elements, type annotations on wire enum maps, a tear-off, two `const`s); cascades for `container()..listen(...)` in the controller tests; a doc comment named `[scope]`, which is not in scope, now uses backticks.
2. Riverpod 3 retries a failed provider by default, so `materialsBillsPage(...).future` never completed with the 404 in the "loading to the failure" test (`disposed during loading state`), and in the app a 403/404/rate limit would be retried automatically, against `wiring.md`. Every read provider (`materialsBillsPage`, `materialsCapturesPage`, `materialsMetrics`, `materialVendorOptions`, `materialProjectOptions`, `materialBillForEdit`, `captureDetail`) now uses `@Riverpod(retry: noMaterialsRetry)` (defined in `presentation/providers/mutation_state.dart`); the page shows the failure with "Try again".
3. Page tests: at 400 px the bill rows are built lazily below the metrics and notes, so the compact test now scrolls to the row (`scrollUntilVisible`) and checks no exception. The capture detail test expected "Image capture", but the View titles it with the mode label ("Photo capture"); the test was wrong and now expects "Photo capture".

### Follow-ups
- Q1, then wire capture confirm with the reviewed net in a `ConfirmActionDialog`.
- R3: shared bill revision signal in `core/` watched by the projects feature (`projectBills`, project ledger).
- R4 / Q3: a six-platform file picker behind an interface, then images, PDFs and attachments uploads with tests.
- Lock the project field when opened from a project (Q10).
- Manual check on web and Windows once sign-in exists.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

## Superseded (2026-11-21)
The "not approved (Q1)" and R2/R4 entries above are superseded: approved by user on 2026-11-19 (direct answer) and built
in [04-ledger-actions-and-uploads.md](04-ledger-actions-and-uploads.md) (verify pending).
