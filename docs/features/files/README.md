# Files and shared links

**React source:** none (no file viewer in the prototype).
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Files/AttachmentService.cs`,
`src/HeavenArchitecture.Api/Controllers/ReportsController.cs` (`FilesController`, `SharedController`)
**Flutter:** `lib/features/files/` (uses the F14 core services in `lib/core/files/`)

| Stage | Status | Doc |
|---|---|---|
| UI | Folded into Wiring (no prototype screen to port) | [03-wiring.md](03-wiring.md) |
| Logic | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [02-logic.md](02-logic.md) |
| Wiring | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-19, user decision 3 (direct answer): six-platform file packages behind core interfaces (F14).
- 2026-11-19, user decision 4 (direct answer): build the missing Files/Shared API.

## Known gaps
- Route not registered yet (integration step).
- `SaveSharedFile` has no screen of its own: the app has no `/shared/{token}` route; share links are opened in the
  browser by the reports feature today.
- Files are opened outside the app (browser or platform viewer); there is no in-app PDF or image renderer.
