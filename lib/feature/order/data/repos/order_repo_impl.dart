import 'package:dartz/dartz.dart';
import 'package:fruit_dashboard/core/enums/order_enum.dart';
import 'package:fruit_dashboard/core/errors/failures.dart';
import 'package:fruit_dashboard/core/services/database_service.dart';
import 'package:fruit_dashboard/core/utils/backend_endpoint.dart';
import 'package:fruit_dashboard/feature/order/data/models/order_model.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/domain/repos/orders_repo.dart';

class OrderRepoImpl implements OrdersRepo {
  final DataBaseService _dataService;

  OrderRepoImpl(this._dataService);

  @override
  Stream<Either<Failure, List<OrderEntity>>> featchOrders() async* {
    try {
      final data = await _dataService.getData(
        path: BackendEndpoint.getOrders,
      );
      {
        List<OrderEntity> orders = (data as List<dynamic>)
            .map<OrderEntity>((e) => OrderModel.fromJson(e).toEntity())
            .toList();
        yield Right(orders);
      }
    } catch (e) {
      yield Left(ServerFailure(message: 'Failed to fetch orders'));
    }
  }

  @override
  Future<Either<Failure, void>> updateOrder({required String orderId, required OrderEnum status})async {
    try{
      await _dataService.updateData(
        documentId: orderId,
        path: BackendEndpoint.updateOrder, data: {'status':status.name});
      return right(null);}
      catch(e){
        return Left(ServerFailure(message: 'Failed to update order'));
      }
    }
  }

  

