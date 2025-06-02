import 'package:delivio_delivery_man/core/helpers/shared_preference_helper.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/features/localisation/logic/localisation_cubit.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/repo/orders_repo.dart';
import 'package:delivio_delivery_man/features/orders_available/logic/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepo _ordersRepository;
  final LocalisationCubit localisationCubit;

  OrdersCubit(this._ordersRepository, this.localisationCubit)
      : super(const OrdersState.initial());


String formatTime(String isoString) {
  final date = DateTime.parse(isoString).toLocal(); // pour convertir en heure locale
  final hours = date.hour.toString().padLeft(2, '0');
  final minutes = date.minute.toString().padLeft(2, '0');
  return '${hours}h:${minutes}min';
}
 Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await url_launcher.launchUrl(launchUri);
  }
  Future<void> getAvailableOrders() async {
    try {
      emit(const OrdersState.loading());

      final lat = SharedPreferencesHelper().getDouble('latitude');
      final long = SharedPreferencesHelper().getDouble('longitude');

      if (lat == null || long == null) {
        print("+++++++${lat}+ +++++ ${long} ");
        emit( OrdersState.error(ApiErrorModel(
          meta: Meta(
            message: "Location not available. Please enable location services.",
        ))));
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
          print(lat.toString()) ;
          print(long.toString()) ;
          emit(OrdersState.error(error));

        },
      );
    } catch (e) {

      emit(OrdersState.error(
        ApiErrorModel(
          meta: Meta(
            message: "An unexpected error occurred: ${e.toString()}",
          ),
        ),
      ));
    }
  }
}