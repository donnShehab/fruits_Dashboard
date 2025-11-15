import 'package:dartz/dartz.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/core/errors/failures.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';

abstract class OrdersRepo {
  Stream<Either<Failure, List<OrderEntity>>> featchOrders();
    Future<Either<Failure,void>> updateOrder({
      required String orderId, 
      required OrderEnum status,
    });

}
