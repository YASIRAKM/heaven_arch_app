# Quotations: Current State Audit

**Module:** `lib/features/quotations/` · `test/features/quotations/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`quotations`), `src/components/ModulePage.tsx`, `src/components/ModuleExtras.tsx`, `src/components/ProjectWorkspace.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.8, §5 Journey A, §7, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Quotations/`, `QuotationsController.cs`, `ProjectsController.cs`, `QuotationCalculator.cs`

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/quotations/presentation/quotations_routes.dart` mounts `/money/quotations` (`QuotationsListPage`, reading `?projectId=&status=` + `ReturnContext`) and `/money/quotations/:quotationId` (`QuotationDetailPage`).
- Nested under `Money` (`AppModule.quotations`) and linked from `ProjectWorkspacePage`.

### Architecture Layers
- **Domain:** 14 entity/enum/draft/preview files, `QuotationPreviewCalculator` (`quotation_preview_calculator.dart:17-71`, parity-tested against `QuotationCalculator.cs` including `₹2,12,700 + ₹4,43,500 = ₹6,56,200` sample template), 2 repository interfaces, 12 use cases (`search_quotation_projects`, `get_quotation_project`, `get_project_quotations`, `get_quotation`, `get_quotation_templates`, `create_quotation`, `update_quotation`, `submit_quotation`, `approve_quotation`, `reject_quotation`, `revise_quotation`, `download_quotation_pdf`).
- **Data:** `QuotationsRemoteDataSource`, 10 model files, `QuotationsRepositoryImpl`, `QuotationFileRepositoryImpl`.
- **Presentation:** `QuotationsListPage`, `QuotationDetailPage`, `quotation_dialogs.dart`; 8 widgets (including `QuotationBuilderDialog`, `QuotationProjectPicker`, `QuotationPhasesCard`, `QuotationRevisionHistoryCard`); 6 provider files.

### F13 / F14 / Cross-Module & Responsive Status
- **F14:** `DownloadQuotationPdf` uses `fileDownloader.downloadAndSave` (`quotations/$encoded/pdf`), handling both native file save and web browser download feedback (`quotation_detail_page.dart:180-205`).
- **F13:** `QuotationMutationController._run` bumps `ledgerRevisionProvider` on `approve` and `revise` (`quotation_mutation_controller.dart:133-136`).
- **Cross-module & search:** `QuotationDetailPage.onOpenProject` navigates to `projectWorkspaceTabName` (`tab: 'quotations'`) with `returnTo`. `QuotationsListPage` watches `globalSearchControllerProvider` (`:45`).
- **Responsive & Tests:** `QuotationsListView` uses `mediumLayout: RecordsMediumLayout.table` (`quotations_list_view.dart:126`). `QuotationPhasesCard._LineRow` switches `<600` vs `>=600`; `QuotationBuilderDialog` stacks dates `<560` and lines `<720`. `quotations_list_view_test.dart:203` and `quotation_detail_view_test.dart:178` run `testLayoutMatrix`, while `quotation_builder_dialog_test.dart:80` only tests `360x900` & `1280x900` light 1.0x.
