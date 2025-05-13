import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_profile_response.dart';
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
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VybmFtZSI6InRlc3QxIiwiZW1haWwiOiJ0ZXN0OTBAdGVzdC5jb20iLCJpYXQiOjE3NDUzMzI5MzN9.RZrg42Wkvr2VvEeTGfpbLa5GugkFFoi-8x_JLnJifI8',
  })
  //get all orders
  @GET(ApiConstants.allOrders)
  Future<OrdersResponse> getAllOrders(
    @Body() OrdersRequest ordersRequest,
  );

  
  @retrofit.GET(ApiConstants.getUserData)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VybmFtZSI6InRlc3QxIiwiZW1haWwiOiJ0ZXN0OTBAdGVzdC5jb20iLCJpYXQiOjE3NDUzMzI5MzN9.RZrg42Wkvr2VvEeTGfpbLa5GugkFFoi-8x_JLnJifI8',
  })
  Future<UserProfileResponse> getUserProfile();

  
  // Logout user
  @POST(ApiConstants.logout)
  Future<void> logout();

  // Delete user account
  @DELETE(ApiConstants.deleteUser)
  Future<void> deleteUserAccount();

  @POST(ApiConstants.updateProfileImage)
  Future<ProfileResponse> updateProfileImage(@Body() FormData formData);

  @PUT(ApiConstants.updateAllData)
  Future<ProfileResponse> updateUserProfile(
      @Body() ProfileUpdateRequest request);
  @PUT(ApiConstants.updatePhone)
  Future<ProfileResponse> updatePhoneNumber(@Body() PhoneUpdateRequest request);
}
