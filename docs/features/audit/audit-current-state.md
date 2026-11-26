# Audit: Current State Audit

**Module:** `lib/features/audit/` (18 non-generated `.dart` files) · `test/features/audit/` (4 `.dart` files)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Audit/AuditQueryService.cs`, `ReportsController.cs` (`AuditController`, `endpoints.md` §6.7)
**UX source:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.x correction history & §8

## 1. What Currently Exists

### Routes & Entry Points
- `routes.dart:37-38` (`AppRoutes.auditLog = '/account/audit'`) and `AuditQueryKeys` (`routes.dart:344-351`) mounted in `app_router.dart:86` via `auditRoutes(...)`.
- Entry point: `AccountMenuButton` (`account_menu_button.dart:55-56,86`) → `AccountMenu` (`account_menu.dart:68-74`), shown only when `role == UserRole.owner || role == UserRole.administrator`.

### Architecture Layers
- **Domain:** `AuditEvent`, `AuditQuery`, `RecordHistoryQuery`, `AuditRepository`, 2 use cases (`GetAuditEvents`, `GetRecordHistory`).
- **Data:** `AuditRemoteDataSource` (`GET /audit`), `AuditEventModel`, `AuditRepositoryImpl`.
- **Presentation:** `AuditPermissions` (`isAuditRefused` for non-Owner/Admin), `AuditLogPage`, `AuditLogController`, `AuditLogView`, `AuditFilterBar` (free-text `Entity type`, `Entity id`, `Action starts with`, date range), `AuditEventTile`.

### Responsive & Test Coverage
- `AuditLogView` uses responsive `ModuleListScaffold` / card & tile layout with expandable event details.
- `test/features/audit/presentation/audit_presentation_test.dart:234-244` runs a single `320x800` at `2.0x` scale light-mode test; **no `testLayoutMatrix`** (`800`, `1280`, dark mode, or expanded `AuditEventTile` at 320px/2x).
- `GetRecordHistory` / `getRecordHistoryProvider` (`audit_providers.dart:28-29`) is built and unit-tested, **but unused across all other features**.
