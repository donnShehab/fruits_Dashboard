import 'package:dartz/dartz.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_model.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_product_model.dart';
import 'package:fruit_dashboard/feature/order/data/models/shipping_address_model.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_product_entity.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/shipping_address_entity.dart';

OrderEntity getOrderDummy() {
  return OrderEntity(
    totalPrice: 159.80,
    uId: 'user_001',
    status: OrderEnum.pending,
    paymentMethod: 'Credit Card',
    shippingAddressModel: ShippingAddressEntity(
      name: 'Sarah Johnson',
      phone: '+1 555 123 4567',
      email: 'sarah.johnson@example.com',
      address: '742 Evergreen Terrace',
      addresDetails: 'Apartment 5B',
      city: 'Springfield',
    ),
    orderProducts: [
      OrderProductEntity(
        name: 'Fresh Strawberries',
        code: 'ST-001',
        imageUrl:
            'https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg',
        price: 4.50,
        quantity: 3,
      ),
      OrderProductEntity(
        name: 'Green Grapes',
        code: 'GG-023',
        imageUrl:
            'https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg',
        price: 3.20,
        quantity: 2,
      ),
      OrderProductEntity(
        name: 'Watermelon',
        code: 'WM-009',
        imageUrl:
            'https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg',
        price: 7.90,
        quantity: 1,
      ),
      OrderProductEntity(
        name: 'Pineapple',
        code: 'PN-056',
        imageUrl:
            'https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg',
        price: 5.60,
        quantity: 1,
      ),
    ], orderID: '',
  );
}
