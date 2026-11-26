# Materials & Bills: Needed Changes

**Module:** `lib/features/materials/`, `test/features/materials/`, `docs/features/materials/`

## 1. Functional, F14 & Wiring Gaps
1. **Open/preview capture source files via F14 (`capture_detail_view.dart:169-184`):**
   - `CaptureDetailView` lists `file.contentType` and `file.originalFileName` as plain `DetailField` text only. Wire tap/action to `AppRoutes.fileViewerName` (`/files/:fileId`) or `ExternalLinkLauncher`.
2. **Voice capture audio upload missing in UI (`voice_capture_dialog.dart:28-182`):**
   - `.NET` `POST /captures/voice` (`CaptureContracts.cs:58`) and `CaptureRemoteDataSourceImpl.createVoice` (`capture_remote_data_source.dart:84-109`) already support `Audio` file upload alongside/instead of `Transcript`, but `VoiceCaptureDialog` only exposes a required text `Transcript` field with no `FilePickerService` audio picker.
3. **Expense captures cannot be created, reviewed, or confirmed (`capture_action_rules.dart:25-28,42-55`):**
   - `.NET` `CaptureService.cs:178-192` and `ConfirmCaptureRequest` support `CaptureTarget.Expense` (`CashAccountId`, `PaidFromCashAccount`), while Flutter hardcodes `CaptureTarget.materialBill` in capture dialogs and blocks review/confirm for `Expense` captures (`materials/README.md:37-38`).
4. **Project handoff `?projectId=` behavior (`bill_editor_host.dart:140-141`, `bill_editor_header_fields.dart:205-232`):**
   - UX §2 & §4.5 state project-launched forms keep client/project read-only; `BillEditorHost` preselects `initialProjectId` without locking it, and `FileCaptureHost`/`VoiceCaptureHost` ignore `?projectId=`.
5. **>200 lookup limit (`material_lookup_remote_data_source.dart`):**
   - `GetVendorOptions` and `GetProjectOptions` fetch only page 1 (`pageSize: 200`) with no searchable picker.
6. **Filter chips consistency (`materials_list_view.dart:153-158, 196-205`):**
   - Bills filter omits `Voided` (present in `BillsListView`), and Captures filter omits `Processing`.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/materials/` has **0 `testLayoutMatrix` calls**. Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) for `MaterialsListView`, `CaptureDetailView`, `BillEditorDialog`, `FileCaptureDialog`, and `VoiceCaptureDialog`.

## 3. Stale Documentation & Open Questions
- **Sync `docs/features/README.md:64,94-97`:** Still claims Materials phase-2 money actions (post, void posted, returns, capture confirm) are not offered/awaiting approval, even though `04-ledger-actions-and-uploads.md` shipped and verified them on 2026-11-21.
- **Open Product / API Questions:** **B6** (which module confirms `Expense` captures; reviewer assignment; header money totals; locking project on workspace handoff; Supervisor review vs UX §4.9).
