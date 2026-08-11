import 'package:flutter/material.dart';

/// `TextTheme` assembled from the sizes and weights already declared in
/// `core/utils/app_text_styles.dart`.
///
/// Sizes used: 11, 13, 15, 16, 19, 22, 23, 26, 28 — the complete set in the
/// codebase, with nothing added.
/// Weights used: w400 / w500 / w600 / w700 — likewise.
///
/// No `fontFamily` is set, so the platform default is unchanged.
/// No colours are set, so text colour keeps resolving from `ColorScheme` and
/// therefore adapts to dark mode on its own.
///
/// `TextStyles.bold13`, `TextStyles.bold11` and `TextStyles.semiBold16` have no
/// Material slot that fits them; they remain available as constants.
abstract class AppTextTheme {
  static const TextTheme textTheme = TextTheme(
    // bold28
    displayLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    // regular26
    displayMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.normal),
    // bold23
    displaySmall: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),

    // regular26
    headlineLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.normal),
    // bold23
    headlineMedium: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
    // regular22
    headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),

    // bold23 — also the AppBar title style.
    titleLarge: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
    // bold19
    titleMedium: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
    // bold16
    titleSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),

    // regular16
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
    // regular13
    bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.normal),
    // regular11
    bodySmall: TextStyle(fontSize: 11, fontWeight: FontWeight.normal),

    // medium15 — Material's button label slot.
    labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
    // semiBold13
    labelMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    // semiBold11
    labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
  );
}
