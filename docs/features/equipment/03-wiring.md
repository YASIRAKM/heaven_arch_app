# Equipment: Wiring

**Status:** Verified (2026-11-12, verify step; re-verified 2026-11-14)
**Started:** 2026-11-11

## 1. Plan

### Goal
The equipment screens run on live data with URL-held view and status, role-aware writes, server-confirmed saves,
invalidation of every equipment screen after a write, and the shared failure handling.

### Sources
[01-ui.md](01-ui.md), [02-logic.md](02-logic.md), `docs/features/foundation/f11-shell.md`, `f12-module-kit.md`,
`.claude/rules/wiring.md`, `../HeavenArchitecture/docs/api/endpoints.md` §2 and §6.6.

### Scope
- In scope: controllers, pages, dialogs, `equipment_routes.dart`, invalidation, roles, project handoff.
- Out of scope: shared router, shell, tracker.

### Design

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `EquipmentListView` | `/operations/equipment?view&status` | `ExpenseListQueryController(kind, status)`, `ExpenseListController(kind, status)`, `EquipmentCountsController`, `EquipmentProjectNamesController` | `GetAssetExpenses`, `GetEquipmentProjectOptions` | Add for Owner/Admin |
| `ExpenseDetailView` | `/operations/equipment/:expenseId?returnTo&returnLabel` | `ExpenseDetailController(id)`, `EquipmentProjectNamesController` | `GetAssetExpense` | Correct and void for Owner/Admin on active records |
| Form | dialog | `EquipmentFormOptionsController`, `AssetExpenseEditorController` | lookups, `CreateAssetExpense`, `CorrectAssetExpense` | Owner/Admin |
| Void | dialog | `VoidAssetExpenseController` | `VoidAssetExpense` | Owner/Admin |

**Actions**
| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onViewChanged` | URL `?view=` (status reset) | | new list | |
| `onStatusFilterChanged` | URL `?status=` | | new list | |
| `onSearchChanged` | `ExpenseListQueryController.search` (300 ms) | | page 1 | |
| `onPageChanged` | `goToPage` | | | |
| `onOpenRecord` | `goNamed(expenseDetailName)` | | detail | |
| `onAdd` | `AssetExpenseEditorController.create` (key per intent) | CreateAssetExpense | "Record saved." | form stays open; retry reuses key |
| `onCorrect` | `.correct` | CorrectAssetExpense | "Record saved." | message (voided, project closed) |
| `onVoid` | `VoidAssetExpenseController.voidRecord` | VoidAssetExpense | "Record voided." | message |
| `onOpenProject` | handoff to the project workspace with `returnTo` | | | |
| `onRetry`, `onBack`, `onReturn` | invalidate / navigate (Back returns to the record's view) | | | |

**Invalidation**
| Action | Providers | Why |
|---|---|---|
| Create, correct, void | `expenseListController` (all views), `equipmentCountsController`, `monthToDateOverheadsController` (added 2026-11-16), `expenseDetailController(id)` | list rows, counts, the overhead total and the record change |
| Cross-feature (cashbook, vendor payable, project ledger) | none from here | separate features refetch on open; no shared provider exists |

**Failures**: as fleet; reads have auto-retry off (`equipmentNoRetry`). A supervisor's 404 on an unassigned project's
record shows "Not found, or you don't have access." with Back.

**Roles**: `canManageEquipment` = Owner or Administrator. Reads for every member.

### Files
`presentation/providers/{equipment_controllers,equipment_form_options_controller,equipment_mutation_controllers}.dart`,
`presentation/pages/{equipment_page,expense_detail_page,equipment_dialogs}.dart`, `presentation/equipment_routes.dart`,
`presentation/equipment_route_query.dart`.

### Tests
Controllers (load, failure without retry, query and debounce, counts, detail not found, project names, form options,
create/correct/void success and failure with invalidation, retried create reuses its key), pages (URL view and status,
view switching, empty, failure, supervisor read-only and no manager lookups, form fields, detail voided and viewer,
not found back, project handoff, void dialog).

### Dependencies
UI and Logic stages of this feature, built in the same delivery.

### Risks and open questions
- Process: UI and Logic were not Verified before wiring; the next step verifies all three.
- Open question: UX §4.7 asks to "route project-allocated expense for required review" and shows Draft/Review/Approved
  statuses. The API posts on create with no review or approval state. Not built; no review action shown.
- ~~Open question: the React "Month-to-date overheads" money metric has no API source.~~ Corrected 2026-11-16: it has
  one. `GET /reports/dashboard` (Owner/Admin) returns `overheadExpenses` (`ReportContracts.cs` `DashboardDto`;
  `ReportService.cs` sums active Overhead records whose entry date is in range), and with no `from`/`to` the range is
  the month to date (`Common/DateRange.cs` `Resolve`). Owners and Administrators now see that server figure; other
  roles (403 on that endpoint) keep the active overhead record count.
- Open question: "archive" in UX §4.7 has no API endpoint; only void exists.
- Void reason is required in the UI although the API accepts none, so the audit trail always has one.

## 2. Review

**Reviewed by:** Claude on 2026-11-12.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action
- [x] Invalidation map covers every affected screen in this feature
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Form options load manager-only lookups | Medium | Form opens only for Owner/Admin; tested that a supervisor never calls `/cash-accounts` |
| Detail Back should return to the record's own view | Low | `_viewFor(kind)` builds the query |
| UI and Logic not Verified before wiring | Medium | Recorded under Risks |
| Review 2026-11-16 (medium): the React money metric "Month-to-date overheads" was replaced by a record count on the claim that the API had no source | Medium | **Confirmed**: the claim was wrong (see Risks). Fixed: new `OverheadPeriodTotal` entity, `EquipmentReader.getMonthToDateOverheads`, `GetMonthToDateOverheads` use case, `OverheadPeriodTotalModel` (reads `meta.from`/`meta.to` and `overheadExpenses` only), data source `GET reports/dashboard` with no query, `MonthToDateOverheadsController` (retry off). `EquipmentPage` watches it only when `canManageEquipment` (Owner/Admin), so other roles never call the 403 endpoint and keep the count metric. The metric shows `formatMoneyCompact(amount)` with the note "Month-to-date, <from> – <to>" (server range), "—" while loading, and a "not loaded" note plus a notice with "Reload overheads" on failure. Writes now also invalidate it. The reports feature's `GetDashboardReport` was not reused because its provider lives in `reports/presentation/` (cross-feature presentation imports are not allowed) |
| Review 2026-11-16 (medium): counts and project names read through `.value`, so failures were silent ("—" metrics, names falling back to "Project"/"Linked project") | Medium | **Confirmed** against `equipment_list_view.dart` (`this.counts.value`), `equipment_page.dart` and `expense_detail_page.dart` (`equipmentProjectNamesController...value ?? const {}`). Fixed: `EquipmentLoadNotice` (danger `Callout` + retry that invalidates only that provider; no retry for forbidden/not found) for failed counts ("Reload counts"), overhead total and project names ("Reload project names", shown on the Overheads and Site expenses views that have an Allocation column, and on a project-linked record's detail page); count metrics note "Not loaded" when no value exists. Tests added for each |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
Files above (earlier run), unchanged in this run. Added `test/features/equipment/presentation/providers/equipment_controllers_test.dart`
and `test/features/equipment/presentation/pages/equipment_pages_test.dart`.

Review-fix run (2026-11-16): added `domain/entities/overhead_period_total.dart`,
`domain/usecases/get_month_to_date_overheads.dart`, `data/models/overhead_period_total_model.dart`,
`presentation/widgets/equipment_load_notice.dart`; changed `domain/repositories/equipment_repository.dart`,
`data/datasources/equipment_remote_data_source.dart`, `data/repositories/equipment_repository_impl.dart`,
`presentation/providers/{equipment_providers,equipment_controllers,equipment_mutation_controllers}.dart`,
`presentation/pages/{equipment_page,expense_detail_page}.dart`,
`presentation/widgets/{equipment_list_view,expense_detail_view}.dart`. Tests: new
`test/features/equipment/data/models/overhead_period_total_model_test.dart` and
`test/features/equipment/domain/usecases/get_month_to_date_overheads_test.dart`; added cases to the data source,
repository, controller and page tests; fixture `dashboardJson()`/`overheadTotal` and a default stub in
`helpers/equipment_mocks.dart`.

### Deviations from plan
1. Debounce test uses `testWidgets`' fake clock (no `fake_async` dev dependency).
- Verify step fixes (2026-11-12, inside approved scope): compile errors in `presentation/widgets/asset_expense_form.dart` (`values.get<String?>(...)` and `values.get<ExpensePaymentMode?>(mode)`, because inference from the nullable parameter picked the non-null type) and `data/models/equipment_wire.dart` (`(json[key] as Object?) ?? ''`); lints in `presentation/pages/equipment_dialogs.dart` (if-null bool checks, quote escape) and `test/features/equipment/fixtures/equipment_fixtures.dart` (type annotation). No test expectation changed.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `dart.bat run build_runner build --force-jit`, "Built with build_runner/jit in 24s; wrote 16 outputs." |
| Format | Pass: `dart.bat format lib/features/{fleet,equipment} test/features/{fleet,equipment}`, final run "Formatted 125 files (0 changed)" |
| `flutter analyze` | Pass for this feature: `flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment` printed "No issues found!" (first run had 23 issues, fixed; see Deviations). Whole-app analyze not run: other features are being built concurrently |
| Architecture boundaries | Pass: Grep for flutter/riverpod/dio in `domain/`, `/data/` in pages and widgets, `dart:io`, `print(`, concrete plugin constructors and `TODO` in this feature returned no matches |
| `flutter test` | Pass: `flutter test test/features/equipment` printed "+90: All tests passed!" |
| `flutter build web` | Not run: no platform folder or `pubspec.yaml` change |
| `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change |
| Manual check against local API | Not run |
| iOS and macOS | Not verified: cannot build on Windows |

Verify run output (final run, 2026-11-12):
```
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 4.8s)
> flutter test test/features/equipment --reporter compact
00:24 +90: All tests passed!
```

First analyze run reported 23 issues (9 errors, 14 infos) across fleet and equipment. The first fleet test run had 4 failures (register and vehicle-detail page tests, each at 400 and 1280 wide); after the finder fixes, one more failed (register at 400 wide, second row not built by the lazy list). Equipment tests passed on the first run. All are fixed; see Deviations.

Re-verify run (2026-11-14, verify step; no `lib/` or `test/` file in fleet or equipment changed since 2026-11-12, so nothing was edited):
```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
Built with build_runner/jit in 7s; wrote 0 outputs.
> C:\flutter\bin\dart.bat format lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Formatted 125 files (0 changed) in 0.49 seconds.
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 17.3s)
> flutter test test/features/fleet
00:12 +99: All tests passed!
> flutter test test/features/equipment
00:11 +90: All tests passed!
```
The architecture-boundary greps (flutter/riverpod/dio imports in `domain/`, `/data/` imports in pages and widgets, `dart:io`, `print(` and concrete plugin constructors) returned no matches in either feature.



Review-fix run (2026-11-16, after the two review findings below; fleet and equipment `lib/` and `test/` changed):
```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
Built with build_runner/jit in 23s; wrote 10 outputs.
> C:\flutter\bin\dart.bat format lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Formatted 133 files (0 changed) in 0.35 seconds.
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 3.3s)
> flutter test test/features/fleet --reporter compact
00:17 +103: All tests passed!
> flutter test test/features/equipment --reporter compact
00:24 +105: All tests passed!
```
The first codegen run in this fix wrote the new equipment outputs; the "wrote 10 outputs" above is a later no-change
run that also picked up files other agents changed concurrently outside fleet and equipment. The first scoped analyze
after the changes reported 1 info (`one_member_abstracts` on a separate `EquipmentTotalsReader`, folded into
`EquipmentReader`) and later 1 info (`directives_ordering` in `equipment_pages_test.dart`); both fixed. All tests passed
on their first run. The architecture-boundary greps (flutter/riverpod/dio imports in `domain/`, `/data/` imports in
pages and widgets, `dart:io`, `print(`, `TODO`) returned no matches in either feature. Whole-app analyze and test,
web/Windows builds and a live API check were not run.

### Follow-ups
- Tracker row in `docs/features/README.md` (not owned by this step).
- Move `EquipmentLoadNotice`/`FleetLoadNotice` into one shared widget (or give `Callout`/`MetricGrid` an action/error
  state) in `lib/shared/`; outside this step's ownership.
- "Needs review" (React third metric) still has no API source: the API has no review state for these records.
- Attachment upload; date/category/project filters in the UI.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
