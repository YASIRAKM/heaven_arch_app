# Vendors: Current State Audit

**Module:** `lib/features/vendors/` · `test/features/vendors/` (16 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`vendors`), `src/components/ModulePage.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.11, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vendors/` (`VendorContracts.cs`, `VendorService.cs`), `VendorsController.cs`, `endpoints.md` §6.3

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/vendors/presentation/vendors_routes.dart:9-27` mounts `/money/vendors` (`VendorDirectoryPage`, `?status=all`) and `/money/vendors/:vendorId` (`VendorDetailPage`, `?tab=&from=&to=`).
- Nested under `Money` (`AppModule.vendors`).

### Architecture Layers
- **Domain:** 10 entity/rule files (including `VendorRules` with `openingEntryPosted` and `hasUnreversibleOpeningCorrection`), 2 repositories (`VendorsRepository`, `VendorCashAccountsRepository`), 9 use cases (incl. `RecordVendorPayment`, `GetVendorCashAccounts`, `GetVendorLedger`, `GetVendorPayments`).
- **Data:** `VendorsRemoteDataSource`, `VendorCashAccountsRemoteDataSource` (`GET /cash-accounts`), 7 models, 2 repository implementations.
- **Presentation:** `VendorDirectoryPage`, `VendorDetailPage`, `vendor_dialogs.dart`, `vendor_payment_dialog.dart`; 9 widget files (`VendorDirectoryView`, `VendorDetailView`, `VendorStatementTab`, `VendorPaymentsTab`, `VendorProfileTab`, `VendorDetailTab`, `VendorFormFields`, `VendorPaymentFormFields`, `vendor_labels.dart`); 7 provider files.

### F13 / Cross-Module & Responsive Status
- **F13:** `vendorDirectory`, `vendorDetail`, `vendorLedger`, and `vendorPayments` watch `ledgerRevisionProvider` (`vendor_directory_controller.dart:71`, `vendor_read_providers.dart:30,41,64`); `RecordVendorPaymentController` and `VendorEditorController` (when opening balance posts) bump `ledgerRevisionProvider`.
- **Outbound links:** `VendorStatementTab` (`vendor_statement_tab.dart:215-225`) links `Open bill` and `Open project`; `VendorPaymentsTab` (`:135-139`) links `Open project`. **Missing:** link to Cashbook (`sourceType=VendorPayment`).
- **Responsive & Tests:** `VendorDirectoryView` uses `ModuleListScaffold` (default `RecordsMediumLayout.cards`). `VendorDetailView` uses `WorkspaceScaffold` (`Statement`, `Payments`, `Profile`). `VendorStatementTab` renders custom `_EntryTile` cards in `ListView.builder` at all widths (row layout on expanded, stacked on compact/medium). **0 `testLayoutMatrix` calls** (`vendor_views_test.dart` and `vendor_pages_test.dart` test `400` & `1280` light 1.0x only).
