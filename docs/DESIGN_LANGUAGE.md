# Design Language

Repetorium ships one UI across Windows, Linux, and (later) macOS. Its visual
language follows Scriptorium's restrained desktop design: quiet surfaces,
compact controls, fine borders, and restrained rounding. The appearance
choices are Light and Dark slate, warm Paper with a faint dot texture, and
deep green Moss. Repetorium keeps its own learning-specific colors and content
hierarchy.

## Principles

- **Platform system font.** The app never hardcodes a typeface. Hierarchy is
  carried by a shared size ramp and weight, with readable larger text reserved
  for lessons and document content.
- **Quiet surfaces.** Cards, dialogs, and the sidebar use neutral tonal steps
  and fine borders rather than heavy shadows or decorative color.
- **Theme-specific accents.** Each appearance uses one accent; surfaces remain
  quiet and semantic colors remain reserved for learning status and feedback.
- **Subtle state feedback.** Hover and pressed states use translucent
  foreground overlays. Keyboard focus remains visibly outlined.
- **Clear action hierarchy.** Primary actions use the theme accent; secondary
  actions use a bordered surface; tertiary actions are quiet text controls
  with accent feedback on hover and press.

## Implementation

The language is implemented in two layers under `src/repetorium/qml`:

- `Theme.qml` (singleton, see `qmldir`) is the reactive theme bus and token
  store. `Theme.mode` is bound from the main window; `Theme.palette` exposes
  the contrast-tested palette from `BrandColors.js`. Tokens cover
  corner radii (`controlRadius` 6, `cardRadius` 8, `dialogRadius` 12), a 4 px
  spacing grid, a compact UI type ramp, motion durations, and overlay helpers
  (`overlay`, `accentOverlay`, `focusRingColor`).
- `Repetorium/` is a custom Qt Quick Controls style (activated with
  `QQuickStyle.setStyle("Repetorium")` in `app.py`). Its templates implement
  the shared control anatomy — rounded buttons and fields, accent-filled
  radio buttons and check boxes, pill switches, segmented tab bars, rounded
  popups and dialogs, inverted-contrast tooltips, thin overlay scroll bars.
  Templates read colors only from the control `palette`, which `Main.qml`
  fills from the active brand palette, so one palette swap re-themes every
  control. Controls without a custom template fall back to Qt's Basic style.
- Buttons use three consistent roles: `highlighted` is primary, the default
  button is secondary, and `flat` is tertiary. `BrandActionButton` exposes the
  same roles through its `variant` property.
- `BrandColors.js` provides all four appearance palettes, chart colors, and
  theme-specific Skill Map state-color roles. State colors come from the active
  theme's own accent and chart colors rather than a universal legend palette;
  each set remains subdued, distinguishable, and contrast-checked. The Skill Map
  shows every skill in a compact,
  topological overview with prerequisite arrows revealed as the user zooms in.
  Its mastery summary, status legend, search, category/domain filters, and
  suggested next skill use the active theme. Selecting a skill applies a
  primary treatment to it, highlights its directly connected skills, and fades
  unrelated skills. Only arrows attached to the selected skill are emphasized;
  curved connectors use arrowheads aligned to their endpoint direction.
  Mastery status remains available in tooltips and the theme-aware legend.
  Searching retains prerequisite context. `mapLegend` supplies the status
  legend surface, text, border, and indicator tokens for every theme.

App-level components (`Card`, `StatCard`, `BrandActionButton`, the sidebar)
compose these primitives; pages should prefer `Theme` tokens over hardcoded
geometry or colors.

## Accessibility

Palette color pairs are contrast-tested (WCAG 4.5:1 for text, 3:1 for
borders and indicators) in all four themes by `tests/test_ui_regressions.py`.
Keep new colors inside `BrandColors.js` so they are covered by those tests.
