import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/helper_function/build_error_bar.dart';
import 'package:fruit_dashboard/core/widgets/custom_progress_hud.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/fetch_orders/fetch_order_cubit.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/update_order/update_order_cubit.dart';

class UpdateOrderBuilder extends StatelessWidget {
  const UpdateOrderBuilder({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateOrderCubit, UpdateOrderState>(
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is UpdateOrderLoading,
          child: child,
        );
      },
      listener: (context, state) {
        if (state is UpdateOrderSuccess) {
          showBar(context, 'Order updated successfully');
                context.read<FetchOrderCubit>().fetchOrders();
        }
        if (state is UpdateOrderFailure) {
          showBar(context, '${state.errMessage}');
        }
      },
    );
  }
}
