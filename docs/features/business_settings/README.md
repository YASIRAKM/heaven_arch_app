# Business settings

**React source:** none (the prototype has no settings screen; UX spec line 464 lists "business setup ...
users/settings" under Administrator/Contractor).
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/BusinessSettings/BusinessService.cs`,
`src/HeavenArchitecture.Api/Controllers/BusinessController.cs`
**Flutter:** `lib/features/business_settings/`

| Stage | Status | Doc |
|---|---|---|
| UI | Folded into Wiring (no prototype screen to port) | [03-wiring.md](03-wiring.md) |
| Logic | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [02-logic.md](02-logic.md) |
| Wiring | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-19, user decision 4 (direct answer): build the missing BusinessSettings API.
- The API, not the UX spec, decides who edits: `PUT /business` and member writes are Owner only
  (`endpoints.md` §6.1). The spec's "Administrator manages users/settings" is recorded as an open question.

## Known gaps
- Route and account-menu entry not registered yet (integration step).
- After an Owner changes their own role, the signed-in session keeps the old role until the next token refresh or
  sign-in.
- `MemberDto.isActive` combines the membership flag and the user-account flag. The edit form asks the Owner to
  choose the membership state for a member shown as inactive instead of guessing (open question for the API).
