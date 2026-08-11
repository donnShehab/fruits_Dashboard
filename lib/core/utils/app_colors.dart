/// Compatibility shim.
///
/// `AppColors` now lives in `core/theme/app_colors.dart`, which is the single
/// source of truth. This file re-exports it so the existing imports in
/// dashboard_view_body.dart, add_product_view_body.dart and custom_check_box.dart
/// keep resolving without those widgets being touched.
///
/// Phase 2 repoints those three imports and deletes this file.
library;

export 'package:fruit_dashboard/core/theme/app_colors.dart';
