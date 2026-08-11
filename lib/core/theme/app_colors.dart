import 'package:flutter/material.dart';

/// Single source of truth for every colour literal in the app.
///
/// Nothing here is new. The four brand colours are the originals from
/// `core/utils/app_colors.dart`; the four neutrals were already in the codebase
/// as inline literals inside widgets (their previous locations are noted below).
///
/// Any `ColorScheme` slot not listed here is derived by `ColorScheme.fromSeed`
/// in `app_theme.dart` from [primaryColor]. No colour is hand-picked.
abstract class AppColors {
  // ---------------------------------------------------------------------------
  // Brand
  // ---------------------------------------------------------------------------

  /// Seed colour for both the light and dark schemes.
  static const Color primaryColor = Color(0xff1F5E3B);

  /// Lighter green. Used as `primaryContainer` in light, and as `primary` in
  /// dark, where [primaryColor] is too dark to sit on a dark surface.
  static const Color lightPrimaryColor = Color(0xFF2D9F5D);

  /// Note: the `secondry` spelling is the original one. It is kept as-is so
  /// that existing imports keep resolving; renaming is a Phase 2 concern.
  static const Color secondryColor = Color(0xFFF4A91F);

  static const Color lightSecondryColor = Color(0xFFF8C76D);

  // ---------------------------------------------------------------------------
  // Neutrals
  //
  // These have no Material `ColorScheme` slot that fits without regressing
  // contrast, so they are exposed through the `AppNeutrals` theme extension
  // instead. See UI_AUDIT.md 3.5.
  // ---------------------------------------------------------------------------

  /// Hint text and secondary labels.
  /// Previously inline at custom_text_form_field.dart:36,
  /// is_feautred_check_box.dart:37 and is_organic_check_box.dart:37.
  static const Color hint = Color(0xFF949D9E);

  /// Input field fill.
  /// Previously inline at custom_text_form_field.dart:39.
  static const Color fieldFill = Color(0xFFF9FAFA);

  /// Input field outline.
  /// Previously inline at custom_text_form_field.dart:50.
  static const Color fieldBorder = Color(0xFFE6E9E9);

  /// Unchecked checkbox outline.
  /// Previously inline at custom_check_box.dart:30.
  static const Color checkboxBorder = Color(0xFFDCDEDE);
}
