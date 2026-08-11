/// Corner radius scale.
///
/// The three values actually written in this codebase. Material 3's own card
/// radius (12) is deliberately absent: it is a framework default, not a value
/// this project ever declared, so it stays derived rather than becoming a token.
///
/// Nothing consumes this yet — widgets are untouched in Phase 1.
abstract class AppRadius {
  /// custom_text_form_field.dart:49.
  static const double sm = 4;

  /// custom_check_box.dart:32, order_item_card.dart:181.
  static const double md = 8;

  /// custom_button.dart:24, image_field.dart:145.
  static const double lg = 16;
}
