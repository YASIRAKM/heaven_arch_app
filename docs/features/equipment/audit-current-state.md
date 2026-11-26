# Equipment & Overheads: Current State Audit

**Module:** `lib/features/equipment/` · `test/features/equipment/` (12 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`equipment`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/operations/equipment`), `docs/WorkLedger-Complete-UX-Flow.md` §4.7, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/AssetsAndExpenses/`, `OperationsControllers.cs` (`AssetsAndExpensesController`, `endpoints.md` §6.6)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/equipment/presentation/equipment_routes.dart:14-36` mounts `/operations/equipment?view&status` (`EquipmentPage`, `view` = `equipment` | `overheads` | `site-expenses`, `status` = `all` | `active` | `voided`) and `:expenseId` (`ExpenseDetailPage`).
- Nested under `Operations` (`AppModule.equipment`, any member reads; `ManageOperations` creates/corrects/voids).

### Architecture Layers
- **Domain:** 6 entity/param/rule files (`AssetExpense`, `OverheadPeriodTotal`, `EquipmentRules`, etc.), 2 repository interfaces (`EquipmentRepository`, `EquipmentLookupRepository`), 10 use cases.
- **Data:** `EquipmentRemoteDataSource` (`/assets-and-expenses`, `/reports/dashboard`), `EquipmentLookupRemoteDataSource` (`/projects`, `/vehicles`, `/vendors` at `pageSize: 200`, `/cash-accounts`), 5 models, 2 repository implementations.
- **Presentation:** `EquipmentPage`, `ExpenseDetailPage`, `equipment_dialogs.dart`; `EquipmentListView`, `ExpenseDetailView`, `AssetExpenseForm`; 4 provider files (`equipment_mutation_controllers.dart:19` bumps `ledgerRevisionProvider`).

### F13 / F14 / Responsive & Test Status
- **F13:** `equipment_mutation_controllers.dart:19` bumps `ledgerRevisionProvider`, **but** `MonthToDateOverheadsController`, `EquipmentProjectNamesController`, and `EquipmentFormOptionsController` do not watch `ledgerRevisionProvider` or `DataTopic.projects`.
- **Responsive & Tests:** `EquipmentListView` uses `ModuleListScaffold` (3 view tabs, default `RecordsMediumLayout.cards`). `ExpenseDetailView` uses `RecordDetailScaffold` (2 cards: `Record`, `Payment & allocation`). **0 `testLayoutMatrix` calls** (`equipment_pages_test.dart` tests `400` and `1280` light 1.0x only).
