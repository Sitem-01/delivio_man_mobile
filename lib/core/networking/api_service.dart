import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_request.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_response.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'api_service.g.dart';
@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService (Dio dio , {String baseUrl}) = _ApiService;

  @POST(ApiConstants.signup)
  Future<SignupErrorResponse> signup(@Body() SignupRequest signupRequest);
  
  
}