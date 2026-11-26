# App Shell & Foundation: Needed Changes

**Scope:** `lib/app/`, `lib/core/`, `lib/shared/`, `test/app/`, `macos/`, `docs/features/`

## 1. Responsive & Multi-Device Gaps
1. **Per-feature `testLayoutMatrix` coverage gap (12 of 19 features missing):**
   - Only `auth`, `cashbook`, `clients`, `payroll`, `quotations`, `reports` (partial), and `settlement` currently run `testLayoutMatrix`.
   - Missing in: `advances`, `attendance`, `audit`, `bills`, `business_settings`, `equipment`, `files`, `fleet`, `materials`, `people`, `projects`, `vendors`.
2. **`test/app/app_test.dart` responsive & route coverage gaps:**
   - `app_test.dart:396-407` tests `[320x640, 800x900, 1400x900]` in **light mode only** using deprecated `textScaleFactorTestValue`, skipping `1280x800` and **dark mode**.
   - `app_test.dart:361-368` does not assert `rail.labelType == NavigationRailLabelType.all` on medium (tablet).
   - `app_test.dart` does not pump `/sign-in`, `/register`, `/forgot-password`, `/reset-password`, `/session`, `/account/password`, `/account/business`, `/account/settings`, `/account/audit`, or `/files/:fileId`, nor `AccountMenu` navigation to `Business settings`, `Audit log`, and `Change password`, nor `Meta+K` shortcut.
3. **Tablet (`medium`) `ShellTopBar` tightness:**
   - At `600px` width + `2.0x` text scale, `ShellTopBar` (`shell_top_bar.dart:67-78`) gives `GlobalSearchField` a fixed `240px` width alongside the rail, `ThemeToggleButton`, and `AccountMenuButton`, aggressively truncating the breadcrumb. Consider responsive search collapse or flexible width on narrow medium screens.
4. **React UX parity polish in `AppShell`:**
   - `ModuleNavStrip` (`lib/app/router/shell/module_navigation.dart:66-104`) does not auto-scroll the active chip into view on route change (`AppShell.tsx:46-48`).
   - `GlobalSearchField` omits a visible `⌘K` / `Ctrl+K` hint chip (`AppShell.tsx:121`) and `Escape` unfocus/collapse handling.
   - `globalSearchControllerProvider` is only wired in `QuotationsListPage` (`clients`, `projects`, `settlement`, and other list pages ignore shell global search).

## 2. Foundation & Platform Gaps
1. **macOS entitlements for F14 (`macos/Runner/*.entitlements`):**
   - `DebugProfile.entitlements` and `Release.entitlements` lack `com.apple.security.files.user-selected.read-write` (required for `file_picker` / `saveFile` on macOS), and `Release.entitlements` lacks `com.apple.security.network.client`.
2. **Duplicate API link resolution helpers:**
   - `ApiLinkResolver` (`features/files`), `resolveApiLink` (`features/reports`), and `ProjectLinks.resolve` (`features/projects`) duplicate server-relative URL resolution; consider consolidating into `lib/core/network/` or `lib/core/files/`.
3. **Cross-feature `GetRecordHistory` (`audit`) & `FileViewerPage` (`files`) adoption:**
   - Decide whether to bind `AuditRepository` / `GetRecordHistory` in `lib/app/di/feature_bindings.dart` for record detail "History" sections, and whether attachment lists across modules should route to `/files/:fileId`.
4. **Searchable pickers above 200 items:**
   - `ReportLookupField` (`reports`) and `PartyPickerDialog` (`advances`) already support debounced server search beyond 200 items. `attendance`, `equipment`, `fleet`, `materials`, `payroll`, `projects`, and `quotations` still cap dropdowns at `pageSize: 200` (needs reusable paged/searchable picker widget or per-feature adoption).

## 3. Stale Foundation Documentation (`docs/features/README.md` & `foundation/`)
1. **`docs/features/README.md` needs full sync:**
   - Line 12 still points to `.claude/rules/workflow.md`.
   - Lines 34, 40–52, 59–77, 92–98, 144–152 predate F5/F14/F15 and the 2026-11-21 phase-2 updates (`advances` still shown `Blocked`, `materials`/`bills` say ledger actions not offered, `vendors` says `Partial`, `BusinessSettings`/`Audit`/`Files` say placement undecided).
2. **`docs/features/foundation/f15-architecture-cleanup.md:147-151`:**
   - Marked `Verified (2026-11-21)` even though whole-project `flutter test` did not finish in that run.

## 4. Open Questions
- **A4:** Confirm whether `AppConfig.apiBaseUrl` is always the public origin for relative export/share URLs (`/api/v1/files/{id}?token=`, `/api/v1/shared/{token}`).
- **Cross-module global search:** Should `ShellTopBar`'s `GlobalSearchField` feed every list screen or remain per-page / search-supported modules only?
