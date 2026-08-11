# UI & Responsive Audit — `fruit_dashboard`

Read-only audit. No code was modified. Line numbers refer to the tree at commit `5022132`.

---

## 1. Project overview

- **Stack:** Flutter, Dart SDK `^3.8.1`, Flutter `>=3.31.0` (per `pubspec.lock:1090`). State: `flutter_bloc` 9.1.1 (Cubits). DI: `get_it`. Routing: `go_router` 16.1.0. Backend: Firebase (Firestore/Storage) + Supabase + Cloudinary.
- **UI packages present:** `skeletonizer` (used, well), `cached_network_image` (used), `flutter_svg` (used once), `modal_progress_hud_nsn` (used), `image_picker`. **No responsive package** (`flutter_screenutil`, `responsive_framework`) — none is needed, but nothing replaces it either.
- **Structure:** `lib/core/` (utils, widgets, services, repos, helpers) + `lib/feature/{add_product, dashboard, order}/` in a data/domain/presentation split. 67 Dart files.
- **Routes (3):** `/dashboard` → `DashboardView`, `/addProduct` → `AddProductView`, `/orderView` → `OrderView` (`lib/core/helper_function/app_router.dart:7-31`).
- **Shared widgets (4):** `buildAppBar`, `CustomButton`, `CustomTextFormField`, `CustomProgressHud` (`lib/core/widgets/`).
- **Theming: there is none.** `MaterialApp.router` at `lib/main.dart:32-37` passes no `theme:`, no `darkTheme:`, no `themeMode:`. Every `AppBar`, `Card`, `ElevatedButton`, `TextFormField` renders with Flutter's **default Material 3 baseline scheme** (the violet `#6750A4` family), because `useMaterial3` defaults to `true` on this Flutter version and is never set explicitly. There is no `ColorScheme`, no `TextTheme`, no `ThemeExtension`.
- **Palette (`lib/core/utils/app_colors.dart`) — good, and almost entirely unused:**

  | Constant | Value | Where actually referenced |
  |---|---|---|
  | `primaryColor` | `#1F5E3B` | `dashboard_view_body.dart:24,33`; `add_product_view_body.dart:127`; `custom_check_box.dart:26` |
  | `lightPrimaryColor` | `#2D9F5D` | **nowhere** |
  | `secondryColor` | `#F4A91F` | **nowhere** |
  | `lightSecondryColor` | `#F8C76D` | **nowhere** |

  Alongside it, four **off-palette greys are hardcoded** in widgets and never named: `#949D9E`, `#F9FAFA`, `#E6E9E9`, `#DCDEDE`, plus `Color.fromRGBO(158,158,158,1)` and `Colors.grey.shade300`.
- **Text styles:** `lib/core/utils/app_text_styles.dart` defines 15 `TextStyle` constants (`bold11`…`regular26`) — a real scale, referenced in 6 files. It is **not** wired to a `TextTheme`, and `order_item_card.dart` ignores it entirely.

**Headline:** the palette is fine; the problem is that the app never tells Material about it. Two buttons and one checkbox are green; the app bars, the Accept/Reject buttons, the cards, the focus rings and the text selection handles are all default-Material violet.

---

## 2. What is already done well (not to be "fixed")

- **Skeleton loading on the order list** — `order_view.dart:58-67` renders `Skeletonizer` over four `getOrderDummy()` cards. This is the right pattern and better than a spinner. Keep it.
- **The order list is correctly bounded** — `Expanded` → `ListView.builder` inside a `Column` (`order_view_body.dart:18-22`). No unbounded-list mistake here.
- **Nested product list is correctly configured** — `shrinkWrap: true` + `NeverScrollableScrollPhysics` (`order_item_card.dart:222-224`) is the right call inside a card.
- **The add-product form handles the keyboard correctly today** — `SingleChildScrollView` (`add_product_view_body.dart:37`) plus Scaffold's default `resizeToAvoidBottomInset: true` means fields scroll clear of the keyboard. No fix needed.
- **`AutovalidateMode` is handled properly** — disabled until first failed submit, then `always` (`add_product_view_body.dart:28, 156-157`).
- **The checkbox already animates** — `AnimatedContainer`, 100ms (`custom_check_box.dart:21-24`).
- **Padding is symmetric everywhere in live code** — the codebase is accidentally RTL-clean except for one line. Genuinely good starting position.
- **`ShippingAddressEntity.toString()` is overridden** (`shipping_address_entity.dart:19-22`), so the address line renders real text, not `Instance of`.

---

## 3. Findings

Severity: **P1** = visibly broken / fails at realistic input · **P2** = clearly wrong but survivable · **P3** = polish.

### 3.1 Theming & consistency

| Issue | File:line | Category | Sev | Effort |
|---|---|---|---|---|
| No `ThemeData` at all; app renders in default M3 violet, palette never reaches Material | `main.dart:32-37` | Consistency | **P1** | S |
| No `darkTheme` / `themeMode` — app is permanently light even on a dark-mode device | `main.dart:32-37` | Polish | **P1** | M |
| `TextStyles` never bound to a `TextTheme`; every style applied by hand | `app_text_styles.dart` (whole file) | Consistency | P2 | M |
| Entire card written with inline `TextStyle(fontSize:)` — 8 occurrences, `TextStyles` not imported for them | `order_item_card.dart:159,185,195,202,206,213,220,245` | Consistency | P2 | S |
| Status chip colours are raw `Colors.orange/green/blue/red`, off-palette | `order_item_card.dart:172-180` | Consistency | **P1** | S |
| `Colors.green` for line-item price, off-palette | `order_item_card.dart:247` | Consistency | P2 | S |
| `Colors.grey` for two metadata lines | `order_item_card.dart:195,213` | Consistency | P2 | S |
| Hardcoded `#949D9E` hint, `#F9FAFA` fill, `#E6E9E9` border | `custom_text_form_field.dart:36,39,50` | Consistency | P2 | S |
| Hardcoded `#DCDEDE` border, `Colors.white` fill | `custom_check_box.dart:26,30` | Consistency | P2 | S |
| Hardcoded `#949D9E` label — duplicated in two files | `is_feautred_check_box.dart:37`, `is_organic_check_box.dart:37` | Consistency | P2 | S |
| `Color.fromRGBO(158,158,158,1)` border + `Colors.grey.shade300` avatar | `image_field.dart:143,162` | Consistency | P2 | S |
| `Colors.white` label baked into the button regardless of `color` | `custom_button.dart:31` | Consistency | P2 | S |
| Border radius scale is `4 / 8 / 16` + M3 card default `12` — four values, no rule | `custom_text_form_field.dart:49`, `custom_check_box.dart:32`, `order_item_card.dart:181`, `custom_button.dart:24`, `image_field.dart:145` | Consistency | P2 | S |
| `elevation: 4` is the only elevation in the app; nothing else has a defined surface role | `order_item_card.dart:146` | Consistency | P3 | S |
| Two `Assets` classes; `lib/core/utils/app_images.dart` declares 25 constants but only `icon_true.svg` exists on disk | `core/utils/app_images.dart` vs `utils/app_images.dart` | Consistency | P3 | S |
| 130 lines of commented-out dead UI | `order_item_card.dart:9-136`, `image_field.dart:1-95`, `add_product_view_body.dart:164-204` | Consistency | P3 | S |

**Spacing — distinct values found in live code:** `2, 4, 8, 14, 16, 20, 24, 25, 30, 54, 180`.
Only `16` is centralised (`kHorizintalPadding` / `kVerticalPadding`, `constants.dart:1-2`) — and `kVerticalPadding` is **never used**. The `14`, `20`, `25`, `30` values are one-offs.
**Proposed scale, derived from what's already there (nothing new invented):** `xs 4 · sm 8 · md 16 · lg 24 · xl 32`. Remap: `14 → 16`, `20 → 16`, `25 → 24`, `30 → 32`, `2 → 4`.
Occurrences to remap: `add_product_view_body.dart:104,111,118,125,206`, `filter_section.dart:14`, `image_field.dart:158`, `custom_check_box.dart:37`.

### 3.2 Duplicated widgets to unify

| Issue | File:line | Category | Sev | Effort |
|---|---|---|---|---|
| `IsFeautredCheckBox` and `IsOrganicCheckBox` are **line-for-line identical** except the private bool's name (`isFeature` vs `isOrganic`) | `is_feautred_check_box.dart:1-67` ≡ `is_organic_check_box.dart:1-66` | Consistency | P2 | S |
| Three `ElevatedButton`s built inline, unstyled, while `CustomButton` exists — two button systems in one screen | `order_action_buton.dart:19,31,40` vs `custom_button.dart` | Consistency | P2 | M |
| `CustomButton` is a `Container` + `TextButton`, so the ripple (M3 `StadiumBorder`) does not match the container's 16px radius | `custom_button.dart:17-33` | Polish | P2 | S |
| Status chip is an ad-hoc `Container` + `BoxDecoration`; no shared badge widget | `order_item_card.dart:166-187` | Consistency | P3 | S |
| `showError` in the form duplicates the shared `showBar` helper | `add_product_view_body.dart:214-218` vs `build_error_bar.dart:3` | Consistency | P3 | S |
| `buildAppBar` is a bare `AppBar(title: Text(...))` — a function, not a widget, and carries no styling | `build_app_bar.dart:3` | Consistency | P3 | S |

### 3.3 States, feedback, motion

| Issue | File:line | Category | Sev | Effort |
|---|---|---|---|---|
| **No empty state.** Zero orders → `ListView.builder` with `itemCount: 0` → a blank white screen with a "Filtter" header | `order_items_list.dart:11-18`, `order_view_body.dart:18-22` | Polish | **P1** | S |
| **Error state is bare** — unstyled `Center(child: Text(errMessage))`, no icon, no Retry | `order_view.dart:56` | Polish | **P1** | S |
| Filter is decorative — `GestureDetector(onTap: (){})`, empty body, no ripple, looks tappable | `filter_section.dart:9-10` | Polish | **P1** | M |
| Card has no press feedback at all — `Card` with no `InkWell`, nothing is tappable | `order_item_card.dart:145` | Polish | P2 | S |
| Image placeholder is a bare `CircularProgressIndicator` in a 24×24 box while the rest of the app uses skeletons | `order_item_card.dart:231-234` | Polish | P2 | S |
| Image error state is a naked `Icon(Icons.error)`, unsized, uncoloured | `order_item_card.dart:236-237` | Polish | P2 | S |
| Order status changes with no transition — list is refetched and hard-swaps | `update_order_builder.dart:21-24` | Polish | P3 | M |
| For delivered/rejected/cancelled orders all three action buttons are invisible, leaving a `SizedBox(height:16)` + empty `Row` of dead space at every card's bottom | `order_action_buton.dart:17-49`, `order_item_card.dart:254-255` | Polish | P2 | S |
| Form is not reset after a successful add — fields and image stay populated | `add_product_view_body_bloc_builder.dart:15-16` | Polish | P2 | S |
| No dividers anywhere; card sections separated only by `SizedBox` | `order_item_card.dart:190,197,208,215` | Polish | P3 | S |
| Icon sizes inconsistent and mostly unset: `180` explicit, everything else default 24 | `image_field.dart:152`, `filter_section.dart:13`, `image_field.dart:169` | Polish | P3 | S |
| Empty `catch` swallows image-picker failures — user taps, nothing happens, no message | `image_field.dart:126-128` | Polish | P2 | S |

### 3.4 Dark mode

There is no `darkTheme`, so today the app **cannot** go dark — a dark-mode device still gets the light UI. Once a dark scheme is added, these break because they are hardcoded light values:

| Widget | File:line | What breaks |
|---|---|---|
| `CustomTextFormField` | `custom_text_form_field.dart:36,39,50` | Near-white `#F9FAFA` fill + `#E6E9E9` border stay light on a dark surface |
| `CustomCheckBox` | `custom_check_box.dart:26,30` | Unchecked box is `Colors.white` with `#DCDEDE` border — a white square on dark |
| `CustomButton` | `custom_button.dart:31` | Label forced `Colors.white`; illegible if a light container colour is ever passed |
| Checkbox labels | `is_feautred_check_box.dart:37`, `is_organic_check_box.dart:37` | `#949D9E` on dark ≈ 2.4:1 |
| `ImageField` | `image_field.dart:143,162` | Grey border and `grey.shade300` avatar read as light chrome |
| `OrderItemCard` | `order_item_card.dart:185,195,213,247` | `Colors.grey` metadata and `Colors.green` price both fail on dark |

### 3.5 Accessibility

| Issue | File:line | Category | Sev | Effort |
|---|---|---|---|---|
| Hint `#949D9E` on `#F9FAFA` fill ≈ **2.5:1** — fails WCAG AA (4.5:1) | `custom_text_form_field.dart:36,39` | A11y | **P1** | S |
| Checkbox label `#949D9E` on white ≈ **2.6:1** — fails AA | `is_feautred_check_box.dart:37`, `is_organic_check_box.dart:37` | A11y | **P1** | S |
| White text on `Colors.orange` ≈ 2.1:1, on `Colors.green` ≈ 2.8:1, on `Colors.blue` ≈ 3.1:1, on `Colors.red` ≈ 3.8:1 — all four status chips fail AA | `order_item_card.dart:172-185` | A11y | **P1** | S |
| Touch target **24×24dp** — half the 48dp minimum | `custom_check_box.dart:22-23` | A11y | **P1** | S |
| Touch target ~40dp (`CircleAvatar` radius 20) for the image-delete button | `image_field.dart:160-170` | A11y | P2 | S |
| Filter row is ~32dp tall and has no hit-slop | `filter_section.dart:11-18` | A11y | P2 | S |
| `CustomCheckBox` is a `GestureDetector`, not a semantic checkbox — screen readers announce nothing and there is no toggle state | `custom_check_box.dart:17-42` | A11y | **P1** | S |
| **Zero `Semantics` / `tooltip` / `semanticLabel` in the entire codebase**; the SVG tick and the close icon are unlabelled | `custom_check_box.dart:38`, `image_field.dart:169`, `filter_section.dart:13` | A11y | P2 | M |
| `enabledBorder` and `focusedBorder` are the same object — **no visible focus indicator** on any input | `custom_text_form_field.dart:41-42,47-52` | A11y | **P1** | S |
| `errorBorder` / `focusedErrorBorder` unset — a failed field keeps its grey outline; only the red helper text signals failure | `custom_text_form_field.dart:34-43` | A11y | P2 | S |
| Validator message `'this field is required'` is hardcoded English and identical for all 7 fields; number fields give no format-specific message | `custom_text_form_field.dart:29` | A11y | P3 | S |
| `textDirection` parameter declared but never applied to the `TextFormField` — dead API | `custom_text_form_field.dart:12,15` vs `:23-33` | A11y | P3 | S |
| No `textInputAction` / focus traversal across 7 stacked fields — keyboard "done" dismisses instead of advancing | `add_product_view_body.dart:45-103` | A11y | P3 | M |

**Large text (`textScaleFactor` 1.5×–2.0×):**

| Issue | File:line | Category | Sev |
|---|---|---|---|
| `Container(height: 54)` is a hard cap; `bold16` at 2.0× is ~32px + `TextButton` padding → **vertical overflow inside the button** | `custom_button.dart:18` | A11y | **P1** |
| Card header `Row` has `Text` + `Spacer` + chip with **no `Flexible`/`Expanded`** — at 1.5× on a 360dp phone the header exceeds the line box → **RenderFlex overflow** | `order_item_card.dart:155-163` | Responsive | **P1** |
| `Row` of two visible `ElevatedButton`s, `spaceEvenly`, no `Flexible` — overflows at 2.0× on 320dp | `order_action_buton.dart:14-50` | Responsive | P2 |
| Dashboard `Column` does not scroll — two 54dp buttons + label growth has nowhere to go | `dashboard_view_body.dart:15-35` | Responsive | P2 |
| `bold23` "Filtter" + fixed 14dp gap + unsized icon, `Text` not `Flexible` | `filter_section.dart:11-18` | Responsive | P3 |

---

## 4. Responsive audit (priority)

### 4.1 Current approach: **none**

Verified by grep across `lib/` excluding `generated/`:

- `MediaQuery` — **0 live uses** (only inside comments at `is_feautred_check_box.dart:49` and `is_organic_check_box.dart:48`)
- `LayoutBuilder` — **0**
- `OrientationBuilder` — **0**
- `SafeArea` — **0**
- `resizeToAvoidBottomInset` — **0** (relies on the default, which happens to be correct)
- `ConstrainedBox` / `maxWidth` — **0**
- `Flexible` — **0**; `Expanded` — **2** (`order_view_body.dart:18`, and inside the two checkbox rows)

Every layout is a fixed-size `Column`/`Row` inside full-width padding. Nothing adapts.

### 4.2 Layouts that will break

**P1 — `OrderItemCard` header overflow** · `order_item_card.dart:155-163`
`Text('Total Price: $…')` + `Spacer()` + status `Container`, none flexible. At 320dp the content box is 320 − 32 (page padding) − 8 (card margin) − 32 (card padding) ≈ 248dp. `"Total Price: $1,299.00"` in bold 16 ≈ 175dp, chip `"delivered"` ≈ 85dp → **overflow at default text scale on a 320dp phone**, and at 1.5× on every phone width. Fix: `Expanded` + `maxLines: 1` + `TextOverflow.ellipsis` on the text.

**P1 — `ImageField` has no height bound** · `image_field.dart:138-153`
The `height: 120` is commented out (`:139`), so the `Container` sizes to its child. With `Image.file(..., fit: BoxFit.cover)` and no constraint, a 4000px-tall photo produces a 4000px-tall widget inside the form. The empty state is also fixed at `Icon(size: 180)`, which is 56% of a 320dp screen's width. Fix: `AspectRatio` or an explicit height, and scale the placeholder icon down.

**P1 — nested `SingleChildScrollView`** · `image_field.dart:117` inside `add_product_view_body.dart:37`
A vertical scroll view directly inside another vertical scroll view. The inner one is unbounded and serves no purpose. Fix: delete the inner one.

**P1 — no `SafeArea` anywhere.** `DashboardView` (`dashboard_view.dart:9-11`) has **no `AppBar` and no `SafeArea`** — its content sits under the status bar / notch, and in landscape on a notched device it runs under the sensor housing on the leading edge. `OrderViewBody` and the add-product form need `SafeArea(bottom: true)` for the home indicator; the order list's last card currently ends flush against it.

**P1 — unconstrained network image in `ListTile.leading`** · `order_item_card.dart:229-238`
`CachedNetworkImage` with no `width`/`height`/`fit`. `ListTile` gives `leading` loose constraints, so a large product photo takes as much width as it wants and squeezes `title`/`trailing`. The commented-out version at `:99-101` had `width: 50, height: 50, fit: BoxFit.cover` — that was correct and got lost.

**P2 — dashboard cannot scroll** · `dashboard_view_body.dart:15-35`
`Column` with `mainAxisAlignment: center`, no scroll view. Fine today (124dp of content), but any addition or large text overflows with no escape.

**P2 — action-button row** · `order_action_buton.dart:14-50` — no `Flexible` on any child; `spaceEvenly` with two visible buttons overflows at 320dp × 2.0×.

### 4.3 Behaviour by width

| Width | Expected result |
|---|---|
| **320dp** (small phone) | `OrderItemCard` header **overflows** with a 4-digit total or a `delivered` chip. Everything else fits. Add-product form is usable but cramped. |
| **360dp** | Header overflow only at ≥1.3× text scale. Otherwise acceptable — this is effectively the only width the app was built for. |
| **390dp** | Fine. The design's implicit target. |
| **430dp** (large phone) | Fine, slightly airy. Buttons stretch to 398dp wide — a 54dp-tall, 398dp-wide button already looks stretched. |
| **600dp+** (tablet) | Everything stretches edge-to-edge with 16dp padding. Dashboard = two ~568dp-wide buttons stacked in the middle of a mostly empty screen. Form fields ~568dp wide for a 2-digit calorie count. Order cards become very wide with tiny left-aligned text. **All three screens need a `maxWidth` (≈560–640dp) centred content column.** |
| **900dp+** (desktop/web — `web/`, `windows/`, `linux/`, `macos/` all exist) | Unusable as a layout. Order view is the obvious two-pane candidate: list on the leading side, order detail on the trailing side. Dashboard's two buttons at 900dp+ is visually empty — a card grid would suit. No screen currently reads mouse hover or keyboard focus. |

### 4.4 Landscape

- `DashboardView` — works (content is 124dp tall) but has **no `SafeArea`**, so on a notched phone the buttons sit under the cutout on the leading edge.
- `AddProductView` — works; scroll view handles it.
- `OrderView` — works; `Expanded` list handles it. Cards become very wide and short — same tablet problem, magnified.

No screen is *unusable* rotated. The gap is `SafeArea` and width capping, not broken layout.

### 4.5 Keyboard

Handled correctly by accident: `SingleChildScrollView` + Scaffold's default `resizeToAvoidBottomInset: true`. **No fix required.** Two remaining gaps: no `keyboardDismissBehavior: onDrag`, and the description field (`maxLines: 5`, `add_product_view_body.dart:96-103`) sits low enough that on a 320×568 device the keyboard leaves ~180dp of visible form. There are no bottom sheets or dialogs in the app.

### 4.6 RTL / Arabic

**Arabic is configured but not active.** `main.dart:33` sets `locale: Locale('ar')`, but:

1. `localizationsDelegates` is **not set** and `flutter_localizations` is **not in `pubspec.yaml`** — `GlobalMaterialLocalizations` / `GlobalWidgetsLocalizations` are unavailable, so `Directionality` never becomes RTL.
2. `supportedLocales` is **not set**, so it defaults to `[Locale('en','US')]`; locale resolution discards `ar` and falls back to English.
3. `flutter_intl` is enabled (`pubspec.yaml`) and `lib/generated/l10n.dart` exists, but `S.delegate` is **never registered** and `S.of(context)` is **called nowhere**. Only `lib/l10n/intl_en.arb` exists — no `intl_ar.arb`.

Net effect: the app runs LTR in English. The `locale: Locale('ar')` line is misleading and currently inert.

**Directional values that would need fixing if RTL is turned on** — there is exactly one in live code:

| File:line | Current | Should be |
|---|---|---|
| `image_field.dart:157-159` | `Positioned(left: 25, top: 8, …)` | `Positioned.directional(textDirection:…, start: 24, top: 8, …)` — also note `25` is off the spacing scale |

`order_item_card.dart:125` (`Alignment.centerRight`) is inside the commented-out block. Everything else uses `EdgeInsets.symmetric` or `EdgeInsets.all`, and `CrossAxisAlignment.start` (`order_item_card.dart:152`) is already direction-aware. **This is genuinely good** — RTL enablement here is close to free.

One related note: `Transform.translate(offset: Offset(2, 0))` (`is_feautred_check_box.dart:26`, `is_organic_check_box.dart:26`) nudges the row 2px right unconditionally; under RTL it would nudge the wrong way. It appears to be compensating for something and should just be deleted.

---

## 5. Top 10 improvements by impact ÷ effort

| # | Change | Visual result | Files |
|---|---|---|---|
| 1 | Add `ThemeData` built from `ColorScheme.fromSeed(seedColor: AppColors.primaryColor)` with `primary` pinned to `#1F5E3B` and `secondary` to `#F4A91F` | Every app bar, `ElevatedButton`, focus ring, text-selection handle, checkbox and progress indicator turns brand green instead of default Material violet — the largest single visual change in the app, from ~15 lines in `main.dart` | `main.dart:32` |
| 2 | Wrap the card-header `Text` in `Expanded` + `maxLines: 1` + `ellipsis` | Kills the yellow-and-black overflow stripe on small phones and at large text | `order_item_card.dart:155-163` |
| 3 | Bound `ImageField` height (`AspectRatio(16/9)` or `height: 200`) and drop the nested `SingleChildScrollView` | A picked photo renders as a tidy preview card instead of a multi-screen-tall image | `image_field.dart:117,138-153` |
| 4 | Restore `width: 50, height: 50, fit: BoxFit.cover` on the product thumbnail | Product rows become uniform; no more one row 300px tall next to a 56px one | `order_item_card.dart:229-238` |
| 5 | Add an empty state to the order list | Zero orders shows an icon + "No orders yet" instead of a blank white screen | `order_items_list.dart:11-18` |
| 6 | Wrap screen bodies in `SafeArea` | Dashboard buttons stop sitting under the status bar; last order card clears the home indicator | `dashboard_view.dart:9-11`, `order_view_body.dart:12`, `add_product_view_body.dart:37` |
| 7 | Give `focusedBorder` the primary colour and `errorBorder` the error colour | Tapping a field visibly highlights it; a failed field outlines red instead of staying grey | `custom_text_form_field.dart:40-52` |
| 8 | Cap body width at ~600dp with a centred `ConstrainedBox` | Tablet, desktop and web stop stretching a 3-character number field across the screen | all 3 view bodies |
| 9 | Merge `IsFeautredCheckBox` + `IsOrganicCheckBox` into one `LabeledCheckBox`; give the box a 48dp `InkWell` hit area and real `Semantics` | Deletes ~66 duplicated lines, makes the checkbox reliably tappable and screen-reader-legible | both files + `custom_check_box.dart` |
| 10 | Replace the four raw `Colors.*` status chips with `colorScheme`-derived container/on-container pairs | Status badges pass contrast and stop being the only saturated Material-default colours on screen | `order_item_card.dart:166-187` |

---

## 6. Phased plan

### Phase 1 — Foundation (no intended visual change… with one deliberate exception)

**Note up front:** #1 above *is* a visible change — the moment a `ColorScheme` exists, the app bars and `ElevatedButton`s stop being violet. That is the point of the phase, but it is not literally invisible. Everything else here is groundwork.

| Work | Files touched |
|---|---|
| `lib/core/theme/app_theme.dart` — light + dark `ThemeData` from the four existing colours, explicit `useMaterial3: true`, plus `appBarTheme`, `cardTheme`, `inputDecorationTheme`, `filledButtonTheme`, `snackBarTheme` | new file |
| `lib/core/theme/app_spacing.dart` — `xs 4 / sm 8 / md 16 / lg 24 / xl 32`; `lib/core/theme/app_radius.dart` — `sm 8 / md 12 / lg 16`. Keep `kHorizintalPadding` as an alias so nothing breaks at once | new files, `constants.dart` |
| Map the 15 `TextStyles` constants onto a `TextTheme` (`bold28→headlineMedium`, `bold23→titleLarge`, `bold19→titleMedium`, `bold16→titleSmall`, `regular16→bodyLarge`, `regular13→bodyMedium`, `semiBold13→labelLarge`, `regular11→labelSmall`) and keep the constants delegating to it | `app_text_styles.dart`, new theme file |
| Name the four orphan greys as `ThemeExtension` roles (`hint`, `fieldFill`, `fieldBorder`, `checkboxBorder`) mapped to `#949D9E / #F9FAFA / #E6E9E9 / #DCDEDE` in light, and to the dark scheme's neutrals in dark. **Darkening `#949D9E` to reach 4.5:1 contrast is a usage fix, not a palette change** | new file |
| Wire `theme`, `darkTheme`, `themeMode: ThemeMode.system` | `main.dart:32-37` |
| Decide Arabic: either add `flutter_localizations` + delegates + `supportedLocales` + `intl_ar.arb`, or delete `locale: Locale('ar')` | `main.dart:33`, `pubspec.yaml` |

**Risk: low-to-moderate.** Introducing a `ColorScheme` restyles every unstyled Material widget at once — that is intended, but it means Phase 1 must be visually reviewed on all three screens, not merged blind. The hardcoded colours listed in §3.1 will *not* follow the theme until Phase 2, so expect a transitional state where some greys look off next to themed surfaces.

### Phase 2 — Shared widgets

| Unify | Into | Files |
|---|---|---|
| `IsFeautredCheckBox` + `IsOrganicCheckBox` (identical) | `LabeledCheckBox({label, value, onChanged})` — stateless, controlled | delete both, new `core/widgets/labeled_check_box.dart`; call sites `add_product_view_body.dart:105-117` |
| `CustomButton` (Container+TextButton) + 3 inline `ElevatedButton`s | `AppButton` with `primary`/`secondary`/`danger` variants over `FilledButton`, styled once in `filledButtonTheme`; drop the fixed `height: 54` for `minimumSize` | `custom_button.dart`, `order_action_buton.dart:19,31,40` |
| Ad-hoc status `Container` | `StatusChip(OrderEnum status)` with theme-derived colours and a 4-way `switch` (removes the duplicated `Colors.red` fallback at `:179-180`) | `order_item_card.dart:166-187`, new widget |
| `buildAppBar` function | `AppAppBar extends StatelessWidget implements PreferredSizeWidget`, styling from `appBarTheme` | `build_app_bar.dart`, 2 call sites |
| `showError` / `showBar` | single `showBar` with `isError` flag | `add_product_view_body.dart:214-218` |
| Two `Assets` classes | keep `lib/utils/app_images.dart` (accurate, 1 constant); delete `lib/core/utils/app_images.dart` (24 constants for files that don't exist) | `custom_check_box.dart:5` import |

**Risk: moderate.** Swapping `TextButton`→`FilledButton` and removing the fixed 54dp height changes button metrics slightly on the dashboard and form. `CustomButton`'s `color` parameter should be kept (deprecated) or all 3 call sites updated together. Deleting the `Assets` class is safe — only `imagesIconTrue` is referenced anywhere.

### Phase 3 — Responsive, ordered by how broken each screen is

1. **`OrderItemCard`** (worst) — `Expanded`+ellipsis on the header; constrain the thumbnail; `Flexible` on action buttons; `InkWell` for press feedback. → `order_item_card.dart`, `order_action_buton.dart`
2. **`ImageField`** — bound the height, delete the nested scroll view, `Positioned.directional`, scale the 180px icon. → `image_field.dart`
3. **`DashboardView`** — `SafeArea`, make it scrollable, cap width. → `dashboard_view.dart`, `dashboard_view_body.dart`
4. **`AddProductViewBody`** — `SafeArea`, `maxWidth` 600, `keyboardDismissBehavior`, `textInputAction` chain. → `add_product_view_body.dart`
5. **`OrderViewBody`** — `SafeArea`, `maxWidth`, bottom padding on the list. → `order_view_body.dart`, `order_items_list.dart`
6. **Wide screens** — one `ResponsiveScaffold` wrapper (`LayoutBuilder`, breakpoints 600/900) applied at all three bodies; optional two-pane order view at ≥900dp. → new `core/widgets/responsive_body.dart`

**Risk: low for 1–5** (additive constraints, no logic change). **Moderate for 6** — a two-pane order view changes navigation semantics and needs a routing decision.

### Phase 4 — Polish

- Empty state for the order list; styled error state with a Retry that calls `fetchOrders()` (`order_view.dart:55-56`, `order_items_list.dart`)
- Skeleton (not spinner) for the product thumbnail; styled error thumbnail (`order_item_card.dart:229-238`)
- Make the filter actually filter, or remove it (`filter_section.dart:9-10`)
- `AnimatedSwitcher` on the order-list state transition; `InkWell` ripple on cards (`update_order_builder.dart`, `order_item_card.dart:145`)
- Reset the form after a successful add (`add_product_view_body_bloc_builder.dart:15-16`)
- Surface the swallowed image-picker error (`image_field.dart:126-128`)
- `Semantics` labels + `tooltip`s across icon buttons and the SVG tick
- Delete the ~130 lines of commented-out UI

**Risk: low.** Purely additive, except the filter decision and the form reset (which touches Cubit/state wiring).

---

## 7. Non-UI issues found while reading (flagged, not scoped)

These are outside a UI audit but are real and cheap to fix while the files are open:

- **`add_product_view_body.dart:113-117`** — `IsOrganicCheckBox.onChanged` assigns to **`isFeatured`**, not `isOrganic`. `isOrganic` (`:32`) is therefore always `false` and every product is saved as non-organic. Copy-paste bug.
- **`constants.dart:8-9`** — a Supabase **service-role** key is committed in plaintext. Service-role keys bypass row-level security. This should be rotated and moved out of the repo regardless of what happens with the UI.
- `image_field.dart:184` — `File(image!.path)` force-unwraps; cancelling the picker throws.
- Unused imports: `order_item_card.dart:4`, `order_items_list.dart:2`, `add_product_view_body.dart:6,11`.

---

## 8. Open questions — please answer before any code is written

1. **Platforms.** `android/`, `ios/`, `web/`, `windows/`, `linux/`, `macos/` all exist. Which are actually shipping? This decides whether Phase 3 step 6 (wide-screen layouts, hover/focus states) is essential or skippable.
2. **Tablet.** Does tablet matter, or is phone-only acceptable? If tablet matters: is a centred max-width column enough, or do you want a real two-pane order view at ≥900dp?
3. **Dark mode.** Required, nice-to-have, or explicitly out of scope? This is the single biggest driver of Phase 1's size — the light theme alone is ~40 lines; adding a dark mapping roughly doubles the work and requires deciding dark surface roles for `#1F5E3B`.
4. **Arabic / RTL.** `locale: Locale('ar')` is set but non-functional (§4.6). Do you want (a) full Arabic + RTL wired up, (b) English-only and the `ar` line removed, or (c) leave it inert for now? Answering (a) adds `flutter_localizations`, an `intl_ar.arb`, and extraction of ~30 hardcoded English strings.
5. **Screen priority.** Which of the three screens do you care about most? My ranking by damage-per-fix is **Order view → Add product → Dashboard**, but the dashboard is the first thing anyone sees and is currently two green buttons floating in white space.
6. **Dashboard intent.** Is `DashboardView` meant to become a real dashboard (stats, recent orders, product count), or is it permanently a nav menu? This changes whether it's worth responsive work at all.
7. **Is the filter meant to work?** `filter_section.dart:9` has an empty `onTap`. Should Phase 4 implement filter-by-status, or remove the affordance?
8. **`Colors.orange/green/blue/red` for order status** — these are off-palette and fail contrast. May I derive the four status colours from the existing palette (e.g. `secondryColor #F4A91F` for pending, `lightPrimaryColor #2D9F5D` for accepted, `primaryColor #1F5E3B` for delivered) plus the theme's `error` for rejected? Status colours are semantic rather than brand, so I want your explicit call before touching them.
9. **`TextStyles` migration.** Keep the `TextStyles.bold16` call sites and have them delegate to the `TextTheme`, or migrate call sites to `Theme.of(context).textTheme.*`? The first is safer and reversible; the second is the end state.
10. **Verification.** Is there a device/emulator set I should target for before/after screenshots (e.g. 360×640, 430×932, 800×1280 tablet)? There is one untouched default test (`test/widget_test.dart`), so there is no regression net — worth knowing how much manual checking you want per phase.

---

**Nothing in this report changes the palette.** `#1F5E3B`, `#2D9F5D`, `#F4A91F`, `#F8C76D` stay exactly as defined in `lib/core/utils/app_colors.dart`. The proposals concern only where those four values are *applied*, the contrast of the unnamed greys around them, and their dark-mode counterparts.
