import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/retrofit.dart' as retrofit;
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDkwQHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MTQ4NDcxLCJleHAiOjE3NDcxNTIwNzF9.x9Mvr6z6snfeT2pXJCGYeqxuBPfQPV9jbRwCtXSr5U0',
  })
  //get all orders
  @GET(ApiConstants.allOrders)
  Future<OrdersResponse> getAllOrders(
    @Body() OrdersRequest ordersRequest,
  );
}
