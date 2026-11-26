# Payroll: Current State Audit

**Module:** `lib/features/payroll/` · `test/features/payroll/` (22 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`payroll`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.12, §5 Journey C, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Payroll/`, `PeopleControllers.cs` (`PayrollController`, `endpoints.md` §6.5)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/payroll/presentation/payroll_routes.dart:15-33` mounts `/money/payroll` (`PayrollPage`, query `view`, `status`, `page`, `week`) and `:runId` (`PayrollRunDetailPage`, preserving `ReturnContext`).
- Nested under `Money` (`AppModule.payroll`, `ManageOperations` roles: Owner/Admin).

### Architecture Layers
- **Domain:** `PayrollRun`, `PayrollPayment`, `LaborAllocation`, `PayrollRunDetail`, `PayrollDeduction`, `PayrollRunPdf`, `PayrollEmployeeOption`, `PayrollCashAccount`, `PayrollWeek` (parity-tested against C# `WeekBoundaries`), 4 repository interfaces, 15 use cases.
- **Data:** `PayrollRemoteDataSourceImpl` (`/payroll/*`, `POST /exports` `PayrollRun`, `/employees`, `/cash-accounts`, `/business`), `PayrollRunFileRepositoryImpl`, 3 other repository implementations.
- **Presentation:** `PayrollPage`, `PayrollRunDetailPage`, `PayrollFlows`, `PayrollPdfFlow`, `PayrollRunsListView`, `PayrollSnapshotPanel`, `PayrollRunDetailView`, `PayrollPaymentLineView`, `PayrollDeductionsListView`, `PayrollDeductionDetailView`, `PayrollRunPdfResultView`, 7+ controllers.

### F13 / F14 / Cross-Module & Responsive Status
- **F13:** `PayrollRunActionsController._invalidateRun` (`payroll_run_actions_controller.dart:107-112`) bumps `ledgerRevisionProvider`.
- **F14:** Fully adopted (`Download PDF` via `FileDownloader`, `PDF link` via `POST /exports` + `ExternalLinkLauncher`).
- **Cross-module links:** `PayrollRunDetailPage:72-85` opens `Projects` workspace with `returnTo` and opens `Cashbook` (currently without `sourceType`/`sourceId`).
- **Responsive & Tests:** `PayrollRunsListView`, `PayrollDeductionsListView`, and `PayrollRunDetailView` use `RecordsMediumLayout.table` (cards on compact `<600`, horizontal-scroll table on medium & expanded). `PayrollSnapshotPanel` adapts 4/2/1 columns. `payroll_views_test.dart` runs **`testLayoutMatrix` (4 calls)** on `PayrollRunsListView`, `PayrollRunDetailView`, `PayrollPaymentLineView`, and `PayrollDeductionsListView`.
