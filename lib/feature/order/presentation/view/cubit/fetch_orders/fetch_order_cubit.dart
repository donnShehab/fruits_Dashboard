import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fruit_dashboard/core/errors/failures.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/order_entity.dart';
import 'package:fruit_dashboard/feature/order/domain/repos/orders_repo.dart';
import 'package:meta/meta.dart';

part 'fetch_order_state.dart';

class FetchOrderCubit extends Cubit<FetchOrderState> {
  FetchOrderCubit(this.ordersRepo) : super(FetchOrderInitial());
  final OrdersRepo ordersRepo;
  StreamSubscription? _streamSubscription;
  void fetchOrders()  {
    emit(FetchOrderLoading());
    _streamSubscription = ordersRepo.featchOrders().listen((result) {
      result.fold(
        (failure) => emit(FetchOrderFailure(errMessage: failure.message)),
        (orders) => emit(FetchOrderSuccess(orders: orders)),
      );
    });
    print('⏳ Loading orders...');
    // // await for (var result in ordersRepo.featchOrders()) {
    // //   result.fold(
    // //     (failure) => emit(FetchOrderFailure(errMessage: failure.message)),
    // //     (orders) => emit(FetchOrderSuccess(orders: orders)),
    // //   );
    // }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
