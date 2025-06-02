

import 'package:delivio_delivery_man/core/networking/api_error_handler.dart';
import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';

class OrdersRepo {
final ApiService _apiService ; 


OrdersRepo(this._apiService) ;



Future<ApiResult<OrdersResponse>> getAllOrders( OrdersRequest ordersRequest ) async {
 
  try {
    final response = await _apiService.getAllOrders( 
      ordersRequest
    );
    return ApiResult.success(response);
  } catch (e) {
    return ApiResult.failure( ApiErrorHandler.handle(e));
  }



}  }