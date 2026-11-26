# Cashbook: Current State Audit

**Module:** `lib/features/cashbook/` · `test/features/cashbook/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`cashbook`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.13, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Cashbook/`, `CashbookController.cs`, `endpoints.md` §6.4

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/cashbook/presentation/cashbook_routes.dart:12-18` mounts `/money/cashbook` (`CashbookPage`), reading `CashbookQuery` (`tab`, `from`, `to`, `accountId`, `filter`, `q`, `sourceType`, `sourceId`).
- Nested under `Money` (`AppModule.cashbook`, `ManageOperations` roles: Owner/Admin).

### Architecture Layers
- **Domain:** 6 entity/enum/input/rule files (`CashAccount`, `Cashbook`, `CashSourceTypes`, `CashbookRules`, etc.), `CashAccountsRepository`, `CashbookRepository`, 7 use cases (`GetCashbook`, `GetCashAccounts`, `CreateCashAccount`, `UpdateCashAccount`, `AddManualCashEntry`, `TransferCash`, `ReconcileCashEntries`).
- **Data:** `CashbookRemoteDataSource` (`/cash-accounts`, `/cashbook`, `/cashbook/entries`, `/cashbook/transfers`, `/cashbook/reconcile`), 4 models, `CashbookRepositoriesImpl`.
- **Presentation:** `CashbookPage`, `cashbook_dialogs.dart`; 4 provider files (`cashbook_providers`, `cashbook_permissions`, `cashbook_queries`, `cashbook_mutations`); 10 presentation models (incl. `cash_movement_links.dart`); 8 widgets (`CashbookView`, `CashbookDaybookView`, `CashAccountsView`, `CashbookBalancePanel`, `CashEntryDetailsView`, `CashEntryForm`, `CashTransferForm`, `CashAccountForm`).

### F13 / Cross-Module & Responsive Status
- **F13:** `cashbookProvider` and `cashbookAccountsProvider` watch `ledgerRevisionProvider` (`cashbook_queries.dart:27,34`); `CashEntryController`, `CashTransferController`, and `CashAccountFormController` bump `ledgerRevisionProvider` (`cashbook_mutations.dart:22-28`).
- **Cross-module links:** `CashbookPage._armSourceHandoff` (`:78-113`) receives `?sourceType=&sourceId=` and opens `CashEntryDetailsView` with linked transfer legs/reversals (`cash_movement_links.dart`) and `ReturnLink`; `CashEntryDetailsView` links `Open project` when `projectId != null`. **However, zero external modules pass `sourceType`/`sourceId` yet.**
- **Responsive & Tests:** Both `CashbookDaybookView:149` and `CashAccountsView:73` pass `mediumLayout: RecordsMediumLayout.table`. `CashbookBalancePanel` adapts 1/2 columns; `CashEntryDetailsView` uses `ModuleDialogFrame(maxWidth: 560)`. **`testLayoutMatrix` (4 calls)** covers `CashbookBalancePanel`, `CashbookDaybookView`, `CashAccountsView`, and `CashEntryDetailsView`.
