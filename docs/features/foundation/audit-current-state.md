# App Shell & Foundation: Current State Audit

**Scope:** `lib/app/`, `lib/core/`, `lib/shared/`, `test/app/`, `test/core/`, `test/shared/`, `docs/features/foundation/`
**Reviewed against:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` (§2, §6, §10), `../workledger-operations/src/components/AppShell.tsx`, `src/app/navigation.ts`, `../HeavenArchitecture/docs/api/endpoints.md`

## 1. What Currently Exists

### App Shell, Routing & Navigation (`lib/app/`)
- **Entry & DI (`lib/app/app.dart`, `lib/app/app_provider_observer.dart`, `lib/app/di/feature_bindings.dart`):**
  - `feature_bindings.dart` wires cross-feature repository abstractions (`clients`, `settlement`, `bills`) without cross-feature `data/` or `presentation/` imports.
- **Router (`lib/app/router/`):**
  - `routes.dart`: Centralizes all route paths, parameters (`RouteParams`), `RouteQuery` (`returnTo`, `returnLabel`, `from`), and module query keys (`ClientsQueryKeys`, `ProjectsQuery`, `ProjectHandoffQuery`, `AttendanceQueryKeys`, `PeopleQueryKeys`, `FleetQueryKeys`, `EquipmentQueryKeys`, `QuotationsQueryKeys`, `MaterialsQueryKeys`, `BillsQueryKeys`, `AdvancesQuery`, `VendorRouteQuery`, `PayrollQueryKeys`, `CashbookQuery`, `ReportsQueryKeys`, `AuditQueryKeys`, `SettlementQuery`).
  - `app_router.dart`: Mounts `authRoutes()`, `businessSettingsRoutes()` (`/account/settings`), `auditRoutes()` (`/account/audit`), `filesRoutes()` (`/files/:fileId`), and the four-branch `StatefulShellRoute.indexedStack` (`Clients`, `Projects`, `Operations`, `Money`) guarded by `authRedirect` + `shellRedirect`.
  - `app_navigation.dart`: Defines `PrimaryDestination` (4 destinations) and `AppModule` (15 nested modules) with role visibility (`_anyMember`, `_siteWork`, `_manageOperations`).
  - `app_shell.dart` + `shell/`: `ShellTopBar` (`GlobalSearchField`, `ThemeToggleButton`, `AccountMenuButton`), `ModuleNavStrip` (compact/medium chip strip), `ModuleNavList` (expanded rail list), and `Ctrl+K` / `Cmd+K` search shortcut via `CallbackShortcuts`.
- **Theme (`lib/app/theme/`):**
  - `app_colors.dart`, `app_tokens.dart`, `app_typography.dart`, `app_layout.dart`, `app_theme.dart`, `theme_mode_controller.dart` implement WorkLedger light/dark tokens (`#F5F7FA` / `#10161D` canvas, `#16796F` / `#55B9AA` accent, Manrope + DM Sans + Inter tabular figures).

### Core & Shared Responsive Kit (`lib/core/`, `lib/shared/`)
- **Core (`lib/core/` — 56 non-generated files):** Errors/failures (`F1`, `F2`), envelope/paging (`F3`), `AppConfig` (`F4`), single-flight rotating token refresh (`F5`), `IdempotencyKey` (`F6`), multipart bytes upload (`F7`), `Decimal`/`DateOnly`/UTC JSON converters (`F8`), `DataRevision`/`LedgerRevision` (`F13`), six-platform `FilePickerService`/`FileSaver`/`ExternalLinkLauncher`/`FileDownloader` (`F14`), and `check_boundaries.ps1` (`F15`).
- **Shared (`lib/shared/` — 42 non-generated files):**
  - Breakpoints (`lib/shared/responsive/breakpoints.dart`): `compact < 600`, `medium 600..1023`, `expanded >= 1024`.
  - `AdaptiveScaffold` (`lib/shared/widgets/adaptive_scaffold.dart`): Bottom `NavigationBar` on compact; collapsed `NavigationRail` (`labelType: NavigationRailLabelType.all`) on medium; extended `NavigationRail` with `BrandLockup` + `ModuleNavList` on expanded.
  - Module UI Kit (`lib/shared/widgets/module/`): `ModulePageFrame` (`NestedScrollView` with `_MinHeightBody`), `ModuleListScaffold`, `RecordsTable` (lazy card list on compact, `RecordsMediumLayout.cards` or `.table` on medium, horizontal-scroll semantic table with arrow-key scroll on expanded), `RecordDetailScaffold`, `WorkspaceScaffold`, `ModuleDialogFrame` (`Dialog.fullscreen` + `SafeArea` + pinned bottom actions on compact, modal dialog + `Ctrl/Cmd+Enter` on medium/expanded), `RecordFormDialog` (responsive 1/2-col `_FieldGrid`, server field errors, `IdempotencyKeyTracker`), `ConfirmActionDialog`.
  - Shared `testLayoutMatrix` (`test/helpers/layout_matrix.dart`): Tests `320x800`, `800x800`, `1280x800` × `1.0`/`2.0` text scale × `light`/`dark`, plus `320x480` scale `2.0` and `320x640` scale `2.0` with `300px` keyboard inset.

### Responsive Status & Baseline Verification (2026-11-26)
- Bottom `NavigationBar` order (`Clients`, `Projects`, `Operations`, `Money`), compact `SafeArea(bottom: false)` wrapping, tablet labeled rail (`NavigationRailLabelType.all`), and full-screen mobile dialogs are implemented in shared infrastructure.
- `C:\flutter\bin\dart.bat format --output=none --set-exit-if-changed lib test`: `Formatted 1881 files (0 changed) in 8.56 seconds.` (`exit 0`)
- `.agents/skills/verify/check_boundaries.ps1`: `PASS: no import-boundary violations.` (`exit 0`)
- `flutter analyze`: `No issues found! (ran in 118.6s)` (`exit 0`)
- `flutter test`: `10:54 +3722: All tests passed!` (`exit 0`)
- `flutter build web`: `√ Built build\web` (Wasm dry run succeeded, `98.8s`, `exit 0`)
- `flutter build windows`: `√ Built build\windows\x64\runner\Release\heavens_architecture.exe` (`59.7s`, `exit 0`)
- iOS and macOS builds: Not verified (cannot build on this Windows machine).
