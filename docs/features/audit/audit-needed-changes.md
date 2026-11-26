# Audit: Needed Changes

**Module:** `lib/features/audit/`, `test/features/audit/`, `docs/features/audit/`

## 1. Cross-Feature Integration & Responsive Gaps
1. **Wire `GetRecordHistory` into feature detail screens (if approved):**
   - `GetRecordHistory` (`get_record_history.dart`) and `getRecordHistoryProvider` (`audit_providers.dart:28-29`) have zero callers outside `audit`.
   - To surface inline record history or "View audit history" deep links (`/account/audit?entityType=...&entityId=...`) in `projects`, `people`, `attendance`, `materials`, `bills`, `quotations`, `payroll`, `vendors`, `cashbook`, and `settlement` for Owner/Admin, bind `AuditRepository` / `GetRecordHistory` in `lib/app/di/feature_bindings.dart` (respecting F15 boundaries) or link to `AppRoutes.auditLogName` with `AuditQueryKeys`.
2. **Add `testLayoutMatrix` coverage:**
   - Replace/supplement the single `320x800` light test in `test/features/audit/presentation/audit_presentation_test.dart:234-244` with full `testLayoutMatrix` coverage on `AuditLogView` (including `AuditFilterBar` and expanded `AuditEventTile` states across `320`, `800`, `1280`, `1.0`/`2.0` text scale, light/dark).

## 2. Stale Documentation
- Update `docs/features/audit/README.md:13-14,21`, `02-logic.md:3,117`, and `03-wiring.md:3,73,95,99-100`: remove outdated claims that the route, `AuditQueryKeys`, and account-menu entry are not registered yet (all three are live in `routes.dart`, `app_router.dart:86`, and `account_menu_button.dart:86`).

## 3. Open Product / API Questions
1. **Site Supervisor attendance history (B5):** `GET /audit` uses `Policies.ManageOperations` (`ReportsController.cs:164`), so `SiteSupervisor` cannot view attendance correction history as suggested in UX §4.4.
2. **Entity type / action catalogue:** No API endpoint lists valid `entityType` or `action` filter values, forcing free-text filter inputs in `AuditFilterBar`.
