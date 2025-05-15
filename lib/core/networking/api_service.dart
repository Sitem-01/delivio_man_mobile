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
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzAwNzM2LCJleHAiOjE3NDczMDQzMzZ9.Ix2xwFf_O71Tru7kzyEq7gqylcQKAwi7zWiSfDki8uM',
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
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzExODM2LCJleHAiOjE3NDczMTU0MzZ9.lVtCxyxhd5-TeVANQOnp-VQf5BkGP6QKmseduRh2J_g',
  })
  Future<ProfileResponse> getUserData();


  //update password
  @PATCH(ApiConstants.updatePassword)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzA0NTA1LCJleHAiOjE3NDczMDgxMDV9.xy_TzSJu-FMPGecdobuh1wRt3a9Wzf9kjRph_MI2SlI',
  })
  Future<ProfileResponse> updatePassword(
    @Body() PasswordUpdateRequest request,
  );

  //update phone
  @PATCH(ApiConstants.updatePhone)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzAwNzM2LCJleHAiOjE3NDczMDQzMzZ9.Ix2xwFf_O71Tru7kzyEq7gqylcQKAwi7zWiSfDki8uM',
  })
  Future<ProfileResponse> updatePhoneNumber(@Body() PhoneUpdateRequest request);

  //update username
  @PATCH(ApiConstants.updateUsername)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzAwNzM2LCJleHAiOjE3NDczMDQzMzZ9.Ix2xwFf_O71Tru7kzyEq7gqylcQKAwi7zWiSfDki8uM',
  })
  Future<ProfileResponse> updateUsername(@Body() UsernameUpdateRequest request);

  //update email
  @PATCH(ApiConstants.updateEmail)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MTAsImVtYWlsIjoidGVzdDY5QHRlc3QuY29tIiwicm9sZSI6IkRFTElWRVJZIiwiaWF0IjoxNzQ3MzA4MDM2LCJleHAiOjE3NDczMTE2MzZ9.IAka76urfhpif95nYxVDG0aWUDBKNoCkMuOO0aBDAc8',
  })
  Future<ProfileResponse> updateEmail(@Body() EmailUpdateRequest request);
}
