# Business Settings: Needed Changes

**Module:** `lib/features/business_settings/`, `test/features/business_settings/`, `docs/features/business_settings/`

## 1. Responsive & Dialog UX Fixes
1. **Migrate custom `_DialogFrame` to `ModuleDialogFrame` (`business_settings_dialogs.dart:45-74`):**
   - Replace `_DialogFrame` with `ModuleDialogFrame` (and `showRecordFormDialog`) so Add/Edit member dialogs become full-screen with `SafeArea`, pinned Cancel/Save footer above the keyboard on mobile (`compact < 600`), `PopScope(canPop: !busy)` during saves, and `Ctrl+Enter` / `Cmd+Enter` submit shortcuts on desktop/web.
2. **Add full `testLayoutMatrix` coverage:**
   - Add `testLayoutMatrix` tests in `test/features/business_settings/presentation/` covering `BusinessSettingsView`, `BusinessSettingsForm`, `AddMemberForm`, and `EditMemberForm` across `320`, `800`, `1280`, `1.0`/`2.0` text scale, light/dark, and `300px` keyboard inset.

## 2. Form Validation & UX Fixes
1. **`BusinessSettingsForm` (`business_settings_form.dart:116-277`):**
   - Clear `widget.fieldErrors[field]` when the user edits that field (adopt `ServerFieldErrors` pattern used in `RecordFormDialog`).
   - Wire inline validation checks from `BusinessSettingsRules.checkSettings` (`name`, 3-letter `currency`, `timeZoneId`, `quotationNumberPrefix`, `settlementNumberPrefix`, `email`) instead of validating only `weekStartsOn` and decimal parsing client-side.
2. **`AddMemberForm` (`add_member_form.dart:80-121`):**
   - Add inline email format (`BusinessSettingsRules.isEmail`) and max-length validation plus clear-on-edit for `fieldErrors`.

## 3. Stale Documentation
- Update `docs/features/business_settings/README.md:12-13,21`, `02-logic.md:3,128`, and `03-wiring.md:3,103,117`: remove outdated "route and account-menu entry not registered yet" notes (both are already wired in `app_router.dart:82-85` and `account_menu_button.dart:85`).

## 4. Open Product / API Questions
1. **Owner vs Admin authority:** `WorkLedger-Complete-UX-Flow.md` line 464 lists users/settings under Administrator/Contractor, while `BusinessController.cs:24,33,38` enforces `OwnerOnly` on `PUT /business` and member writes (Admin can only `GET /business/members`).
2. **`MemberDto.IsActive` split (`BusinessService.cs:133,178,181`):** `IsActive` combines `m.IsActive && m.User.IsActive`, while `PUT` only modifies `m.IsActive` with no endpoint to toggle `User.IsActive`.
3. **Self-role / self-deactivation session staleness:** Changing own role keeps the old role in `SessionController` until refresh/re-login (`business_settings/README.md:22-23`).
4. **New member password delivery:** `BusinessRequestModels.addMember` (`business_request_models.dart:33`) sends `password: null`, relying on `IEmailSender` (only logged in dev).
