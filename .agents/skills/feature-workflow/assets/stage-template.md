# <Feature>: <UI | Logic | Wiring>

**Status:** Draft
**Started:** YYYY-MM-DD

## 1. Plan

### Goal
What the user can do when this stage is finished, in one or two sentences.

### Sources
Every file, spec section and endpoint this stage is based on, with its path.

### Scope
- In scope:
- Out of scope:

### Design
UI: screens, routes, shared widgets used or added, states, behavior per screen size.
Logic: entities, enums, repository methods, use cases, endpoints, permissions, idempotent writes, previews.
Wiring: controllers, Page to View bindings, invalidation map, failure handling, role rules.

### Files
Files to add or change, grouped by layer.

### Tests
Which tests prove this stage works.

### Dependencies
Packages or foundation items needed, with the reason.

### Risks and open questions
Unspecified business rules and decisions needed from the user. Write "None" only after looking.

## 2. Review

**Reviewed by:** <Antigravity / subagent> on YYYY-MM-DD

### Checklist
Common:
- [ ] Every source was re-read, not assumed
- [ ] Nothing in scope is missing from the sources, and nothing is invented
- [ ] Unspecified rules are questions, not guesses
- [ ] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [ ] Works on compact, medium and expanded, and on web
- [ ] Test plan covers every required kind in `testing.md`

UI:
- [ ] No demo data, demo copy or role switcher
- [ ] Loading, empty, error and data states defined for each View
- [ ] Light and dark use tokens only
- [ ] Accessibility and keyboard behavior covered
- [ ] Differences between the prototype and the UX spec are resolved

Logic:
- [ ] Types match `openapi.json` and a real payload in `api-examples.json`
- [ ] Money, quantity and rate use `Decimal`
- [ ] No server-owned rule is reimplemented
- [ ] Each error code the endpoints can return is handled
- [ ] Idempotent writes identified from `endpoints.md`
- [ ] Any ported calculator has C#-generated parity values

Wiring:
- [ ] Every View callback maps to a controller action
- [ ] Invalidation map covers every affected screen
- [ ] Each failure type has a defined UI outcome
- [ ] Role rules match the endpoint `Access` column
- [ ] Deep links and web refresh work

### Findings
| Finding | Severity | Resolution |
|---|---|---|

### Approval
**Approved by:** <name> on YYYY-MM-DD, or **Pre-approved:** <the user's words>

## 3. Execution

### Changes
Files added or changed, grouped by layer.

### Deviations from plan
What changed and why. Write "None" if nothing did.

### Verification
| Check | Result |
|---|---|
| Format | |
| `flutter analyze` | |
| Architecture boundaries | |
| `flutter test` | |
| `flutter build web` | |
| `flutter build windows` | |
| iOS and macOS | Not verified: cannot build on Windows |

### Follow-ups
Known gaps and work left for later.
