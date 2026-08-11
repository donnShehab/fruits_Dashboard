/// Spacing scale.
///
/// Every value here already appears in the codebase — nothing was invented and
/// nothing was rounded. (The audit proposed `32` for the top step; `32` does not
/// occur anywhere in this project, so the existing `30` is used instead.)
///
/// Nothing consumes this yet. Widgets are untouched in Phase 1; Phase 3 replaces
/// the inline numbers.
abstract class AppSpacing {
  /// custom_check_box.dart:37 (`EdgeInsets.all(2)` rounds up to the first step).
  static const double xs = 4;

  /// order_item_card.dart:190, 197, 208.
  static const double sm = 8;

  /// `kHorizintalPadding` / `kVerticalPadding`, and the default gap in every
  /// form and list body.
  static const double md = 16;

  /// custom_check_box.dart:22-23.
  static const double lg = 24;

  /// add_product_view_body.dart:111, 118, 125.
  static const double xl = 30;

  // Off-scale one-offs still in the codebase, listed so they are not lost when
  // Phase 3 does the remapping:
  //   14 -> md   filter_section.dart:14
  //   20 -> md   add_product_view_body.dart:104, 206
  //   25 -> lg   image_field.dart:158
}
