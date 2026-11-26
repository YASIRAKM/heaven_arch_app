# Quotations: Needed Changes

**Module:** `lib/features/quotations/`, `test/features/quotations/`, `docs/features/quotations/`

## 1. Responsive & Layout Fixes
1. **Fix `QuotationPhasesCard._LineRow` crowding on narrower `medium` widths (`600–650px`) (`quotation_phases_card.dart:23,130-156`):**
   - `wide` is `context.screenSizeClass != ScreenSize.compact` (`>=600`), and the horizontal `Row` allocates `150 + 150 + 110 + 36 = 446px` fixed widths beside `Expanded(description)`. On a `600px` tablet with the compact rail + card padding, `Expanded(description)` shrinks to ~0–48px (and `testLayoutMatrix` only tested `800px`, missing `600px`). Switch `wide` to `LayoutBuilder` width threshold (e.g. `>= 560px` available card width) rather than `ScreenSize != compact`.
2. **Add `testLayoutMatrix` to `QuotationBuilderDialog` (`quotation_builder_dialog_test.dart:80`):**
   - Currently tests only `360x900` and `1280x900` at `1.0` scale in light mode; add full `testLayoutMatrix` coverage (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset).

## 2. Caching, Picker & UX Fixes
1. **Watch `ledgerRevisionProvider` & `DataTopic` in `quotation_queries.dart:25-53`:**
   - `quotationProject(projectId)` (`:52`), `quotationProjectOptions` (`:42`), `projectQuotations`, and `quotationDetail` do not watch `ledgerRevisionProvider`, `DataTopic.projects`, or `DataTopic.clients`/`clientNames`, so closing/reopening a project or creating/renaming a project/client leaves the kept-alive Money → Quotations branch stale.
2. **Project picker >200 search fallback & project name resolution (`quotation_queries.dart:20`, `quotations_list_page.dart:100-112`):**
   - `QuotationProjectPicker` warns when `totalCount > 200` (`quotation_project_picker.dart:129-136`) but needs server-side search in the picker to reach projects past 200.
   - `QuotationsListPage._create` resolves `projectName` from `quotationProjectOptionsProvider` (first 200) instead of `quotationProjectProvider(projectId)`, falling back to `'Selected project'` on deep-linked projects past 200.
3. **Surface template loading/error in `showQuotationBuilder` (`quotation_dialogs.dart:57-59`):**
   - `ref.watch(quotationTemplatesProvider).value ?? const []` silently hides template fetch loading/errors; show loading/retry state or inline notice.
4. **Support `?action=create` handoff from `ProjectWorkspacePage`:**
   - Allow `Add quotation` in Project Workspace to open the quotation builder directly (matching `Advances`' `?action=record` pattern) once `quotationProjectProvider` confirms the project is not closed.

## 3. Stale Documentation & Open Questions
- Remove historical pre-F5 sign-in-guard note in `docs/features/quotations/README.md:52-53` (or keep clearly marked closed).
- **Open API/Product Questions:** Cross-project `GET /quotations` endpoint; approver name on `QuotationDto` (currently `approvedByUserId` GUID only); `"Approved this month"` vs `"Approved in force"`; approval thresholds (UX §8); `"Return for correction"` endpoint vs `Reject` + `Revise`; phase archive persistence field.
