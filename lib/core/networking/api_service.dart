import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/email_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/password_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:delivio_delivery_man/features/profile/data/models/username_update_request.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_request.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_response.dart';


import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/retrofit.dart' as retrofit;

import '../../features/login/data/models/login_request.dart';
import '../../features/login/data/models/login_response.dart';
import '../../features/notifcation/data/model/notification_response.dart';
import '../../features/porfits/data/models/profits_response.dart';
import '../../features/reset_password/data/check_email_request.dart';
import '../../features/reset_password/data/check_email_response.dart';
import '../../features/reset_password/data/code_verification_request.dart';
import '../../features/reset_password/data/code_verification_response.dart';
import '../../features/reset_password/data/new_password_request.dart';
import '../../features/reset_password/data/new_password_response.dart';

import 'package:delivio_delivery_man/features/orders_available/data/model/orders_request.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService (Dio dio , {String baseUrl}) = _ApiService;

  @POST(ApiConstants.signup)
  Future<SignupErrorResponse> signup(@Body() SignupRequest signupRequest);

  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequest loginRequest);

  @PATCH(ApiConstants.newPassword)
  Future<NewPasswordResponse> newPassword(@Body() NewPasswordRequest request);

  @POST(ApiConstants.verifyCode)
  Future<CodeVerificationResponse> verifyCode(
      @Body() CodeVerificationRequest request);

  @POST(ApiConstants.sendEmail)
  Future<CheckEmailResponse> sendEmail(@Body() CheckEmailRequest request);



  @retrofit.GET(ApiConstants.getNotification)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<NotificationResponse> getNotification();

  @PATCH(ApiConstants.markAsRead)
  Future<NotificationResponse> markedAsRead(
      @Query("notificationId") int notificationId,
      );


  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',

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
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfileResponse> getUserData();


  //update password
  @PATCH(ApiConstants.updatePassword)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfileResponse> updatePassword(
    @Body() PasswordUpdateRequest request,
  );

  //update phone
  @PATCH(ApiConstants.updatePhone)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfileResponse> updatePhoneNumber(@Body() PhoneUpdateRequest request);

  //update username
  @PATCH(ApiConstants.updateUsername)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfileResponse> updateUsername(@Body() UsernameUpdateRequest request);

  //update email
  @PATCH(ApiConstants.updateEmail)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization':
        'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfileResponse> updateEmail(@Body() EmailUpdateRequest request);



  // get all profits
  @GET(ApiConstants.profits)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE',
  })
  Future<ProfitsResponse> getProfits();



}
