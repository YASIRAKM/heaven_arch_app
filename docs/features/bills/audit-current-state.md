# Bills Review: Current State Audit

**Module:** `lib/features/bills/` · `test/features/bills/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`bills`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.9, §5 Journey B, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/MaterialBills/`, `MaterialBillsController.cs`

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/bills/presentation/bills_routes.dart:10-26` mounts `/money/bills` (`BillsPage`, `?status=`) and `/money/bills/:billId` (`BillDetailPage`).
- Nested under `Money` (`AppModule.bills`, default entry for `Money`).

### Architecture Layers
- **Domain & Data:** Intentionally delegates to `materials` domain/use cases via `billsMaterialBillRepositoryProvider` (`lib/app/di/feature_bindings.dart:27-29`, F15 clean).
- **Presentation:** `BillsPage`, `BillDetailPage`, `BillPostHost`, `BillReturnHost`, `BillReviewHost`, `BillVoidHost`; 4 provider files (`bills_providers`, `bills_read_providers`, `bills_list_query_controller`, `bill_actions_controller`); 6 widgets (`BillsListView`, `BillDetailView`, `BillAmountsCard`, `BillLinesCard`, `BillReturnsCard`, `BillReturnDialog`), plus shared `BillFlowPanel.review()`.

### F13 / F14 / Cross-Module & Responsive Status
- **F13:** Watches `dataRevisionProvider(DataTopic.materialBills)` (`bills_read_providers.dart:32,51,86`) and bumps it in `BillActionsController._finish` (`bill_actions_controller.dart:165`).
- **F14:** `BillActionsController.attach` (`bill_actions_controller.dart:104-109`) uses `filePickerServiceProvider` for attaching photos/PDFs to bills; **however**, `BillDetailView._FilesCard` (`bill_detail_view.dart:205-228`) does not open existing attachments.
- **Cross-module links:** Opens `/operations/materials?editBill=...` (`BillDetailPage:120-128`), `AppRoutes.vendorDetailName` with `ReturnContext` (`:176-182`), and `AppRoutes.projectWorkspaceTabName` (`tab: 'bills'`, `:183-193`).
- **Responsive & Tests:** `BillsListView` uses `ModuleListScaffold` (default `RecordsMediumLayout.cards`). `BillDetailView` uses `RecordDetailScaffold`. `BillReturnDialog._ReturnLineCard` (`bill_return_dialog.dart:394-443`) uses fixed `SizedBox` widths (`140`, `120`, `160`) in a `Wrap`. **0 `testLayoutMatrix` calls** (`bills_pages_test.dart` tests `400` & `1280` light 1.0x only).
