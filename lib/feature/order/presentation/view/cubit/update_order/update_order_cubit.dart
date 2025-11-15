import 'package:bloc/bloc.dart';
import 'package:fruit_dashboard/feature/order/domain/repos/orders_repo.dart';
import 'package:meta/meta.dart';

part 'update_order_state.dart';

class UpdateOrderCubit extends Cubit<UpdateOrderState> {
  UpdateOrderCubit(this.ordersRepo) : super(UpdateOrderInitial());
  final OrdersRepo ordersRepo;
  Future<void> updateOrder({required String orderId, required status}) async {
    emit(UpdateOrderLoading());
    final result = await ordersRepo.updateOrder(
      orderId: orderId,
      status: status,
    );
    result.fold((f){
      emit(UpdateOrderFailure(errMessage: f.message));
    }, (r){
      emit(UpdateOrderSuccess());
    });
  }
}
