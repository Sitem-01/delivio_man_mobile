import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/email_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/password_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/username_update_request.dart';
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
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjI5OTA5LCJleHAiOjE3NDcyMzM1MDl9.b6n9a8Ap76b9T8jBrdQatraeXA_OwgQTuRTS1ihcJMo',
  })
  //get all orders
  @GET(ApiConstants.allOrders)
  Future<OrdersResponse> getAllOrders(
    @Body() OrdersRequest ordersRequest,
  );

  //get user data
  @GET(ApiConstants.getUserData)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjM3NDI5LCJleHAiOjE3NDcyNDEwMjl9.3uokSqt-PjFy0iiqAq4lm-pgnSqGdQty2Qb3qwVp-tM',
  })
  Future<ProfileResponse> getUserData();


  //update password
  @PUT(ApiConstants.updatePassword)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjI5OTA5LCJleHAiOjE3NDcyMzM1MDl9.b6n9a8Ap76b9T8jBrdQatraeXA_OwgQTuRTS1ihcJMo',
  })
  Future<ProfileResponse> updatePassword(
    @Body() PasswordUpdateRequest request,
  );

  //update phone
  @PUT(ApiConstants.updatePhone)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjI5OTA5LCJleHAiOjE3NDcyMzM1MDl9.b6n9a8Ap76b9T8jBrdQatraeXA_OwgQTuRTS1ihcJMo',
  })
  Future<ProfileResponse> updatePhoneNumber(@Body() PhoneUpdateRequest request);

  //update username
  @PUT(ApiConstants.updateUsername)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjI5OTA5LCJleHAiOjE3NDcyMzM1MDl9.b6n9a8Ap76b9T8jBrdQatraeXA_OwgQTuRTS1ihcJMo',
  })
  Future<ProfileResponse> updateUsername(@Body() UsernameUpdateRequest request);

  //update email
  @PUT(ApiConstants.updateEmail)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MjI5OTA5LCJleHAiOjE3NDcyMzM1MDl9.b6n9a8Ap76b9T8jBrdQatraeXA_OwgQTuRTS1ihcJMo',
  })
  Future<ProfileResponse> updateEmail(@Body() EmailUpdateRequest request);
}
