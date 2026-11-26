# Materials & Bills: Current State Audit

**Module:** `lib/features/materials/` · `test/features/materials/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`materials`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `src/components/ProjectWorkspace.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.5, §5 Journey B, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/MaterialBills/`, `Features/Captures/`, `MaterialBillsController.cs`, `CapturesController.cs`, `MaterialBillCalculator.cs`

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/materials/presentation/materials_routes.dart:11-27` mounts `/operations/materials` (`MaterialsPage`, reading `view`, `status`, `state`, `editBill`, `projectId`) and `/operations/materials/:captureId` (`CaptureDetailPage`).
- Nested under `Operations` (`AppModule.materials`, any member reads; `SiteWork` creates/edits drafts and uploads captures).

### Architecture Layers
- **Domain:** 14+ entity/enum/input files, `MaterialBillCalculator` (`domain/calculations/material_bill_calculator.dart:15-89`, matching `MaterialBillCalculator.cs`), 3 repository interfaces (`CaptureRepository`, `MaterialBillRepository`, `MaterialLookupRepository`), **20 use cases**.
- **Data:** `CaptureRemoteDataSourceImpl`, `MaterialBillRemoteDataSourceImpl`, `MaterialLookupRemoteDataSourceImpl`, 12 models, 3 repository implementations. Exposed in `lib/features/materials/di/materials_providers.dart:39-143` (`bills` shares `MaterialBillRepository` via `feature_bindings.dart:27-29`).
- **Presentation:** 8 pages/hosts (`MaterialsPage`, `BillEditorHost`, `CaptureDetailPage`, `CaptureConfirmHost`, `CaptureRejectHost`, `CaptureReviewHost`, `FileCaptureHost`, `VoiceCaptureHost`), 6 provider files, 12 widgets, plus shared `BillFlowPanel` (`lib/shared/bills/bill_flow_panel.dart`).

### F13 / F14 / Cross-Module & Responsive Status
- **F13:** List/detail providers watch `dataRevisionProvider(DataTopic.materialBills)` (`materials_list_providers.dart`, `capture_detail_controller.dart:20`) and all mutations bump it (`bill_form_controller.dart:33`, `capture_detail_controller.dart:92`, `file_capture_controller.dart:116`), cascading to `ledgerRevisionProvider`.
- **F14:** `FileCaptureController.pick` (`file_capture_controller.dart:59-61`) uses `filePickerServiceProvider` for images/PDFs; **however**, `CaptureDetailView` (`capture_detail_view.dart:169-184`) does not open source files via `/files/:fileId` (`FileViewerPage`) or `ExternalLinkLauncher`.
- **Cross-module links:** Accepts `?projectId=` and `?editBill=` handoffs; opens `AppRoutes.billDetailName` with `ReturnContext`.
- **Responsive & Tests:** `MaterialsListView` uses `ModuleListScaffold` (default `RecordsMediumLayout.cards`). `BillEditorDialog` uses `ModuleDialogFrame` (`Dialog.fullscreen` on compact), `_FieldGrid` (1/2 cols scaled by `textScalerOf`), and `_LineNumbers` (3 cols vs stacked). `CaptureDetailView` uses `RecordDetailScaffold`. **0 `testLayoutMatrix` calls** (`materials_pages_test.dart` tests `400`/`1280`; `bill_editor_test.dart` tests `400`/`800`/`1280` light 1.0x).
