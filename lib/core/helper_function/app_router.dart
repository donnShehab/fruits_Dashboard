import 'package:fruit_dashboard/feature/add_product/presentaion/views/add_product_view.dart';
import 'package:fruit_dashboard/feature/dashboard/views/dashboard_view.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/order_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const String dashboardRoute = '/dashboard';
  static const String addProduct = '/addProduct';
  static const String orderView = '/orderView';

  static final router = GoRouter(
    initialLocation: dashboardRoute,
    routes: [
      GoRoute(
        path: dashboardRoute,
        builder: (context, state) {
          return const DashboardView();
        },
      ),
       GoRoute(
        path: addProduct,
        builder: (context, state) {
          return const AddProductView();
        },
      ),
     GoRoute(
        path: orderView,
        builder: (context, state) {
          return const OrderView();
        },
      ),
    ],
  );
}
