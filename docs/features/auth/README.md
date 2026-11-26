# Auth

**React source:** none. The prototype and UX spec have no auth screens, so this is a new design.
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Auth/`
**Flutter:** `lib/features/auth/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-19) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-19) | [03-wiring.md](03-wiring.md) |

## Decisions
Confirmed by the user on 2026-11-05.
- Include a public Create business screen.
- Google sign-in is deferred to its own plan, once the server is configured and a callback package is vetted.
- Signed-out screens use a centered card about 420 wide.
- Sign out covers this device only. Sign out everywhere is not planned.

## Known gaps
- Google sign-in is not ported: the API's redirect flow returns tokens in a URL fragment or a browser tab, which
  cannot work on native platforms without a server-side code exchange (see [02-logic.md](02-logic.md)).
- No live API sign-in has been run yet.
- Backend gaps that affect this feature are listed in [01-ui.md](01-ui.md).
