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
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6OSwiZW1haWwiOiJ0ZXN0N0B0ZXN0LmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzMxNTkxNSwiZXhwIjoxNzQ3MzE5NTE1fQ._AVZU7g8xt1WLUw3beEQQwcgz6CdgyT4VsEi8yI_Xqo',
  })
  Future<NotificationResponse> getNotification();

  @PATCH(ApiConstants.markAsRead)
  Future<NotificationResponse> markedAsRead(
      @Query("notificationId") int notificationId,
      );


  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6OSwiZW1haWwiOiJ0ZXN0N0B0ZXN0LmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQwNTI4OCwiZXhwIjoxNzQ3NDkxNjg4fQ.N6PHVn67BrtzEAXfMwxVxu8B14D6btqHiPJYZBZoAOg',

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

      );

  // get all profits
  @GET(ApiConstants.profits)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjEsImVtYWlsIjoidGVzdDMwMEB0ZXN0LmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQwNDA2MiwiZXhwIjoxNzQ3NDkwNDYyfQ.6wMNKvpJgUdoF1rRDJbDDKJwTLQN-H-T_uKJAbhkdAY',
  })
  Future<ProfitsResponse> getProfits();



}
