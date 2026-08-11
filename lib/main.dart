import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/helper_function/app_router.dart';
import 'package:fruit_dashboard/core/services/custom_bloc_observer.dart';
import 'package:fruit_dashboard/core/services/get_it_services.dart';
import 'package:fruit_dashboard/core/services/supbabase_storage_service.dart';
import 'package:fruit_dashboard/core/theme/app_theme.dart';
import 'package:fruit_dashboard/core/utils/backend_endpoint.dart';
import 'package:fruit_dashboard/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await SupbabaseStorageService.initSupabase();
  // await SupbabaseStorageService.createBuckets(
  //   BackendEndpoint.fuitImagesSupabase,
  // );
  Bloc.observer = CustomBlocObserver();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  setupGetIt();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      locale: Locale('ar'),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Pinned to light on purpose. The dark scheme above is complete and
      // ready, but several widgets still hardcode light colours (the near-white
      // field fill in custom_text_form_field.dart, the white checkbox in
      // custom_check_box.dart, the greys in image_field.dart and
      // order_item_card.dart), so a dark-mode device would render them broken.
      // Phase 2 moves those onto the theme; flip this to ThemeMode.system then.
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
