# Phase 1 visual baseline

Rendered from `test/goldens/phase1_golden_test.dart`. These PNGs are the
reference images the harness compares against.

## Regenerating / comparing

```bash
flutter test test/goldens                   # compare — fails if anything moved
flutter test test/goldens --update-goldens  # accept the current renders
```

When a comparison fails, Flutter writes three files next to the golden:
`<name>_testImage.png` (what rendered now), `<name>_masterImage.png` (the
committed baseline) and `<name>_isolatedDiff.png` (the pixels that changed).
Those three are throwaway — delete them once reviewed.

## The images

| File | Screen | Theme |
|---|---|---|
| `dashboard_light.png` / `dashboard_dark.png` | `DashboardView` | light / dark |
| `add_product_light.png` / `add_product_dark.png` | `AddProductViewBody` in its Scaffold | light / dark |
| `order_light.png` / `order_dark.png` | `OrderViewBody` with two dummy orders | light / dark |

`*_dark.png` renders `AppTheme.dark`, which the app does **not** currently use —
`themeMode` is pinned to `ThemeMode.light` in `main.dart`. They are here to track
the dark scheme as widgets migrate onto it.

### `reference/`

One-off captures from the Phase 1 review, kept because the "before" state cannot
be regenerated once widgets change:

- `order_composite_BEFORE_default_material.png` — the app on Flutter's default
  Material theme, i.e. what it looked like before Phase 1. This is the violet
  baseline: violet spinners, violet Accept/Reject labels, violet-tinted surfaces.
- `order_composite_AFTER_app_theme_light.png` — the same composite on
  `AppTheme.light`.
- `order_composite_AFTER_app_theme_dark.png` — the same on `AppTheme.dark`.

These use a hand-built composite screen rather than the real `OrderViewBody`, so
they are not pixel-comparable with `order_light.png`. They are documentation,
not baselines, and nothing compares against them.

## Known caveats

- **Goldens are machine-specific.** Font rasterisation differs across operating
  systems and Flutter versions. These were generated on Windows with Flutter
  3.44.8. On another machine, or after a Flutter upgrade, expect a whole-image
  diff and re-baseline with `--update-goldens`.
- **Product thumbnails render as spinners.** `CachedNetworkImage` has no network
  in a test, so it stays on its placeholder. That is expected, not a bug.
- **The hard dark outline around cards** is `Card(elevation: 4)`'s shadow drawn
  without blur by the test rasteriser. On a real device it is a soft shadow.
- **`add_product_dark.png` looks broken on purpose.** Seven near-white input
  fields and two white checkboxes on a near-black background: those widgets
  still hardcode light colours. This is the evidence for keeping `themeMode`
  pinned to light until they move onto `AppNeutrals`.
