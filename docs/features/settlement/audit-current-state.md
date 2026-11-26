# Settlement: Current State Audit

**Module:** `lib/features/settlement/` · `test/features/settlement/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`settlement`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `src/components/ProjectWorkspace.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.15, §5 Journey D, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Settlements/`, `SettlementsController.cs`, `ProjectsController.cs`

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/settlement/presentation/settlement_routes.dart` mounts `/money/settlement` (`SettlementPage`, `?projectId=&status=&q=&page=`) and `/money/settlement/:settlementId` (`SettlementDetailPage`).
- Nested under `Money` (`AppModule.settlement`, Owner/Admin only) and linked from `ProjectWorkspacePage`.

### Architecture Layers
- **Domain:** `settlement.dart` entities/enums, `SettlementRepository`, `SettlementCertificateRepository`, 6 use cases (`GetSettlementPreview`, `GetProjectSettlements`, `CreateSettlement`, `GetSettlement`, `FinalizeSettlement`, `DownloadSettlementCertificate`).
- **Data:** `SettlementRemoteDataSource`, `SettlementModel`, `SettlementRepositoryImpl`, `SettlementCertificateRepositoryImpl`.
- **Presentation:** `SettlementPage`, `SettlementDetailPage`, `settlement_dialogs.dart`; 10 widgets (`SettlementProjectsView`, `SettlementProjectView`, `SettlementDetailView`, `SettlementBreakdownCard`, `SettlementQuotationsCard`, `SettlementHistoryCard`, `SettlementMetrics`, `StartSettlementForm`, `ReopenProjectForm`, `FinalizeSettlementCopy`); 6 provider files (`settlement_projects_link.dart` binds `ProjectsRepository` via `feature_bindings.dart:23-25`).

### F13 / F14 / Cross-Module & Responsive Status
- **F14:** `DownloadSettlementCertificate` calls `fileDownloader.downloadAndSave('settlements/$encoded/pdf', ...)` (`settlement_detail_page.dart:126-135`).
- **F13:** All 5 read providers in `settlement_queries.dart:27-74` watch `ledgerRevisionProvider`; `FinalizeSettlementController` and `ReopenSettlementProjectController` bump `DataTopic.projects`, `DataTopic.settlements`, and `ledgerRevisionProvider` (`settlement_mutations.dart:21-30,54`).
- **Responsive & Tests:** `SettlementProjectsView` uses `RecordsMediumLayout.cards`. `SettlementProjectView` and `SettlementDetailView` use `RecordDetailScaffold` / `RecordDetailLayout`. All 3 primary views (`settlement_projects_view_test.dart:115`, `settlement_project_view_test.dart:166`, `settlement_detail_view_test.dart:265`) pass `testLayoutMatrix`.
