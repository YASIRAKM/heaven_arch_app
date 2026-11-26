# F9 Theme

**Status:** Verified
**Started:** 2026-11-05

## 1. Plan
Approved plan: WorkLedger `ColorScheme`s, `AppTokens`, fonts, icons and component themes, replacing the indigo seed.
Sources: `../workledger-operations/src/styles/tokens.css`, `app.css`, `dialogs.css`, `pages.css`; UX spec section 2;
`.claude/skills/port-react-ui/references/design-tokens.md`.

## 2. Review
**Reviewed by:** Claude and an independent subagent on 2026-11-05.

| Finding | Severity | Resolution |
|---|---|---|
| `secondary`, `onSecondary`, `onError` unspecified | Medium | Set explicitly |
| White on dark danger is 2.64:1 | Medium | `onDanger` is `#10201E` in dark |
| Dialogs default to the raised token | Low | Explicit `surface` in `dialogTheme` |
| Adaptive density shrinks desktop buttons | Medium | `VisualDensity.standard` |
| Long errors truncate to one line | Medium | `errorMaxLines: 3` |
| `--text-muted` fails AA (3.05:1 on white) | Medium | Decorative use only |

### Approval
**Approved by:** yasir on 2026-11-05, plan approval covering F9, F10 and Auth UI.

## 3. Execution

### Changes
- `lib/app/theme/`: `app_colors.dart` (enum of light and dark tokens), `app_tokens.dart` (new), `app_layout.dart` (new),
  `app_typography.dart`, `app_theme.dart`.
- `assets/fonts/`: 11 static TTFs and three OFL files. `pubspec.yaml`: fonts, `lucide_icons_flutter: 4.0.1`.
- `test/app/theme/app_theme_test.dart` (new), `test/helpers/layout_matrix.dart` (new), `test/helpers/pump_app.dart`.

### Deviations from plan
1. **Third font, approved by the user.** DM Sans has no `tnum` and proportional digits (312 to 684 units), so
   `tabularFigures()` does nothing on it. The prototype has the same hidden defect. Amounts use Inter through
   `AppTypography.amount`. Inter was chosen because it has `₹`, its `tnum` digits are all 1328 wide, it is OFL, and it
   is already second in the prototype's CSS font stack. Metric values stay Manrope with `tnum`.
2. **Fonts were cut, not downloaded as statics.** `google/fonts` only ships variable files. Static instances were
   made with fontTools: DM Sans and Inter at `opsz` 14, Inter subset to Latin, currency and dash glyphs.
3. **Tap target left to the platform default.** `materialTapTargetSize` is padded (48) on mobile and shrink-wrapped
   on desktop, which meets the touch rule without spacing out desktop layouts. The plan said padded everywhere.
4. **`AppColors` is an enum,** as the `use_enums` lint requires.

### Intentional differences from the prototype
- Text below 11px raised to 11px. Meaningful muted text uses `onSurfaceVariant`.
- Page title 24/26/28 and metric value 18/20/22 per screen class, replacing CSS `clamp()`.
- CSS weight 750 maps to `w700`, and 650 maps to `w600`.

### Verification
| Check | Result |
|---|---|
| Format | Pass, 0 files changed |
| `flutter analyze` | Pass, `No issues found!` |
| Architecture boundaries | Pass, no violations |
| `flutter test` | Pass, 52 tests |
| `flutter build web` | Pass; 11 fonts in the bundle |
| `flutter build windows` | Pass |
| Android | Not built |
| iOS, macOS, Linux | Not verified: cannot build on Windows |

### Follow-ups
- Side-by-side fidelity check is recorded in `f10-shared-widgets.md`, since the primitives are what show the theme.
- `AppShell` still has the sample Home and Settings destinations until F11.
