import 'package:delivio_delivery_man/core/networking/api_constants.dart';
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
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjEsImVtYWlsIjoidGVzdDMwMEB0ZXN0LmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzMwMjg1MywiZXhwIjoxNzQ3MzA2NDUzfQ.gI4OiMIVyzXfLDgYtDZklOWcQQCYLSOnWL8XjS9BjdY',
  })
  //get all orders
  @GET(ApiConstants.allOrders)
  Future<OrdersResponse> getAllOrders(
    @Body() OrdersRequest ordersRequest,
      );

  // get all profits
  @GET(ApiConstants.profits)
  @retrofit.Headers({
    'Content-Type': 'application/json',
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjEsImVtYWlsIjoidGVzdDMwMEB0ZXN0LmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQwNDA2MiwiZXhwIjoxNzQ3NDkwNDYyfQ.6wMNKvpJgUdoF1rRDJbDDKJwTLQN-H-T_uKJAbhkdAY',
  })
  Future<ProfitsResponse> getProfits();


}
