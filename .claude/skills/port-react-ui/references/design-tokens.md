# Design tokens

`../workledger-operations/src/styles/tokens.css` holds the values for light and dark. Read them from
that file: this table maps roles only, so it cannot drift from the source.

The current theme seeds Material from indigo (`AppColors.seed`), which is not the WorkLedger palette.
Build explicit `ColorScheme`s rather than `ColorScheme.fromSeed`.

## ColorScheme roles
| CSS token | ColorScheme role |
|---|---|
| `--accent` | `primary` |
| `--accent-soft` | `primaryContainer` |
| `--accent-ink` | `onPrimaryContainer` |
| `--surface` | `surface` |
| `--surface-raised` | `surfaceContainerHigh` |
| `--text-primary` | `onSurface` |
| `--text-secondary` | `onSurfaceVariant` |
| `--border` | `outlineVariant` |
| `--border-strong` | `outline` |
| `--danger` | `error` |
| `--danger-soft` | `errorContainer` |
| `--canvas` | `ThemeData.scaffoldBackgroundColor` |

`onPrimary` has no token. Pick it by contrast against `--accent` in each theme, and check 4.5:1:
the light accent is dark and the dark accent is light, so the two themes need different values.

## Semantic tokens
Material has no slots for these. Add an `AppTokens extends ThemeExtension<AppTokens>` in
`lib/app/theme/`, with `lerp` and `copyWith`, and a `context.tokens` accessor:

`canvas`, `surfaceSelected`, `textMuted`, `accentStrong`, `success`, `successSoft`, `warning`,
`warningSoft`, `info`, `infoSoft`, plus the shadows `shadowSm` and `shadowMd`.

`--text-muted` is light on white, so check its contrast before using it for essential text.

## Layout
`--sidebar-width` is 246 and `--topbar-height` is 72. Other spacing and radius values live in the CSS
files. Collect repeated ones into constants in `lib/app/theme/` rather than scattering numbers.

## Typography
- Body: DM Sans. Headings, brand and metric values: Manrope.
- Bundle the fonts as assets under `assets/fonts/` with `pubspec.yaml` entries, so they work offline and
  on all six platforms. Both are open source (SIL OFL); keep the license file with them.
- CSS uses weight 750. A static font has no such weight: use `w700` or `w800`, or a variable font with
  `FontVariation`. Record the choice.
- Page title is `clamp(24px, 2vw, 31px)` and metric value `clamp(17px, 1.55vw, 22px)`: define one size
  per screen class. Letter spacing is in em, so multiply by the font size.
- Amounts use `AppTypography.amount` (Inter with `tnum`). DM Sans has no tabular figures, so
  `FontFeature.tabularFigures()` does nothing on it. Metric values stay Manrope with `tnum`.

## Icons
The prototype uses `lucide-react`. Choose one approach during foundation and use it everywhere:
- A Lucide package from pub.dev, after checking six-platform support and Dart compatibility.
- Otherwise Material icons, with a documented mapping.

## Testing
Add a test that compares `AppTokens` and scheme values against expected hex values, for both themes,
so an accidental change fails.
