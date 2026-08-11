import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/theme/app_colors.dart';

/// The four neutral greys that currently live as hardcoded literals inside
/// widgets.
///
/// They are not folded into `ColorScheme` because none of them fits a Material
/// slot without a regression:
///
///  * `hint` (#949D9E) would be the natural `onSurfaceVariant`, but that slot
///    also drives `ListTile` subtitles and input hints. #949D9E measures ~2.5:1
///    on the light surface, so adopting it would push currently-passing text
///    below WCAG AA. It stays a named role instead.
///  * `fieldFill` (#F9FAFA) is an input-fill colour, not an app surface, so
///    mapping it to `surface` would misstate its role.
///  * `checkboxBorder` (#DCDEDE) is far too light for `outline`, which Material
///    expects to hold ~3:1 against its background.
///
/// (`fieldBorder` #E6E9E9 *is* additionally mapped to `outlineVariant` in
/// `app_theme.dart` — that slot is for decorative dividers, which is exactly
/// what it is, and the app currently draws no dividers, so nothing shifts.)
///
/// Nothing consumes this extension yet. Widgets are untouched in Phase 1;
/// Phase 2 swaps the inline literals for
/// `Theme.of(context).extension<AppNeutrals>()`.
@immutable
class AppNeutrals extends ThemeExtension<AppNeutrals> {
  const AppNeutrals({
    required this.hint,
    required this.fieldFill,
    required this.fieldBorder,
    required this.checkboxBorder,
  });

  final Color hint;
  final Color fieldFill;
  final Color fieldBorder;
  final Color checkboxBorder;

  /// Light values are byte-identical to the literals in use today, so the
  /// Phase 2 swap is a no-op visually.
  static const AppNeutrals light = AppNeutrals(
    hint: AppColors.hint,
    fieldFill: AppColors.fieldFill,
    fieldBorder: AppColors.fieldBorder,
    checkboxBorder: AppColors.checkboxBorder,
  );

  /// Dark values.
  ///
  /// Only [hint] carries over: #949D9E measures ~6.5:1 on a dark surface, so it
  /// works unchanged there. The other three are near-white and cannot be reused
  /// on a dark background, and this codebase contains no dark neutral to put in
  /// their place — so they fall back to scheme values derived from
  /// [AppColors.primaryColor] rather than to invented literals.
  ///
  /// Flagged for confirmation: see the Phase 1 report.
  static AppNeutrals dark(ColorScheme scheme) => AppNeutrals(
    hint: AppColors.hint,
    fieldFill: scheme.surfaceContainerHighest,
    fieldBorder: scheme.outlineVariant,
    checkboxBorder: scheme.outline,
  );

  @override
  AppNeutrals copyWith({
    Color? hint,
    Color? fieldFill,
    Color? fieldBorder,
    Color? checkboxBorder,
  }) {
    return AppNeutrals(
      hint: hint ?? this.hint,
      fieldFill: fieldFill ?? this.fieldFill,
      fieldBorder: fieldBorder ?? this.fieldBorder,
      checkboxBorder: checkboxBorder ?? this.checkboxBorder,
    );
  }

  @override
  AppNeutrals lerp(ThemeExtension<AppNeutrals>? other, double t) {
    if (other is! AppNeutrals) return this;
    return AppNeutrals(
      hint: Color.lerp(hint, other.hint, t) ?? hint,
      fieldFill: Color.lerp(fieldFill, other.fieldFill, t) ?? fieldFill,
      fieldBorder: Color.lerp(fieldBorder, other.fieldBorder, t) ?? fieldBorder,
      checkboxBorder:
          Color.lerp(checkboxBorder, other.checkboxBorder, t) ?? checkboxBorder,
    );
  }
}
