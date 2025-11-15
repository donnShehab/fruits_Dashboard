import 'package:flutter/material.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_model.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/order_item_card.dart';

class OrdersItemsListView extends StatelessWidget {
  const OrdersItemsListView({super.key, required this.orderModels});
  final List<OrderEntity> orderModels;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return OrderItemCard(
          orderModel: orderModels[index],
        );        
      },
      itemCount: orderModels.length,
    );
  }
}
