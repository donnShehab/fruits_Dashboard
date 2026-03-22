import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/core/utils/app_colors.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/cubit/update_order/update_order_cubit.dart';

class OrderItemCard extends StatelessWidget {
  const OrderItemCard({super.key, required this.orderModel});

  final OrderEntity orderModel;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(orderModel.orderID),
      endActionPane: ActionPane(
        motion: const StretchMotion(),
        extentRatio: orderModel.status == OrderEnum.pending ? 0.48 : 0.24,
        children: [
          if (orderModel.status == OrderEnum.pending) ...[
            SlidableAction(
              onPressed: (_) {
                context.read<UpdateOrderCubit>().updateOrder(
                  status: OrderEnum.accepted,
                  orderId: orderModel.orderID,
                );
              },
              backgroundColor: AppColors.secondaryColor,
              foregroundColor: Colors.white,
              icon: Icons.check_rounded,
              label: 'Accept',
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                bottomLeft: Radius.circular(22),
              ),
            ),
            SlidableAction(
              onPressed: (_) {
                context.read<UpdateOrderCubit>().updateOrder(
                  status: OrderEnum.rejected,
                  orderId: orderModel.orderID,
                );
              },
              backgroundColor: AppColors.errorColor,
              foregroundColor: Colors.white,
              icon: Icons.close_rounded,
              label: 'Reject',
            ),
          ],
          if (orderModel.status == OrderEnum.accepted)
            SlidableAction(
              onPressed: (_) {
                context.read<UpdateOrderCubit>().updateOrder(
                  status: OrderEnum.delivered,
                  orderId: orderModel.orderID,
                );
              },
              backgroundColor: AppColors.infoColor,
              foregroundColor: Colors.white,
              icon: Icons.local_shipping_rounded,
              label: 'Deliver',
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                bottomLeft: Radius.circular(22),
              ),
            ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.035),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Theme(
          data: ThemeData().copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _StatusChip(status: orderModel.status),
                    const Spacer(),
                    Text(
                      'Total: \$${orderModel.totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      'Products (${orderModel.orderProducts.length})',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ],
            ),
            children: [
              const Divider(height: 1, color: AppColors.borderColor),
              const SizedBox(height: 14),
              ...orderModel.orderProducts.map((product) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          product.imageUrl,
                          width: 52,
                          height: 52,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 52,
                            height: 52,
                            color: AppColors.primaryLight,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Qty: ${product.quantity}',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '\$${(product.price * product.quantity).toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: AppColors.secondaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final OrderEnum? status;

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    late final String label;

    switch (status) {
      case OrderEnum.accepted:
        bg = AppColors.secondaryLight;
        fg = AppColors.secondaryColor;
        label = 'accepted';
        break;
      case OrderEnum.pending:
        bg = AppColors.accentLight;
        fg = AppColors.accentColor;
        label = 'pending';
        break;
      case OrderEnum.delivered:
        bg = AppColors.infoLight;
        fg = AppColors.infoColor;
        label = 'delivered';
        break;
      case OrderEnum.rejected:
      default:
        bg = AppColors.errorLight;
        fg = AppColors.errorColor;
        label = 'rejected';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }
}
