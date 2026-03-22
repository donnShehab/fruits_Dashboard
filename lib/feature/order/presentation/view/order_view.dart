import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/helper_function/get_order_dummy_data.dart';
import 'package:fruit_dashboard/core/services/get_it_services.dart';
import 'package:fruit_dashboard/core/utils/app_colors.dart';
import 'package:fruit_dashboard/core/widgets/build_app_bar.dart';
import 'package:fruit_dashboard/feature/order/domain/repos/orders_repo.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/fetch_orders/fetch_order_cubit.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/update_order/update_order_cubit.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/order_view_body.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/update_order_builder.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchOrderCubit(getIt.get<OrdersRepo>()),
        ),
        BlocProvider(
          create: (context) => UpdateOrderCubit(getIt.get<OrdersRepo>()),
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: buildAppBar('Order'),
        body: const UpdateOrderBuilder(child: OrdersViewBodyBuilder()),
      ),
    );
  }
}

class OrdersViewBodyBuilder extends StatefulWidget {
  const OrdersViewBodyBuilder({super.key});

  @override
  State<OrdersViewBodyBuilder> createState() => _OrdersViewBodyBuilderState();
}

class _OrdersViewBodyBuilderState extends State<OrdersViewBodyBuilder> {
  @override
  void initState() {
    context.read<FetchOrderCubit>().fetchOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchOrderCubit, FetchOrderState>(
      builder: (context, state) {
        if (state is FetchOrderSuccess) {
          return OrderViewBody(orders: state.orders);
        } else if (state is FetchOrderFailure) {
          return Center(
            child: Text(
              state.errMessage,
              style: const TextStyle(color: AppColors.textPrimary),
            ),
          );
        } else {
          return Skeletonizer(
            enabled: true,
            child: OrderViewBody(
              orders: [
                getOrderDummy(),
                getOrderDummy(),
                getOrderDummy(),
                getOrderDummy(),
              ],
            ),
          );
        }
      },
    );
  }
}
