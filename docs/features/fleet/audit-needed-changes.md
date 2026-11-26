# Fleet & Vehicles: Needed Changes

**Module:** `lib/features/fleet/`, `test/features/fleet/`, `docs/features/fleet/`

## 1. Functional, Picker & Wiring Fixes
1. **>200 picker cap (`fleet_lookup_remote_data_source.dart:25-33`, `fleet_form_options_controller.dart:33-40`):**
   - `getProjectOptions()` and `getVehicles()` fetch only page 1 (`pageSize: 200`) with no search. Creating a new transaction for project #201+ or vehicle #201+ is blocked; adopt searchable/paged pickers (`ReportLookupField` / `PartyPickerDialog` pattern).
2. **Add `operatorEmployeeId` picker (`vehicle_form.dart:48-53, 109`):**
   - `VehicleForm` currently exposes only free-text `operatorName` and preserves `existing?.operatorEmployeeId`. Since `people` is Verified, bind `People` domain repository via `feature_bindings.dart` (F15) so Owner/Admin can link an employee (`VehicleService.cs:161`).
3. **Watch `ledgerRevisionProvider` / `DataTopic.projects` in `FleetFormOptionsController` (`fleet_form_options_controller.dart:30-61`):**
   - Creating or editing a project/cash account elsewhere currently leaves form dropdowns stale.
4. **Surface existing `attachmentId` on `VehicleLedger` entries (`vehicle_ledger_sections.dart:221-328`):**
   - If `entry.attachmentId != null`, `_EntryTile` does not display or link to `AppRoutes.fileViewerName` (`/files/:fileId`).
5. **Audit history link:**
   - No link from `VehicleDetailView` to `/account/audit?entityType=Vehicle&entityId=...` for Owner/Admin.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/fleet/` has **0 `testLayoutMatrix` calls** (logged as follow-up in `fleet/01-ui.md:152`). Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) across `FleetListView`, `VehicleDetailView` (verify `_EntryTile` `Row` at `320px` + `2.0x` scale), `VehicleForm`, and `VehicleTransactionForm`.
- Check `VehicleDetailView` 3-card grid on `expanded` (`record_detail_scaffold.dart:145-157` leaves an empty slot beside `Entries` on row 2) and consider `ListView.builder` if entry lists grow large.

## 3. Stale Documentation & Open Questions
- Update `docs/features/fleet/03-wiring.md:53,126,204,206`: remove outdated notes that `people` is not Verified yet, that `LoadNotice` is local (`fleet_load_notice.dart` moved to `shared/` in F15), and that no shared refresh signal exists (F13 landed).
- **Open Product / API Questions:**
  - **B7 / Attachments:** `VehiclesController` has no attachment upload endpoint (`OperationsControllers.cs:16-60`); confirm whether upload endpoints will be added.
  - **Void reason:** `VoidVehicleTransactionDialog` (`fleet_dialogs.dart:229-234`) requires a non-empty `Reason`, while `VehiclesController.VoidTransaction` takes optional `?reason` (`OperationsControllers.cs:54-59`).
  - **B7:** No `driver` field on `VehicleTransactionRequest`; no archive/delete vehicle endpoint; no `"Entries"` count per vehicle.
