# Business Settings: Current State Audit

**Module:** `lib/features/business_settings/` (31 non-generated `.dart` files) · `test/features/business_settings/` (5 `.dart` files)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/BusinessSettings/BusinessService.cs`, `BusinessController.cs` (`endpoints.md` §6.1)
**UX source:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` line 464 (no prototype screen)

## 1. What Currently Exists

### Routes & Entry Points
- `routes.dart:35-36` (`AppRoutes.businessSettings = '/account/settings'`) mounted in `app_router.dart:82-85` via `businessSettingsRoutes(...)`.
- Entry point: `AccountMenuButton` (`account_menu_button.dart:85`) → `AccountMenu` (`account_menu.dart:62-67`), visible to all signed-in members.

### Architecture Layers
- **Domain:** `BusinessSettings`, `BusinessSettingsDraft`, `BusinessMember`, `NewMember`, `MemberUpdate`, `WeekDay`, `BusinessSettingsRules`, `BusinessSettingsRepository`, 5 use cases (`get_business_settings`, `update_business_settings`, `get_business_members`, `add_business_member`, `update_business_member`).
- **Data:** `BusinessSettingsRemoteDataSource` (`GET/PUT /business`, `GET/POST /business/members`, `PUT /business/members/{userId}`), `BusinessSettingsRepositoryImpl`, 3 model files.
- **Presentation:** `BusinessSettingsPage`, `BusinessSettingsView`, `SettingsSection`, `MembersSection`, `BusinessSettingsForm`, `AddMemberForm`, `EditMemberForm`, `MemberRoleField`, `FormActions`, `business_settings_dialogs.dart` (custom `_DialogFrame`), controllers (`BusinessSettingsController`, `BusinessMembersController`, mutation controllers).

### Responsive & Test Coverage
- Page uses constrained/scrollable sections; `EditMemberForm` and `BusinessSettingsPage` each have one `320x800`/`320x900` at `2.0x` text scale light-mode test (`business_settings_presentation_test.dart:254-260`, `edit_member_form_test.dart:125-136`).
- **Missing:** Full `testLayoutMatrix` coverage (`800`, `1280`, dark mode, open keyboard), and `AddMemberForm`/`BusinessSettingsForm` layout matrix tests.
- **Dialog mobile issue:** `business_settings_dialogs.dart:45-74` uses a custom `_DialogFrame` (`Dialog` + `ConstrainedBox(maxWidth: 560)`) instead of `ModuleDialogFrame`, so dialogs are NOT full-screen with pinned actions on compact mobile (`<600`).
