import 'package:delivio_delivery_man/core/helpers/shared_preference_helper.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/repo/orders_repo.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepo _ordersRepository;
  final LocalisationCubit localisationCubit;

  OrdersCubit(this._ordersRepository, this.localisationCubit)
      : super(const OrdersState.initial());

  Future<void> getAvailableOrders() async {
    try {
      emit(const OrdersState.loading());

      final lat = SharedPreferencesHelper().getDouble('latitude');
      final long = SharedPreferencesHelper().getDouble('longitude');

      if (lat == null || long == null) {
        emit(const OrdersState.error(error: 'Location data not found.'));
        return;
      }

      final ordersResult = await _ordersRepository.getAllOrders(
        OrdersRequest(
          latitude: lat, 
          longitude: long
        ),
      );

      ordersResult.when(
        success: (ordersResponse) {
          if (ordersResponse.data.isEmpty) {
            emit(const OrdersState.empty());
          } else {
            emit(OrdersState.success(ordersResponse));
          }
        },
        failure: (error) {
          emit(OrdersState.error(error: error.toString()));
        },
      );
    } catch (e) {
      emit(OrdersState.error(error: e.toString()));
    }
  }
}