# Fleet & Vehicles: Current State Audit

**Module:** `lib/features/fleet/` · `test/features/fleet/` (10 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`fleet`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/operations/fleet`), `docs/WorkLedger-Complete-UX-Flow.md` §4.6, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vehicles/`, `OperationsControllers.cs` (`VehiclesController`, `endpoints.md` §6.6)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/fleet/presentation/fleet_routes.dart:14-37` mounts `/operations/fleet?status&from&to` (`FleetPage`) and `/operations/fleet/:vehicleId?from&to&returnTo&returnLabel` (`VehicleDetailPage`).
- Nested under `Operations` (`AppModule.fleet`, `ManageOperations` roles: Owner/Admin).

### Architecture Layers
- **Domain:** 7 entity/param/report/rule files (`Vehicle`, `VehicleLedger`, `VehicleTransaction`, `FleetReport`, `FleetRules`, etc.), 2 repository interfaces (`FleetRepository`, `FleetLookupRepository`), 11 use cases.
- **Data:** `FleetRemoteDataSource` (`/vehicles`, `/vehicles/{id}`, `/transactions`, `/reports/vehicles`), `FleetLookupRemoteDataSource` (`/projects?pageSize=200`, `/cash-accounts`), 7 models, 2 repository implementations.
- **Presentation:** `FleetPage`, `VehicleDetailPage`, `fleet_dialogs.dart`; 5 widgets (`FleetListView`, `VehicleDetailView`, `VehicleForm`, `VehicleLedgerSections`, `VehicleTransactionForm`); 6 provider files (`fleet_mutation_controllers.dart` bumps `ledgerRevisionProvider`).

### F13 / F14 / Responsive & Test Status
- **F13:** `fleet_mutation_controllers.dart:25` bumps `ledgerRevisionProvider` on vehicle save and transaction record/correct/void, **but** `FleetFormOptionsController` (`fleet_form_options_controller.dart:30-61`) does not watch `ledgerRevisionProvider` or `DataTopic.projects`.
- **Responsive & Tests:** `FleetListView` uses `ModuleListScaffold` (default `RecordsMediumLayout.cards`). `VehicleDetailView` uses `RecordDetailScaffold` (3 cards: `Vehicle details`, `Period summary`, `Entries`). `VehicleEntriesCard` renders entries in a non-lazy `Column`. **0 `testLayoutMatrix` calls** (`fleet_pages_test.dart` tests `400x2400` and `1280x2400` light 1.0x only).
