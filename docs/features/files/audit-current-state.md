# Files: Current State Audit

**Module:** `lib/features/files/` (16 non-generated `.dart` files) · `test/features/files/` (4 `.dart` files)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Files/AttachmentService.cs`, `ReportsController.cs` (`FilesController`, `SharedController`, `endpoints.md` §6.7)
**Foundation dependency:** `lib/core/files/` (F14)

## 1. What Currently Exists

### Routes & Entry Points
- `routes.dart:39-40` (`AppRoutes.fileViewer = '/files/:fileId'`) mounted in `app_router.dart:87-91` via `filesRoutes(...)`.
- **Entry point status:** **Orphaned** — no other module in `lib/features/` currently navigates to `AppRoutes.fileViewerName` (`/files/:fileId`).

### Architecture Layers
- **Domain:** `FileInfo`, `FilesRepository`, 4 use cases (`GetFileInfo`, `OpenFile`, `SaveFile`, `SaveSharedFile`).
- **Data:** `FilesRemoteDataSource` (`GET /files/{fileId}/info`), `ApiLinkResolver` (resolves server-relative URLs against `AppConfig.apiBaseUrl`), `FileInfoModel`, `FilesRepositoryImpl` (uses F14 `FileSaver` and `ExternalLinkLauncher`).
- **Presentation:** `FileViewerPage`, `FileViewerView`, `file_controllers.dart`, `file_labels.dart` (delegates Open to browser/OS viewer and Download to `FileSaver`; no in-app image/PDF renderer).

### Responsive & Test Coverage
- `test/features/files/presentation/files_presentation_test.dart:203-209` runs a single `320x800` at `2.0x` scale light-mode test on `FileViewerPage`; **no `testLayoutMatrix`** (`800`, `1280`, dark mode, error state).
