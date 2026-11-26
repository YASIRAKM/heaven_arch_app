# Vendors: Wiring

**Status:** Verified 2026-11-21 (scoped: codegen, format, analyze, tests and boundary checks for vendors; builds
and live API not run; money review was a self-review): record payment and opening balance (§4). The
earlier scope stays Verified 2026-11-14 (scoped: codegen, format, analyze and tests for vendors; builds not run).
**Started:** 2026-11-11

## 1. Plan

### Goal
Make the directory and the vendor detail use the real Vendors API through Riverpod controllers, with routes, roles,
invalidation and failure handling.

### Sources
- 01-ui.md and 02-logic.md of this feature; `endpoints.md` §2 and §6.3 `Access` column.
- `lib/features/vendors/presentation/vendors_routes.dart` (placeholder), `lib/app/router/routes.dart`
  (`AppRoutes.vendors`, `vendorDetailSegment`, `vendorDetailName`, `RouteParams.vendorId`, `billDetail`,
  `projectWorkspace`), `docs/features/foundation/f11-shell.md` "Routing pattern for module agents",
  `lib/core/session/current_user_role.dart`.
- `.claude/rules/wiring.md`, `riverpod.md`.

### Screen binding
| View | Route | Controller / provider | Use cases | Role rules |
|---|---|---|---|---|
| `VendorDirectoryView` | `/money/vendors?status=all` | `vendorDirectoryQueryProvider`, `vendorDirectoryProvider(includeArchived)` | `GetVendors` | read: any member; Add: Owner/Admin |
| `VendorDetailView` | `/money/vendors/:vendorId?tab=&from=&to=` | `vendorDetailProvider(id)`, `vendorLedgerProvider(id, period)`, `vendorPaymentsProvider(id)` | `GetVendor`, `GetVendorLedger`, `GetVendorPayments` | Statement and Payments: Owner/Admin; Profile: any member |
| Add / Edit vendor dialog | from directory / detail | `vendorEditorControllerProvider` | `CreateVendor`, `UpdateVendor` | Owner/Admin |
| Archive confirmation | from detail | `archiveVendorControllerProvider` | `ArchiveVendor` | Owner/Admin |

### Actions
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| `onSearchChanged` | `VendorDirectoryQuery.setSearch` (300 ms debounce, page 1) | `GetVendors` | list refreshes, old rows kept | refresh error callout |
| `onFilterChanged` | page `context.go` with `status` query, `setPage(1)` | `GetVendors` | new view | error state + retry |
| `onPageChanged` | `setPage` | `GetVendors` | page n | callout |
| `onRetry` | `ref.invalidate(vendorDirectoryProvider)` | | | |
| `onOpenVendor` | `goNamed(vendorDetailName)` | | detail | |
| `onAddVendor` | `VendorEditorController.create` | `CreateVendor` | dialog closes, snackbar, open new vendor | form stays, field errors / conflict callout |
| `onEditVendor` | `VendorEditorController.update` | `UpdateVendor` | dialog closes, snackbar | as above; `INVALID_STATE` also refreshes the vendor |
| `onArchiveVendor` | `ArchiveVendorController.archive` | `ArchiveVendor` | dialog closes, snackbar, detail shows Archived | callout in dialog |
| `onTabSelected` | `context.go` with `tab` query | | | |
| `onChangePeriod` / `onClearPeriod` | date range picker, `context.go` with `from`/`to` | `GetVendorLedger` | statement for period | error state, "All dates" |
| `onOpenBill` / `onOpenProject` | `context.go(handoffLocation(...))` with return to this vendor | | target page with "Back to …" | |
| `onReturn` | `context.go(returnContext.path)` | | | |

### Invalidation
| Action | Providers to invalidate | Why |
|---|---|---|
| Create vendor | `vendorDirectoryProvider` (all) | new row, count |
| Update vendor | `vendorDirectoryProvider`, `vendorDetailProvider(id)` | name, contact columns |
| Archive vendor | `vendorDirectoryProvider`, `vendorDetailProvider(id)` | status, leaves Active view |
| `INVALID_STATE` on update | `vendorDetailProvider(id)` | record changed on the server |

No write in this build changes a ledger, cashbook or project figure (opening balance is re-sent unchanged; payments
are not built), so no cross-feature balance needs invalidating.

### Failures
Shared `failureMessage` via the kit: validation inline; conflict/duplicate in the form callout; not found / forbidden
on detail show "Not found, or you don't have access." with Back to Vendors; network and server show retry; rate
limited shows the server message with no automatic retry (read providers declare `retry: vendorsNoRetry`).

### Gaps
- No session guard yet (F5): every request returns `UNAUTHENTICATED` until Auth Wiring lands; F11 says no module
  should expose live data before the guard. Vendors screens show the failure state; no data is exposed.
- `currentUserRoleProvider` is `null` without a session, so manage actions stay disabled (fail closed).
- Query keys `status`, `tab`, `from`, `to` are defined in the feature (`VendorRouteQuery`); `routes.dart` is not ours
  to edit. Follow-up to centralise them.

### Tests
Controllers with `ProviderContainer.test` and a mocked `VendorsRepository`: directory load success and failure,
search debounce (fakeAsync), editor create/update success (invalidation) and failure, archive success/failure,
`canManageVendors` per role. Pages: directory and detail at compact and expanded with overridden providers; role
gating; tab from URL.

### Dependencies
UI and Logic stages of this feature (same delivery; Verify pending), F11, F12.

### Risks and open questions
See 01-ui.md. Manual check against the local API could not be run (no auth).

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (self-review; no subagent available).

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
- [x] Invalidation map covers every affected screen
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (id in path; tab, period and filter in query)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `wire-feature` requires UI and Logic Verified first | Medium | All three stages are delivered together and verified by the serialized step after this one, as the task directs; recorded here |
| Riverpod 3 default retry would re-request after `RATE_LIMITED` | Medium | `retry: vendorsNoRetry` on read providers |
| Statement and payments are Owner/Admin; showing their tabs to others would only show "forbidden" | Low | Tabs hidden for Supervisor/Viewer; Profile shown |
| No auth guard | High (pre-existing) | Recorded; no live check possible |

### Approval
**Pre-approved:** "pre-approved by user on 2026-11-11 (incl. money/auth)" (workflow task text). No money write is wired.

## 3. Execution

### Changes
- Providers: `presentation/providers/vendors_providers.dart` (DI), `vendor_read_providers.dart`
  (`vendorDetail`, `vendorLedger`, `vendorPayments`, `vendorsNoRetry`, `valueOrThrow`), `vendor_access.dart`
  (`canManageVendors`), `vendor_directory_controller.dart` (`VendorDirectoryQueryController`, `vendorDirectory`),
  `vendor_editor_controller.dart`, `archive_vendor_controller.dart`.
- Pages: `presentation/pages/vendor_directory_page.dart`, `vendor_detail_page.dart`, `vendor_dialogs.dart`
  (`VendorEditorDialog`, `ArchiveVendorDialog`, closing on server-confirmed success through `ref.listen`).
- Routes: `presentation/vendors_routes.dart` now builds the pages; `presentation/vendor_route_query.dart` holds the
  query keys.
- Tests: `test/features/vendors/presentation/providers/vendor_providers_test.dart`,
  `presentation/pages/vendor_pages_test.dart` (router-driven, compact and expanded).

### Deviations from plan
1. Edit and archive close their dialog from a `ref.listen` inside the dialog widget rather than on the page, so the
   result returns through `showDialog` and the page shows the snackbar.
2. A malformed `from`/`to` in the URL is ignored (all dates) rather than sent; an impossible period (from after to)
   makes Retry return to all dates.
3. No compact floating "Record payment" action: payments are not built (money gate).

### Verification
Verify step run on 2026-11-12. The first analyze reported 13 issues and the first test run had 1 failure; all were
fixed inside `lib/features/vendors` and `test/features/vendors`, then codegen, format, analyze and test were re-run:
- `avoid_positional_boolean_parameters`: `vendorDirectory` family now takes `{required bool includeArchived}`
  (callers use `vendorDirectoryProvider(includeArchived: ...)`).
- `avoid_redundant_argument_values`: dropped `icon: LucideIcons.fileText` (the `EmptyState` default) in the statement tab.
- `inference_failure_on_collection_literal` (6, data source test): typed the `'meta'` map literals.
- `cascade_invocations` (5, provider test): `container()..listen(...)`.
- Test `VendorDetailView shows the statement at 400 wide` failed (`Found 0 widgets with text "Bill W-17"`): the
  entries are a lazy list below the summary, so at 400x800 the first entry is not built. The statement list now has
  `ValueKey('vendor-statement-list')` and the test scrolls to the entry with `dragUntilVisible`. UI behaviour unchanged.

Final results (actual output):

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  Built with build_runner/jit in 26s; wrote 10 outputs.
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 72 files (0 changed) in 0.28 seconds.
> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 8.7s)
> flutter test test/features/vendors
00:13 +91: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (build_runner, wrote 10 outputs) |
| `flutter analyze` | Pass: `No issues found!` for lib/features/vendors and test/features/vendors |
| `flutter test` | Pass: `+91: All tests passed!` (test/features/vendors) |
| `flutter build web` | Not run in this step (whole-app build; other features are being edited concurrently) |
| Manual check (local API) | Not run: no auth |

Verify re-run on 2026-11-14 (workflow verify step, no code changes needed; actual output):

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  Built with build_runner/jit in 7s; wrote 0 outputs.
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 73 files (0 changed) in 0.20 seconds.
> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 7.1s)
> flutter test test/features/vendors
00:19 +95: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (wrote 0 outputs: generated files already current) |
| Format | Pass (73 files, 0 changed) |
| `flutter analyze` (vendors paths) | Pass: `No issues found!` |
| Architecture boundaries (vendors) | Pass: no Flutter/Riverpod/Dio in domain, no `/data/` imports in pages/widgets, no `dart:io`, `print(`, concrete `Dio(`/`SharedPreferences.getInstance(`/`FlutterSecureStorage(`/`Connectivity(`, `// ignore` or relative imports |
| `flutter test test/features/vendors` | Pass: `+95: All tests passed!` |
| Web / Windows builds | Not run (whole-app builds; other features edited concurrently) |
| Live API | Not checked: no auth (F5) yet |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Record payment wiring (idempotency key per intent; invalidate vendor detail, directory, ledger, payments and the
  cashbook module's providers) after the user approves money changes.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).

## 4. Stage 2: wiring record payment and opening balance (2026-11-21)

### 4.1 Plan

#### Screen binding
| View | Route | Controller / provider | Use cases | Role rules |
|---|---|---|---|---|
| Record vendor payment dialog | from `/money/vendors/:vendorId` | `recordVendorPaymentControllerProvider`, `vendorCashAccountsProvider` (read only while the dialog is open) | `RecordVendorPayment`, `GetVendorCashAccounts` | Owner, Administrator (`ManageOperations`) |
| Add / Edit vendor dialog | from directory / detail | `vendorEditorControllerProvider` (`update(existing, draft)`) | `CreateVendor`, `UpdateVendor` | Owner, Administrator |

#### Actions
| Callback | Controller method | Success | Failure |
|---|---|---|---|
| `onRecordPayment` | `RecordVendorPaymentController.record(vendorId, draft, key)` | dialog closes on the server's record; snackbar "Payment of ₹… recorded: vendor payable reduced and cashbook outflow posted." with "View payments" (goes to `?tab=payments`) | form stays open with input; field errors on fields; `PROJECT_CLOSED`, `BUSINESS_RULE_VIOLATION`, `NOT_FOUND` messages in the form callout; `IDEMPOTENCY_CONFLICT` makes the form issue a new key |
| Add / Edit with opening balance | `VendorEditorController.create` / `update` | as before | as before; `openingBalance` errors on the field |

#### Idempotency
The form's `IdempotencyKeyTracker` gives one key per submitted payload; a retry with the same values (for example
after a network failure) resends the same key, so the server replays instead of paying twice.

#### Invalidation
| Action | Providers | Why |
|---|---|---|
| Record payment | `ledgerRevisionProvider.bump()` (core F13 signal), plus `vendorPaymentsProvider(id)` and `vendorDetailProvider(id)` | Vendor payable, statement and payment list change; the cashbook (outflow) and reports in other modules watch the revision |
| Create with non-zero opening balance; edit that changed balance or date | `ledgerRevisionProvider.bump()` (only when the server's response shows an opening entry was posted), plus the existing directory/detail invalidation | Statement, payable and vendor reports change |
| Directory | `vendorDirectoryProvider` now watches the ledger revision | "Current payable" column |

Reads that watch the revision: `vendorDetail`, `vendorLedger`, `vendorPayments` (since F13) and now
`vendorDirectory`.

### 4.2 Review
**Reviewed by:** Claude on 2026-11-21 (self-review; no subagent available).
- [x] Every new callback maps to a controller action; no stub remains
- [x] Success only after the server confirms; no money figure changes optimistically
- [x] Invalidation covers vendor, statement, payments, directory and (through the revision) cashbook and reports
- [x] Role rules match `ManageOperations`; Supervisor and Viewer do not see the action (API still enforces)
- [x] Deep links unchanged; the payment form is a dialog over the vendor's URL

| Finding | Severity | Resolution |
|---|---|---|
| Watching the account list on page load would call `GET /cash-accounts` for every detail view | Low | The list is watched only inside the dialog |
| The snackbar action could run after the page left | Low | `context.mounted` check before navigating |

### 4.3 Approval
**Approved by user on 2026-11-19 (direct answer):** vendors record payment and opening balance confirmed.

### 4.4 Execution
- `presentation/providers/record_vendor_payment_controller.dart` (new), `vendor_editor_controller.dart`
  (`update(Vendor existing, VendorDraft draft)`, revision bump via `openingEntryPosted`), `vendor_read_providers.dart`
  (`vendorCashAccounts`), `vendor_directory_controller.dart` (watches `ledgerRevisionProvider`),
  `presentation/pages/vendor_detail_page.dart` (`_recordPayment`, snackbar with "View payments").
- Tests: `test/features/vendors/presentation/providers/vendor_payment_providers_test.dart` (new: loading → data with
  revision bump, reloads payments/vendor/directory, failure without bump, reset, accounts load and failure, editor
  bump on create/correct and no bump on zero/profile-only edit); `vendor_providers_test.dart` (calls updated to
  `update(sampleVendor(), draft)`); `presentation/pages/vendor_pages_test.dart` (accounts repository override;
  record payment at 400 and 1280 wide with key, failure keeps the form, retry reuses the key, accounts in "Paid
  from", viewer has no action, edit corrects the opening balance).

Deviation: `VendorEditorController.update` now takes the vendor as shown instead of its id, so the controller can
tell from the server's response whether the opening entry changed.

#### Verification
Verify step run on 2026-11-21 (scoped to the vendors paths; other features were being built concurrently). The
first analyze reported 2 lint issues, which were fixed and re-checked. Actual output:

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  ...
  Built with build_runner/jit in 38s; wrote 4 outputs.

> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.27 seconds.

> flutter analyze lib/features/vendors test/features/vendors      (first run)
   info - Unnecessary duplication of receiver - lib\features\vendors\presentation\pages\vendor_detail_page.dart:181:5 - cascade_invocations
   info - Sort directive sections alphabetically - lib\features\vendors\presentation\providers\vendors_providers.dart:12:1 - directives_ordering
2 issues found. (ran in 11.7s)
```

Fixes (inside the approved scope, logged as deviations): `vendor_detail_page.dart` `_recordPayment` now cascades on
`ScaffoldMessenger.of(context)` directly instead of through a local; `vendors_providers.dart` imports
`get_vendor_cash_accounts.dart` before `get_vendor_ledger.dart`. No behaviour change.

```
> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.23 seconds.

> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 3.4s)

> flutter test test/features/vendors
...
00:34 +159: .../vendor_pages_test.dart: Record vendor payment a viewer is not offered Record payment
00:34 +160: All tests passed!

> powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1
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

Grep checks in `lib/features/vendors`: no `/data/` imports in `presentation/pages` or `presentation/widgets`, no
`dart:io`, no `print(`, no `Dio(` / `SharedPreferences.getInstance(` / `FlutterSecureStorage(` / `Connectivity(`.
The two `// ignore: one_member_abstracts` lines carry a same-line reason (allowed by `code-style.md`).

Not run: full-project `flutter analyze` / `flutter test` (other features in progress), `flutter build web` and
`flutter build windows` (no plugin, platform or pubspec change in this stage), iOS/macOS (cannot build on Windows).
Live API not checked (no running backend or signed-in session in this step). The review of this money stage was a
self-review; no independent reader was available.

## 5. Review findings round (2026-11-21)
See 02-logic.md §5. Wiring change: `VendorEditorDialog` watches `vendorOpeningAlreadyCorrectedProvider(vendor.id)`,
which watches `vendorLedgerProvider(vendorId, all dates)`. Only the edit dialog reads it, and only Owner and
Administrator can open that dialog. These are the same roles as `GET vendors/{id}/ledger`. The provider follows
`ledgerRevisionProvider` through the ledger provider, so a correction refreshes it. A failed read never blocks
saving; it shows the caution text.
#### Verification (2026-11-21, after the review fixes)
Scoped to the vendors paths (other features were being changed concurrently). Actual output:

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  ...
  Built with build_runner/jit in 29s; wrote 22 outputs.

> C:\flutter\bin\dart.bat format lib/features/vendors test/features/vendors
Formatted 101 files (0 changed) in 0.23 seconds.

> flutter analyze lib/features/vendors test/features/vendors
Analyzing 2 items...
No issues found! (ran in 6.1s)

> flutter test test/features/vendors
...
00:21 +170: .../vendor_views_test.dart: VendorDetailView selecting a tab reports it
00:21 +171: All tests passed!

> powershell -NoProfile -ExecutionPolicy Bypass -File .claude\skills\verify\check_boundaries.ps1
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

The 22 build_runner outputs cover the whole project (other agents' changes included); the vendors output is the new
`vendorOpeningAlreadyCorrectedProvider` in `vendor_read_providers.g.dart`. Not run: full-project analyze and test,
web and Windows builds, live API. The 160 → 171 test count is 11 new tests (5 rule, 3 provider, 3 page).
