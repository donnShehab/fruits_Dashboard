import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/update_order/update_order_cubit.dart';

class OrderActionButtons extends StatelessWidget {
  const OrderActionButtons({super.key, required this.orderEntity});

  final OrderEntity orderEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Visibility(
          visible: orderEntity.status == OrderEnum.pending,
          child: ElevatedButton(
            onPressed: () {
              context.read<UpdateOrderCubit>().updateOrder(
                status: OrderEnum.accepted,
                orderId: orderEntity.orderID, 
              );
            },
            child: const Text('Accept'),
          ),
        ),
        Visibility(
          visible: orderEntity.status == OrderEnum.pending,
          child: ElevatedButton(onPressed: () {
            context.read<UpdateOrderCubit>().updateOrder(
                status: OrderEnum.rejected,
                orderId: orderEntity.orderID,
              );
          }, child: const Text('Reject')),
        ),
        Visibility(
          visible: orderEntity.status == OrderEnum.accepted,
          child: ElevatedButton(
            onPressed: () {
              context.read<UpdateOrderCubit>().updateOrder(
                status: OrderEnum.delivered,
                orderId: orderEntity.orderID,
              );
            },
            child: const Text('Delivered'),
          ),
        ),
      ],
    );
  }
}
