import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_product_model.dart';
import 'package:fruit_dashboard/feature/order/data/models/shipping_address_model.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_product_entity.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/shipping_address_entity.dart';

class OrderEntity {
  final double totalPrice;
  final String uId;
  final String orderID;
  final ShippingAddressEntity shippingAddressModel;
  final List<OrderProductEntity> orderProducts;
  final String paymentMethod;
  final OrderEnum ?status;

  OrderEntity(
    {
      required  this.status,
    required this.totalPrice,
    required this.uId,
    required this.orderID,
    required this.shippingAddressModel,
    required this.orderProducts,
    required this.paymentMethod,
  });
}
