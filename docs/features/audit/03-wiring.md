# Audit: UI and Wiring

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

There is no prototype screen to port (`../workledger-operations` has no audit module; tracker note "BusinessSettings,
Audit and Files ... have no module of their own in the prototype"). The View is composed from the shared kit
(`PageHeader`, `Callout`, `EmptyState`, `ErrorState`, `LoadingState`) and built together with its wiring, so the
UI stage is folded into this doc.

## 1. Plan

### Goal
An Owner or Administrator opens the audit log, filters it, pages through it and expands an entry to see the reason,
the before and after snapshots and the trace id.

### Sources
- [02-logic.md](02-logic.md) and its sources.
- `.claude/rules/wiring.md` (filters in the URL, failure table), `react-to-flutter.md` (four destinations only),
  `platforms.md`.
- UX spec: `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` lines 17, 150, 174 (audited corrections),
  464 (Administrator manages account-wide administration).

### Screen binding
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `AuditLogView` | proposed `/account/audit` (top level, beside the account routes, outside the four destinations) | `AuditLogController` (family: `AuditFilter`) | `GetAuditEvents` | Owner, Admin load; Site Supervisor and Viewer see a notice and no request is made; unknown or no role asks the server (403 shown as "Not available") |

### Actions
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| `onApplyFilter` | navigation to the same path with the new query (page reset to 1) | `GetAuditEvents` via rebuild | new page | shared failure text |
| `onPage` | navigation with `page=` | same | page shown | same |
| `onRetry` | `ref.invalidate(auditLogControllerProvider(filter))` | same | reload | same |

### Invalidation
Read-only feature: nothing to invalidate.

### URL query
`entityType`, `entityId`, `action`, `from`, `to` (`yyyy-MM-dd` calendar days, local), `page`. A day becomes the UTC
instants of its local start and end (`AuditFilter.toAuditQuery`).

### Layout
One scrolling column capped at 960 px; filters wrap on compact; events are expandable cards; no table (long JSON).

## 2. Review
**Reviewed by:** Claude on 2026-11-21.

| Finding | Severity | Resolution |
|---|---|---|
| `Uri.replace(queryParameters: null)` keeps the old query, so "Clear" would not clear | High | Page builds a new `Uri(path:, queryParameters:)` |
| Backwards date range returns an empty list, not an error, on the server | Medium | View warns and disables Apply |
| Query keys belong in `routes.dart` (`code-style.md`) but this step may not edit it | Medium | Kept in `AuditQueryKeys` in the feature; listed as a follow-up for integration |
| Route paths must live only in `routes.dart` | Check | `auditRoutes({path, name})` takes them as arguments |
| Status by colour alone | Check | No status chips; text only |

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4 (see [02-logic.md](02-logic.md)).

## 3. Execution

### Changes
- `lib/features/audit/presentation/audit_routes.dart`, `audit_permissions.dart`
- `presentation/models/audit_filter.dart`
- `presentation/providers/audit_log_controller.dart`
- `presentation/pages/audit_log_page.dart`
- `presentation/widgets/audit_log_view.dart`, `audit_filter_bar.dart`, `audit_event_tile.dart`
- Tests: `test/features/audit/presentation/audit_presentation_test.dart` (filter parsing and UTC bounds, controller
  loading to data and to error without retry, View states, expand, empty copy, forbidden, refused role, apply filter,
  320 px at 2x text, page deep link and navigation through a real `GoRouter`, no request for a Site Supervisor).

### Deviations from plan
- Query keys stay in the feature (`AuditQueryKeys`) instead of `routes.dart`, because this step may not edit `lib/app`.

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

Fixes made during verify (2026-11-21):
- Analyzer infos: null-aware map entries in `AuditFilter.toQuery`, `pageSize` now `PageRequest.defaultPageSize` (redundant argument removed), typed `AsyncLoading<Paged<AuditEvent>>` in `AuditLogPage`.
- Bug: "Apply filters" sent the draft captured at the last build, so typed text was lost (typing does not rebuild the bar). The button now reads the draft when pressed (`audit_filter_bar.dart`).
- Overflow at 320 px and 2x text: date buttons are `Flexible` inside their row, and the pager buttons sit in a `Wrap`.
- Test: the route test now pumps `MaterialApp.router` with `AppTheme.light()`, because `Callout` reads the app token extension.

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/audit test/features/audit` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/audit` | `+34: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
- Integration: register the route and an account-menu entry for Owner and Administrator (see the step result).
- Move `AuditQueryKeys` into `routes.dart`.
