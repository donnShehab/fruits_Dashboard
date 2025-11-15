import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_model.dart';
import 'package:fruit_dashboard/core/utils/app_text_styles.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/presentation/view/widget/order_action_buton.dart';

// class OrderItemCard extends StatelessWidget {
//   final OrderEntity order;
//   final VoidCallback? onTap;

//   const OrderItemCard({Key? key, required this.order, this.onTap})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final address = order.shippingAddressModel;
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 8),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               spreadRadius: 2,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // HEADER
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Order by: ${address.name ?? 'Unknown'}",
//                   style: TextStyles.bold19,
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.green.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     order.paymentMethod,
//                     style: TextStyle(
//                       color: Colors.green[700],
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),

//             // ADDRESS INFO
//             Row(
//               children: [
//                 const Icon(Icons.location_on_outlined, color: Colors.grey),
//                 const SizedBox(width: 6),
//                 Expanded(
//                   child: Text(
//                     "${address.address ?? ''}, ${address.city ?? ''}",
//                     style: TextStyles.regular13.copyWith(color: Colors.black54),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),
//             Divider(color: Colors.grey.shade300),

//             // PRODUCT LIST
//             Column(
//               children: order.orderProducts.map((product) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: CachedNetworkImage(
//                           imageUrl: product.imageUrl,
//                           placeholder: (context, url) => CircularProgressIndicator(),
//                           errorWidget: (context, url, error) => Icon(Icons.error),
//                           // width: 50,
//                           // height: 50,
//                           // fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Text(product.name, style: TextStyles.bold16),
//                       ),
//                       Text('x${product.quantity}', style: TextStyles.regular13),
//                       const SizedBox(width: 10),
//                       Text(
//                         '\$${product.price.toStringAsFixed(2)}',
//                         style: TextStyles.bold13.copyWith(color: Colors.green),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),

//             Divider(color: Colors.grey.shade300),
//             const SizedBox(height: 8),

//             // TOTAL
//             Align(
//               alignment: Alignment.centerRight,
//               child: Text(
//                 "Total: \$${order.totalPrice.toStringAsFixed(2)}",
//                 style: TextStyles.bold19.copyWith(color: Colors.deepOrange),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class OrderItemCard extends StatelessWidget {
  final OrderEntity orderModel;

  const OrderItemCard({super.key, required this.orderModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Price
            Row(
              children: [
                Text(
                  'Total Price: \$${orderModel.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                // Order Status
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: orderModel.status == OrderEnum.pending
                        ? Colors.orange
                        : orderModel.status == OrderEnum.accepted
                        ? Colors.green
                        : orderModel.status == OrderEnum.delivered
                        ? Colors.blue
                        : orderModel.status == OrderEnum.rejected
                        ? Colors.red
                        : Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    orderModel.status!.name,
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // User ID
            Text(
              'User ID: ${orderModel.uId}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),

            // Shipping Address
            const Text(
              'Shipping Address:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              orderModel.shippingAddressModel.toString(),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),

            // Payment Method
            Text(
              'Payment Method: ${orderModel.paymentMethod}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Order Products
            const Text(
              'Products:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: orderModel.orderProducts.length,
              itemBuilder: (context, index) {
                final product = orderModel.orderProducts[index];
                return ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    placeholder: (context, url) => const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                  title: Text(product.name),
                  subtitle: Text(
                    'Quantity: ${product.quantity} | Price: \$${product.price.toStringAsFixed(2)}',
                  ),
                  trailing: Text(
                    '\$${(product.price * product.quantity).toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            OrderActionButtons(orderEntity: orderModel),
          ],
        ),
      ),
    );
  }
}
