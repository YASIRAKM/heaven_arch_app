# Fleet: Wiring

**Status:** Verified (2026-11-12, verify step; re-verified 2026-11-14)
**Started:** 2026-11-11

## 1. Plan

### Goal
The fleet screens run on live data through Riverpod controllers, with URL-held filters, role-aware actions, server-
confirmed writes, invalidation of every fleet screen after a write, and the shared failure handling.

### Sources
[01-ui.md](01-ui.md), [02-logic.md](02-logic.md), `docs/features/foundation/f11-shell.md` (routing pattern),
`f12-module-kit.md` (form dialog, idempotency tracker, handoff), `.claude/rules/wiring.md`,
`../HeavenArchitecture/docs/api/endpoints.md` §2 and §6.6 Access column.

### Scope
- In scope: controllers, pages, `fleet_routes.dart`, dialogs, invalidation, role gating, handoff to the project
  workspace.
- Out of scope: changes to `routes.dart`, `app_router.dart`, the shell.

### Design

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `FleetListView` | `/operations/fleet?status&from&to` | `VehicleListQueryController(status)`, `VehicleListController(status)`, `ActiveVehicleCountController`, `FleetReportController(period)` | `GetVehicles`, `GetFleetReport` | Add and record only for Owner/Admin |
| `VehicleDetailView` | `/operations/fleet/:vehicleId?from&to&returnTo&returnLabel` | `VehicleDetailController(id)`, `VehicleLedgerController(query)`, `FleetFormOptionsController` (project names, managers only) | `GetVehicle`, `GetVehicleLedger`, lookups | Edit, record, correct, void only for Owner/Admin |
| Vehicle form | dialog | `VehicleEditorController` | `CreateVehicle`, `UpdateVehicle` | Owner/Admin |
| Entry form | dialog | `FleetFormOptionsController`, `VehicleTransactionEditorController` | `RecordVehicleTransaction`, `CorrectVehicleTransaction` | Owner/Admin |
| Void | dialog | `VoidVehicleTransactionController` | `VoidVehicleTransaction` | Owner/Admin |

**Actions**
| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onSearchChanged` | `VehicleListQueryController.search` (300 ms debounce) | | list reloads on page 1 | |
| `onStatusFilterChanged` | URL `?status=` | | new list | |
| `onPageChanged` | `goToPage` | | next page | |
| `onChangePeriod` | URL `?from&to` | | report/ledger reload | |
| `onOpenVehicle` | `goNamed(vehicleDetailName)` carrying the period | | detail | |
| `onAddVehicle` / `onEditVehicle` | `VehicleEditorController.save` | Create/UpdateVehicle | dialog closes, "Vehicle saved." | form stays open, fields mapped |
| `onRecordEntry` | `VehicleTransactionEditorController.record` (key per intent) | RecordVehicleTransaction | "Entry saved." | form stays open; retry reuses key |
| `onCorrectEntry` | `...correct` | CorrectVehicleTransaction | "Entry saved." | message (e.g. project closed) |
| `onVoidEntry` | `VoidVehicleTransactionController.voidEntry` | VoidVehicleTransaction | "Entry voided." | message |
| `onOpenProject` | handoff to `/projects/:projectId/workspace?returnTo&returnLabel` | | project workspace with a way back | |
| `onRetry`, `onRetryLedger`, `onBack`, `onReturn` | invalidate / navigate | | | |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Vehicle create/update | `vehicleListController`, `activeVehicleCountController`, `fleetReportController`, `vehicleLedgerController`, `fleetFormOptionsController`, `vehicleDetailController(id)` | name, status and registration show in all of them |
| Entry record/correct/void | same set | totals, margin, entries and report rows change |
| Cross-feature (cashbook balance, project ledger) | none from here | those features are separate and refetch on open; no shared provider exists to invalidate |

**Failures**: `RecordFormDialog` maps validation fields inline and shows other failures in its callout; reads use
`AsyncValueView`/`RecordDetailScaffold` (not found and forbidden show Back, others Try again). Reads have retry turned
off (`fleetNoRetry`) so a 403 or 429 is not repeated automatically. Secondary reads (period report, active count,
project names, a ledger refetch behind cached data) never fail silently: each shows a `FleetLoadNotice` with its own
retry while the rest of the screen stays usable.

**Roles**: `canManageFleet` = Owner or Administrator (`ManageOperations`). With a null role (no session yet) actions are
disabled with a reason.

### Files
`presentation/providers/{async_result,fleet_list_controllers,vehicle_detail_controllers,fleet_form_options_controller,fleet_mutation_controllers}.dart`,
`presentation/pages/{fleet_page,vehicle_detail_page,fleet_dialogs}.dart`, `presentation/fleet_routes.dart`,
`presentation/fleet_route_query.dart`.

### Tests
Controllers (load and failure, query and debounce, invalidation after each write, retried record reuses its key,
client rule failure skips the repository), pages through the real routes (URL filters, navigation, not found, roles,
dialogs, project handoff).

### Dependencies
UI and Logic stages of this feature (built in the same delivery; not yet Verified, see Risks).

### Risks and open questions
- Process: `wire-feature` requires UI and Logic to be Verified first. All three stages were built in one delivery under
  the user's pre-approval, and verification runs in the next serialized step for all of them together.
- Open question: the UX doc lists "driver where relevant" on an entry; `VehicleTransactionRequest` has no driver field.
  Not added.
- Open question: archiving or deleting a vehicle is not in the API (only status Inactive/Sold). No delete action is
  shown.
- Open question: the React "Entries" count per vehicle has no API source; the column shows period margin instead.

## 2. Review

**Reviewed by:** Claude on 2026-11-12.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (URL filters survive refresh)
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action (table above)
- [x] Invalidation map covers every affected screen in this feature
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (ids and filters in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Entry correction sent `attachmentId: null`, which would detach a saved attachment | High | Fixed: `VehicleTransactionForm` keeps `existing.attachmentId` |
| Multi-line `if` without braces in `_invalidateFleet` (lint) | Low | Fixed |
| UI and Logic not Verified before wiring | Medium | Recorded under Risks; the verify step covers all stages |
| Review 2026-11-16 (medium): secondary AsyncValues read only through `.value`, so a failed `/reports/vehicles` or active-count read showed "—" in every metric and the Income/Costs/Margin columns with no message or retry; project names fell back silently to "Linked project"; `_LedgerState` returned cached data before checking `hasError`, so stale totals looked current after a failed refetch | Medium | **Confirmed** against `fleet_list_view.dart` (`this.report.value`, `activeVehicleCount.value`), `vehicle_detail_page.dart` (`fleetFormOptionsController.value?.projects`) and `vehicle_ledger_sections.dart` (`if (data != null) return builder(data)` first). Fixed: `FleetListView` takes `onRetryReport`/`onRetryActiveCount` and shows a `FleetLoadNotice` (danger `Callout` + retry that invalidates only that provider; no retry for forbidden/not found) per failed read, with metric notes "Not loaded" while no value exists; `VehicleDetailPage` passes project names as an `AsyncValue` and the entries card shows a notice with "Reload project names" (invalidates `fleetFormOptionsController`); `_LedgerState` checks `hasError` with cached data first and shows "The latest figures could not be loaded" above the stale figures (retry on the summary card). Tests added for each. `MetricGrid` has no error state and `shared/` is outside this step's ownership, so the notice sits in the scaffold's `notices` slot |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
Files listed above (earlier run). This run (2026-11-12): fixed `presentation/widgets/vehicle_transaction_form.dart`
(attachment kept on correction; `existing` is now a field) and `presentation/providers/fleet_mutation_controllers.dart`
(braces). Added `test/features/fleet/helpers/fleet_mocks.dart`,
`test/features/fleet/presentation/providers/fleet_controllers_test.dart`,
`test/features/fleet/presentation/pages/fleet_pages_test.dart`.

Review-fix run (2026-11-16): added `presentation/widgets/fleet_load_notice.dart`; changed
`presentation/widgets/{fleet_list_view,vehicle_detail_view,vehicle_ledger_sections}.dart` and
`presentation/pages/{fleet_page,vehicle_detail_page}.dart`; added 4 page tests to
`test/features/fleet/presentation/pages/fleet_pages_test.dart` (report failure and reload, active-count failure,
stale ledger after a failed refetch, project-name failure).

### Deviations from plan
1. Correction keeps the saved attachment (review finding above).
2. Debounce tests use `testWidgets`' fake clock because `fake_async` is not a direct dev dependency and `pubspec.yaml`
   is outside this feature's ownership.
- Verify step fixes (2026-11-12, inside approved scope): compile errors in `presentation/widgets/vehicle_transaction_form.dart` (`values.get<String?>(...)`, because inference from the nullable parameter picked `V = String`) and `data/models/fleet_wire.dart` (`(json[key] as Object?) ?? ''`); lints in `presentation/pages/fleet_dialogs.dart` (if-null bool checks, quote escapes) and `domain/fleet_rules.dart` (adjacent strings moved into constants, same message text). Test finders in `test/features/fleet/presentation/pages/fleet_pages_test.dart` changed: "Vehicle register" appears twice by design (section title and metric note), the Voided badge is `Text.rich` so it is matched as a `StatusBadge`, and the 400-wide register test uses a 2400 px tall view so the second row of the lazy list is built.

### Verification
| Check | Result |
|---|---|
| Codegen | Pass: `dart.bat run build_runner build --force-jit`, "Built with build_runner/jit in 24s; wrote 16 outputs." |
| Format | Pass: `dart.bat format lib/features/{fleet,equipment} test/features/{fleet,equipment}`, final run "Formatted 125 files (0 changed)" |
| `flutter analyze` | Pass for this feature: `flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment` printed "No issues found!" (first run had 23 issues, fixed; see Deviations). Whole-app analyze not run: other features are being built concurrently |
| Architecture boundaries | Pass: Grep for flutter/riverpod/dio in `domain/`, `/data/` in pages and widgets, `dart:io`, `print(`, concrete plugin constructors and `TODO` in this feature returned no matches |
| `flutter test` | Pass: `flutter test test/features/fleet` printed "+99: All tests passed!" |
| `flutter build web` | Not run: no platform folder or `pubspec.yaml` change |
| `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change |
| Manual check against local API | Not run |
| iOS and macOS | Not verified: cannot build on Windows |

Verify run output (final run, 2026-11-12):
```
> flutter analyze lib/features/fleet test/features/fleet lib/features/equipment test/features/equipment
Analyzing 4 items...
No issues found! (ran in 4.8s)
> flutter test test/features/fleet --reporter compact
00:12 +99: All tests passed!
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
- Move `FleetLoadNotice`/`EquipmentLoadNotice` into one shared widget (or give `Callout`/`MetricGrid` an action/error
  state) in `lib/shared/`; outside this step's ownership.
- Operator employee picker once the people domain is Verified.
- Attachment upload.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
