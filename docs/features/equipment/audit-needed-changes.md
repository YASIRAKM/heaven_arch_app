# Equipment & Overheads: Needed Changes

**Module:** `lib/features/equipment/`, `test/features/equipment/`, `docs/features/equipment/`

## 1. Functional, F13, F14 & Picker Fixes
1. **>200 picker & name lookup cap (`equipment_lookup_remote_data_source.dart:28-52`, `equipment_controllers.dart:137-148`):**
   - `projects`, `vehicles`, and `vendors` dropdowns fetch only page 1 (`pageSize: 200`) with no search. Also `EquipmentProjectNamesController` only resolves names from the first 200 projects, falling back to `'Project'` / `'Linked project'` for project #201+.
2. **Watch `ledgerRevisionProvider` / `DataTopic.projects` in read/lookup controllers (`equipment_controllers.dart`, `equipment_form_options_controller.dart`):**
   - `MonthToDateOverheadsController`, `EquipmentProjectNamesController`, and `EquipmentFormOptionsController` do not watch `ledgerRevisionProvider`, so external project/vendor/vehicle/cash-account changes stay stale.
3. **Display/open `attachmentId` on `ExpenseDetailView` (`expense_detail_view.dart:117-171`):**
   - Capture-confirmed expenses carry `attachmentId` (`sourceMode` = image/pdf/voice), yet `ExpenseDetailView` displays `Source` text only and never links to `/files/:fileId` (`AppRoutes.fileViewerName`).
4. **Resolve vehicle name on `ExpenseDetailView` (`expense_detail_view.dart:164-166`):**
   - Shows `'Linked vehicle'` whenever `vehicleId != null`, even for Owner/Admin who can read `/vehicles`.
5. **Expose API-supported list filters (`equipment_remote_data_source.dart:54-61`):**
   - `AssetExpenseListQuery` already supports `from`, `to`, `category`, and `projectId`, while `EquipmentPage`/`EquipmentListView` only expose `view`, `status`, and `search`.
6. **Audit history link:**
   - No link from `ExpenseDetailView` to `/account/audit?entityType=AssetOrExpense&entityId=...` for Owner/Admin.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/equipment/` has **0 `testLayoutMatrix` calls** (`equipment/01-ui.md:154`). Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) across `EquipmentListView` (all 3 tabs), `ExpenseDetailView`, and `AssetExpenseForm`.

## 3. Stale Documentation & Open Questions
- Update `docs/features/equipment/03-wiring.md:48,201` (F13 shared revision & F15 shared `LoadNotice` already landed) and `02-logic.md:180` (projects/vendors/cashbook already landed).
- **Open Product / API Questions:**
  - **B7 / Attachments:** `AssetsAndExpensesController` has no attachment upload endpoint (`OperationsControllers.cs:67-103`; only `CapturesController` creates `attachmentId`).
  - **UX §4.7 review workflow & `"Needs review"`:** API posts immediately on create (`Active`/`Voided` only).
  - **Void reason:** `VoidAssetExpenseDialog` (`equipment_dialogs.dart:141-146`) requires a non-empty `Reason`, while `AssetsAndExpensesController.Delete` accepts optional `?reason`.
