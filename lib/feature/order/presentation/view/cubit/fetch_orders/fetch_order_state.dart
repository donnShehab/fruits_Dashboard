part of 'fetch_order_cubit.dart';

@immutable
abstract class FetchOrderState {}

class FetchOrderInitial extends FetchOrderState {}

class FetchOrderLoading extends FetchOrderState {}

class FetchOrderSuccess extends FetchOrderState {
  final List<OrderEntity> orders;

  FetchOrderSuccess({required this.orders});
}

class FetchOrderFailure extends FetchOrderState {
  final String errMessage;

  FetchOrderFailure({required this.errMessage});
}
