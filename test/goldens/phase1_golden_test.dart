/// Visual regression harness.
///
/// Renders the real screens under [AppTheme.light] and [AppTheme.dark] and
/// compares them against the committed PNGs in `docs/goldens/phase1/`.
///
/// Re-run after every widget change to see the visual diff:
///
///   flutter test test/goldens                      # compare (fails on diff)
///   flutter test test/goldens --update-goldens     # accept the new renders
///
/// On failure, Flutter writes `<name>_testImage.png`, `_masterImage.png` and
/// `_isolatedDiff.png` next to the golden so the change can be inspected.
///
/// NOTE: goldens are machine-specific. Font rasterisation differs between
/// operating systems and Flutter versions, so these PNGs are a baseline for
/// *this* machine. Expect a full-image diff on a different OS or after a
/// Flutter upgrade, and re-baseline with --update-goldens.
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fruit_dashboard/core/helper_function/get_order_dummy_data.dart';
import 'package:fruit_dashboard/core/theme/app_theme.dart';
import 'package:fruit_dashboard/core/widgets/build_app_bar.dart';
import 'package:fruit_dashboard/feature/add_product/presentaion/views/widget/add_product_view_body.dart';
import 'package:fruit_dashboard/feature/dashboard/views/dashboard_view.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/order_view_body.dart';

/// Where the committed baseline images live, relative to this file.
const String _out = '../../docs/goldens/phase1';

/// Real Roboto, so the renders show readable text instead of the placeholder
/// test font. Loaded from the Flutter SDK via FLUTTER_ROOT (set by
/// `flutter test`), so no font files need to be committed.
///
/// If the SDK fonts cannot be found the renders still work — text just falls
/// back to the test font's blank boxes.
Future<void> _loadRoboto() async {
  final String? root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) return;

  final Directory dir = Directory(
    '$root${Platform.pathSeparator}bin${Platform.pathSeparator}cache'
    '${Platform.pathSeparator}artifacts${Platform.pathSeparator}material_fonts',
  );
  if (!dir.existsSync()) return;

  final FontLoader loader = FontLoader('Roboto');
  var loaded = 0;
  for (final String name in const [
    'roboto-regular.ttf',
    'roboto-medium.ttf',
    'roboto-bold.ttf',
  ]) {
    final File f = File('${dir.path}${Platform.pathSeparator}$name');
    if (!f.existsSync()) continue;
    loader.addFont(Future.value(f.readAsBytesSync().buffer.asByteData()));
    loaded++;
  }
  if (loaded > 0) await loader.load();
}

/// `cached_network_image` reaches for path_provider to open its cache. That
/// plugin has no implementation in the test host, so it is stubbed to a temp
/// directory — otherwise the first render throws.
void _stubPathProvider() {
  final String tmp = Directory.systemTemp
      .createTempSync('fruit_goldens')
      .path;
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (MethodCall call) async => tmp,
      );
}

Future<void> _render(
  WidgetTester tester, {
  required Widget screen,
  required ThemeData theme,
  required Size size,
  required String name,
}) async {
  addTearDown(tester.view.reset);
  tester.view.devicePixelRatio = 2.0;
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: screen,
    ),
  );
  // Let the (never-resolving) network images settle into their placeholders.
  await tester.pump(const Duration(milliseconds: 500));

  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('$_out/$name.png'),
  );
}

/// The three routes, built the way `AppRouter` builds them. `AddProductView`
/// and `OrderView` are not used directly because they construct Cubits from
/// GetIt, which would require Firebase; their bodies are rendered inside the
/// same Scaffold + AppBar instead.
Widget _dashboard() => const DashboardView();

Widget _addProduct() => Scaffold(
  appBar: buildAppBar('Add Product'),
  body: const AddProductViewBody(),
);

Widget _order() => Scaffold(
  appBar: buildAppBar('Order'),
  body: OrderViewBody(orders: [getOrderDummy(), getOrderDummy()]),
);

void main() {
  setUpAll(() async {
    _stubPathProvider();
    await _loadRoboto();
  });

  const Size phone = Size(420, 900);
  const Size tallForm = Size(420, 1700);

  final screens = <String, (Widget Function(), Size)>{
    'dashboard': (_dashboard, phone),
    'add_product': (_addProduct, tallForm),
    'order': (_order, phone),
  };

  for (final entry in screens.entries) {
    final (builder, size) = entry.value;

    testWidgets('${entry.key} - light', (WidgetTester tester) async {
      await _render(
        tester,
        screen: builder(),
        theme: AppTheme.light,
        size: size,
        name: '${entry.key}_light',
      );
    });

    testWidgets('${entry.key} - dark', (WidgetTester tester) async {
      await _render(
        tester,
        screen: builder(),
        theme: AppTheme.dark,
        size: size,
        name: '${entry.key}_dark',
      );
    });
  }
}
