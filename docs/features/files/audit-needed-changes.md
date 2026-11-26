# Files: Needed Changes

**Module:** `lib/features/files/`, `test/features/files/`, `docs/features/files/`

## 1. Adoption & Wiring Gaps
1. **Connect attachment links across modules to `/files/:fileId` (`AppRoutes.fileViewerName`):**
   - `materials` (`CaptureDetailView:169-184`), `bills` (`BillDetailView:205-228`), `fleet` (`_EntryTile` when `attachmentId != null`), and `equipment` (`ExpenseDetailView` when `attachmentId != null`) currently show attachment names/IDs as plain text or omit them. Route them to `/files/:fileId` (with `ReturnContext`) or F14 launcher/download.
   - `projects` (`project_workspace_page.dart:320`) currently calls `openProjectLink` directly instead of routing through `FileViewerPage` (decide whether to keep direct launch or unify on `FileViewerPage`).
2. **`SaveSharedFile` has no route or UI (`save_shared_file.dart`, `file_controllers.dart:49-52`):**
   - Decide whether `/shared/:token` needs an in-app route/screen or remains handled by external browser launch from `reports`.
3. **Deduplicate `ApiLinkResolver`:**
   - Consolidate `ApiLinkResolver` (`features/files`), `resolveApiLink` (`features/reports`), and `ProjectLinks.resolve` (`features/projects`) into a shared core helper.

## 2. Responsive & Test Gaps
- Add full `testLayoutMatrix` coverage in `test/features/files/presentation/files_presentation_test.dart` for `FileViewerView` (loading, data, error, and action-failure states across `320`, `800`, `1280`, `1.0`/`2.0` text scale, light/dark).

## 3. Stale Documentation & Open Questions
- Update `docs/features/files/README.md:11-12,19`, `02-logic.md:3,107`, and `03-wiring.md:3,72,76`: remove outdated claims that `AppRoutes.fileViewer` is not registered yet (`routes.dart:39-40` and `app_router.dart:87-91` already mount it).
- **Open Question A4:** Confirm whether server-relative `/api/v1/files/{id}?token=` and `/shared/{token}` links always share the `API_BASE_URL` host.
