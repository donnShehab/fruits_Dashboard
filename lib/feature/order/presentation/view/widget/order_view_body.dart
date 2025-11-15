import 'package:flutter/material.dart';
import 'package:fruit_dashboard/constants.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/filter_section.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/order_items_list.dart';

class OrderViewBody extends StatelessWidget {
  const OrderViewBody({super.key, required this.orders});
  final List<OrderEntity> orders;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
      child: Column(
        children: [
          FilterSection(),
          SizedBox(height: 16),
          Expanded(
            child: OrdersItemsListView(
              orderModels: orders,
            ),
          ),
        ],
      ),
    );
  }
}
