import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'order_item_card.dart';

class OrdersItemsListView extends StatelessWidget {
  const OrdersItemsListView({super.key, required this.orderModels});

  final List<OrderEntity> orderModels;

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: orderModels.length,
        itemBuilder: (context, index) {
          final order = orderModels[index];
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 350),
            child: SlideAnimation(
              verticalOffset: 24,
              child: FadeInAnimation(child: OrderItemCard(orderModel: order)),
            ),
          );
        },
      ),
    );
  }
}
