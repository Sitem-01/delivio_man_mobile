import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';

part 'orders_state.freezed.dart';

@freezed
class OrdersState with _$OrdersState {
  const factory OrdersState.initial() = _Initial;
  const factory OrdersState.loading() = _Loading;
  const factory OrdersState.success(OrdersResponse ordersResponse) = _Success;
  const factory OrdersState.empty() = _Empty;
  const factory OrdersState.error({required String error}) = _Error;
}