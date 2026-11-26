# Business settings: UI and Wiring

**Status:** In progress (built; scoped verify passed 2026-11-21; route registration, whole-project verify and live API check pending)
**Started:** 2026-11-21

No prototype screen exists, so the View is built from the shared kit with its wiring (UI stage folded in).

## 1. Plan

### Goal
Any member can view the business settings. The Owner edits them and manages members; an Administrator sees members
read-only; Site Supervisors and Viewers see the settings only.

### Screen binding
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `BusinessSettingsView` | proposed `/account/settings` (top level beside the account routes, outside the four destinations; reached from the account menu) | `BusinessSettingsController`, `BusinessMembersController` | `GetBusinessSettings`, `GetBusinessMembers` | members loaded only for Owner and Admin; edit actions only for Owner |
| `BusinessSettingsForm` (dialog) | same | `BusinessSettingsEditor` | `UpdateBusinessSettings` | Owner |
| `AddMemberForm` (dialog) | same | `MemberEditor.add` | `AddBusinessMember` | Owner |
| `EditMemberForm` (dialog) | same | `MemberEditor.change` | `UpdateBusinessMember` | Owner |

### Actions
| Callback | Controller method | Success | Failure |
|---|---|---|---|
| `onEditSettings` | opens the settings dialog | | |
| settings `onSubmit` | `BusinessSettingsEditor.save` | dialog closes, snackbar, settings reload | callout + server field errors on the matching inputs; input kept |
| `onAddMember` / add `onSubmit` | `MemberEditor.add` | dialog closes, "<name> added.", members reload | callout; `DUPLICATE_RECORD` message shown; input kept |
| `onEditMember` / edit `onSubmit` | `MemberEditor.change` | dialog closes, "<name> updated.", members reload | last-owner business rule message shown; choices kept |
| `onRetrySettings`, `onRetryMembers` | invalidate the read controller | reload | |

### Invalidation
| Action | Providers to invalidate | Why |
|---|---|---|
| Save settings | `businessSettingsControllerProvider` | the page shows them |
| Add or change member | `businessMembersControllerProvider` | the list shows them |

No other feature shows these settings today, so no cross-feature signal is bumped. Payroll reads them on the server
at generation time.

## 2. Review
**Reviewed by:** Claude on 2026-11-21.

| Finding | Severity | Resolution |
|---|---|---|
| Showing a snackbar after popping the dialog uses a disposed context | Medium | Snackbar first, then pop |
| A widget-returning helper method in the form (`code-style.md`) | Low | Fields are a private `_SettingField` widget class |
| Blank phone would send `""` instead of null | Low | Forms and request models turn blank optional text into null |
| Payroll impact of the three rule values | Medium | Warning callout above those fields in the form; note under the read-only section |

### Review findings, follow-up pass (2026-11-21)
| Finding | Severity | Verified? | Resolution |
|---|---|---|---|
| Edit-member form starts the "Active member" switch from `MemberDto.isActive`, which the server builds as `m.IsActive && m.User.IsActive` (`BusinessService.cs` lines 133 and 181), while `UpdateMemberRequest.IsActive` (line 47, a required `bool`) sets the membership flag alone (line 178). A role-only save of a member whose user account is disabled would send `isActive: false` and deactivate the membership as well | Medium | Confirmed against `BusinessService.cs` and the old `edit_member_form.dart` (`_isActive = widget.member.isActive`, always sent) | The request field is required, so "only send isActive when the switch moved" is not possible. For a member shown as inactive, the form now shows a warning ("The account or the membership may be disabled ...") and makes the Owner choose Active or Inactive. Save stays disabled until a choice is made, so a role-only edit can no longer send `false` by accident. Active members (both flags true) keep the switch, since sending `true` changes nothing. The DTO ambiguity is an open question (below). Tests: `test/features/business_settings/presentation/widgets/edit_member_form_test.dart` |
| (found while testing the above) The role dropdown overflowed by 180 px at 320 px wide and 2x text, in both member forms | Low | Confirmed: reproduced with an active member before the inactive-state change | `member_role_field.dart`: `isExpanded: true` and ellipsis on item labels |

Open question (not invented): `MemberDto` cannot tell "membership inactive" apart from "user account
disabled", and no endpoint reactivates a user account. Should the API return both flags (for example
`membershipActive` and `userActive`)? Until it does, the Flutter form asks instead of guessing.

### Approval
Approved by user on 2026-11-19 (direct answer): decision 4 (see [02-logic.md](02-logic.md)).

## 3. Execution

### Changes
- `lib/features/business_settings/presentation/business_settings_routes.dart`, `business_settings_labels.dart`
- `presentation/providers/business_settings_controllers.dart`
- `presentation/pages/business_settings_page.dart`, `business_settings_dialogs.dart`
- `presentation/widgets/business_settings_view.dart`, `settings_section.dart`, `members_section.dart`,
  `business_settings_form.dart`, `add_member_form.dart`, `edit_member_form.dart`, `member_role_field.dart`,
  `form_actions.dart`
- Tests: `test/features/business_settings/presentation/business_settings_presentation_test.dart` (controllers loading
  to data and to error, save invalidates and reloads, failed save keeps the failure, member change reloads members;
  page per role (Owner, Administrator, Viewer with no members request), load failure retry, server field error shown
  with input kept, add member end to end, 320 px at 2x text).

- Follow-up pass (2026-11-21): `edit_member_form.dart` (explicit choice for inactive members, private
  `_InactiveMemberChoice` widget), `member_role_field.dart` (`isExpanded`), new test
  `test/features/business_settings/presentation/widgets/edit_member_form_test.dart` (active member role-only edit
  keeps `isActive: true`; inactive member shows the warning and no preset state; role-only edit of an inactive
  member cannot be saved and submits nothing; the chosen Active or Inactive value is sent; 320 px at 2x text).

### Deviations from plan
- Member forms were split into one public widget per file (`add_member_form.dart`, `edit_member_form.dart`, with
  shared `member_role_field.dart` and `form_actions.dart`).

### Verification
Scoped verify step run 2026-11-21 (other features were being built at the same time, so whole-project
`flutter analyze` / `flutter test` were not run here).

Fix made during verify (2026-11-21): `assignableRoles` given an explicit `<UserRole>` type (`specify_nonobvious_property_types`).

| Check | Result |
|---|---|
| Codegen | `C:\flutter\bin\dart.bat run build_runner build --force-jit`: `Built with build_runner/jit in 26s; wrote 2 outputs.` |
| Format | `dart format` on the three feature lib and test dirs: `Formatted 93 files (0 changed)` |
| `flutter analyze lib/features/business_settings test/features/business_settings` | `No issues found!` (the first run reported 6 infos across audit and business_settings; fixed as above) |
| Architecture boundaries | `check_boundaries.ps1`: `PASS: no import-boundary violations.`, exit code 0 |
| Grep checks | No `/data/` imports in pages or widgets; no `dart:io`, `print(`, `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` in the feature |
| `flutter test test/features/business_settings` | `+51: All tests passed!` (all three features together: `+119: All tests passed!`) |
| Whole-project analyze and test | Not run in this step |
| Live API | Not checked against a live API |
| Route registration | Not done: the route is not yet registered in `lib/app` (outside this step's files) |
| iOS and macOS | Not verified: cannot build on Windows |

#### Re-verify after the follow-up pass (2026-11-21, scoped)
| Check | Result |
|---|---|
| Codegen | Not run: no `@riverpod`, `@freezed` or `@JsonSerializable` declaration changed in this pass |
| Format | `dart format lib/features/business_settings test/features/business_settings`: `Formatted 44 files (0 changed)` |
| `flutter analyze` on the audit, files and business_settings lib and test dirs | `No issues found! (ran in 4.5s)` |
| `flutter test test/features/business_settings test/features/audit test/features/files` | First run: `+124 -1: Some tests failed.` (the new 320 px test: `A RenderFlex overflowed by 180 pixels on the right.`, the role dropdown). After the dropdown fix: `+125: All tests passed!` |
| Whole-project analyze and test, live API | Not run in this pass |

### Follow-ups
- API question: expose membership-active and user-active separately in `MemberDto` (see Review, follow-up pass).
- Integration: register the route; add "Business settings" to the account menu for every member.
- Decide the session behaviour after an Owner changes their own role (open question).
