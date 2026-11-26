# F15 Architecture cleanup

**Status:** Verified (2026-11-21)
**Started:** 2026-11-19 (phase 2 cleanup, user decision 4). Earlier attempts were interrupted by session shutdowns and
left most of the moves on disk. This run (2026-11-21) inspected that state, kept it, finished the remaining
duplicates and ran codegen, format, analyze and the full test suite. Nothing was reverted or duplicated.

## Approval
- User decision 4, approved by user on 2026-11-19 (direct answer): "Do the cleanup: architecture import fixes ...".
- No money, ledger, auth or token behavior changed. This is a move-only refactor: no endpoint, request, rule or
  screen behavior was added or removed.

## 1. Plan
Close the architecture follow-ups listed in the tracker (`docs/features/README.md`, "Follow-ups not done in the
2026-11-18 integration step"):
1. Cross-feature imports of non-domain code (rule: `.claude/rules/architecture.md`, "import another feature's
   **domain** only"):
   - clients imported the projects feature's presentation wiring (`projects_module_link.dart`, `ProjectFormFields`,
     `project_labels.dart`);
   - settlement imported the projects wiring (`settlement_projects_link.dart`);
   - bills imported `materials/di`;
   - any other hit from a grep of `lib/features` for another feature's `data/`, `presentation/` or `di/`.
2. Duplicated helpers: `json_read.dart` (projects, advances), bill flow panel (materials, bills), mutation-state
   helpers, no-retry policies, load-notice widgets.
3. Feature URL query keys into `routes.dart`, next to `RouteQuery`.
4. Remove the redundant `returned` URL refresh markers in projects and advances (F13 data revisions cover refresh).

Approach: a consumer feature declares a provider of the other feature's repository **interface** (domain type)
and the composition root (`lib/app/di/feature_bindings.dart`, applied in `bootstrap.dart`) binds it to the owning
feature's provider. Shared UI goes to `lib/shared/`, shared non-UI helpers to `lib/core/`.

## 2. Review
- Checked against `architecture.md` (domain-only cross-feature use), `solid.md` D (dependencies are interfaces,
  concrete classes only in providers), `riverpod.md` ("throws until overridden" pattern, as
  `sharedPreferencesProvider`), `code-style.md` (query keys and paths only in `routes.dart`).
- The consumer providers throw `UnimplementedError` until bound. That follows the documented
  `sharedPreferencesProvider` pattern; it is not a method override (solid.md L). `test/app/di/feature_bindings_test.dart`
  checks every binding resolves.
- `shared/` may import a feature's domain types only (e.g. `shared/projects/project_labels.dart` uses
  `ProjectCategory` from the projects domain). No `shared/` or `core/` file imports any feature's data, presentation or
  di.

## 3. Execute (what is on disk now)
| Item | Result |
|---|---|
| Clients → projects | `clients/presentation/providers/projects_module_link.dart` now depends on `ProjectsRepository` (domain) through `clientsProjectsRepositoryProvider`, bound in `featureBindings`. `ProjectFormFields` → `lib/shared/projects/project_form.dart`; labels → `lib/shared/projects/project_labels.dart` (used by clients and projects) |
| Settlement → projects | `settlement/presentation/providers/settlement_projects_link.dart` uses `settlementProjectsRepositoryProvider` (interface), bound in `featureBindings` |
| Bills → materials | `bills/presentation/providers/bills_providers.dart` uses `billsMaterialBillRepositoryProvider` (`MaterialBillRepository` interface), bound in `featureBindings` |
| Composition root | `lib/app/di/feature_bindings.dart`, spread into the root `ProviderScope` in `lib/bootstrap.dart`; also used by `test/app/app_test.dart` |
| `json_read.dart` | One copy in `lib/core/json/json_read.dart` (advances, projects); test `test/core/json/json_read_test.dart` |
| Mutation state | `lib/shared/state/mutation_state.dart` (bills, materials) and `lib/shared/state/async_write_state.dart` (advances, projects); test `test/shared/state/mutation_state_test.dart`. `QuotationMutationState` stays in quotations: it tracks which of six quotation writes ran, which the generic state does not model |
| Load notice | `lib/shared/widgets/load_notice.dart` (equipment, fleet) |
| No-retry policies | `lib/core/providers/retry_policy.dart` `noAutoRetry` is now used by all 14 data features. This run removed the last three copies: `quotationsNoRetry` (quotations), `noSettlementRetry` (settlement), `vendorsNoRetry` (vendors) |
| Bill flow panel | This run: `materials/.../bill_flow_panel.dart` and `bills/.../bills_flow_panel.dart` (same React `BillReviewPreview`, copy differed) → `lib/shared/bills/bill_flow_panel.dart` with `BillFlowPanel()` (materials copy) and `BillFlowPanel.review()` (bills copy). Text is unchanged on both screens. New test `test/shared/bills/bill_flow_panel_test.dart` |
| Query keys | All module query key classes live in `lib/app/router/routes.dart` next to `RouteQuery` (`ClientsQueryKeys`, `ProjectsQuery`, `ProjectHandoffQuery`, `AttendanceQueryKeys`, `PeopleQueryKeys`, `FleetQueryKeys`, `EquipmentQueryKeys`, `QuotationsQueryKeys`, `VendorRouteQuery`, `PayrollQueryKeys`, `CashbookQuery`, `ReportsQueryKeys`, `SettlementQuery`, ...). Parsing stays in each feature (e.g. `EquipmentRouteQuery`) |
| `returned` markers | No `returned` URL refresh marker remains in projects or advances (grep of `lib/features` for `returned` finds only the vendor-ledger `Return` enum value and doc comments) |

### Deviations
- The task wording says "into `RouteQuery`". Keys are in `routes.dart` as one class per module beside `RouteQuery`
  rather than all inside `RouteQuery`, so module keys with the same name (`page`, `status`, `from`) do not clash.
- Many features still have their own one-line `Either` → value/future unwrap helper (`advanceValue`,
  `cashbookValue`, `requireRight`, `fleetResult`, `futureOf`, ...). They were not on the follow-up list and import
  nothing across features, so they were left; listed as a follow-up.

## 4. Verify (real output, 2026-11-21)
Codegen:
```
Built with build_runner/jit in 39s; wrote 18 outputs.
```
Format:
```
> C:\flutter\bin\dart.bat format lib test
Formatted 1652 files (0 changed) in 4.07 seconds.
```
Analyze (the first run flagged one `directives_ordering` in `bills_list_view.dart`, fixed):
```
> flutter analyze
No issues found! (ran in 7.6s)
```
Tests:
```
> flutter test
05:19 +3254: All tests passed!
```
Import-boundary greps:
```
== cross-feature non-domain imports (lib/features) ==
(end)
== shared/core importing feature non-domain ==
(end)
== domain importing flutter/riverpod/dio ==
(end)
```
(each section greps `package:heavens_architecture/features/<x>/(data|presentation|di)/` imports where `<x>` is not the
importing feature, and `package:(flutter|riverpod|riverpod_annotation|flutter_riverpod|dio)/` in `features/*/domain`;
empty means no hits).

### Import-boundary check added to `/verify` (2026-11-21)
The greps above are now a script, `.claude/skills/verify/check_boundaries.ps1`, run as step 3a of
`.claude/skills/verify/SKILL.md`. It exits 1 and lists `path:line: import` for each of: cross-feature
`data/`/`presentation/`/`di/` imports under `lib/features`; `shared/`/`core/` importing any feature's
`data/`/`presentation/`/`di/`; `flutter`/`flutter_riverpod`/`riverpod`/`riverpod_annotation`/`hooks_riverpod`/`dio`
imports in any `domain/` folder under `lib/`; relative imports in `lib/` (these would get around the other checks).
Generated `*.g.dart`/`*.freezed.dart` are skipped.

Run against the project:
```
> powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1; "exit code: $LASTEXITCODE"
== cross-feature data/presentation/di imports (lib/features) ==
(end)
== shared/core importing feature data/presentation/di ==
(end)
== domain importing flutter/riverpod/dio (lib/**/domain) ==
(end)
== relative imports (lib) ==
(end)
PASS: no import-boundary violations.
exit code: 0
```
No violations, so no `lib/` file needed fixing. To show the script really fails on violations, it was also run
against a throwaway fixture in the session scratchpad (not in the repo). The fixture held 6 planted violations, plus
an own-feature `data/` import and another feature's `domain/` import, which are both allowed:
```
== cross-feature data/presentation/di imports (lib/features) ==
lib/features/a/presentation/x.dart:1: import 'package:heavens_architecture/features/b/data/m.dart';
lib/features/a/presentation/x.dart:2: import "package:heavens_architecture/features/b/di/d.dart";
(end)
== shared/core importing feature data/presentation/di ==
lib/shared/w.dart:1: import 'package:heavens_architecture/features/a/presentation/x.dart';
(end)
== domain importing flutter/riverpod/dio (lib/**/domain) ==
lib/core/domain/e.dart:1: import 'package:riverpod_annotation/riverpod_annotation.dart';
lib/features/b/domain/e.dart:1: import 'package:flutter/foundation.dart';
(end)
== relative imports (lib) ==
lib/features/a/presentation/x.dart:5: import '../../b/data/m.dart';
(end)
FAIL: 6 import-boundary violation(s).
exit code: 1
```
Whole-project analyze after adding the check:
```
> flutter analyze
No issues found! (ran in 11.7s)
exit code: 0
```
Whole-project tests after adding the check:
Not confirmed. The first `flutter test` run (piped through `Select-Object -Last 5`) printed nothing and was stopped
after about 30 minutes. The previous full run took 5:19. A rerun was started with output going to the session
scratchpad (`test.log`), but this step ended before it finished, so no pass/fail result is recorded here. Rerun
`flutter test` and paste the real result before marking this section Verified.

## 5. Follow-ups
- ~~Add the import-boundary greps above to `/verify`~~ Done 2026-11-21 (`check_boundaries.ps1`, verify step 3a).
- Optionally consolidate the per-feature `Either` unwrap helpers into `shared/state` / `core`.
