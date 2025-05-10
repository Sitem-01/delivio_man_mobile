import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_request.dart';
import 'package:delivio_delivery_man/features/signup/data/models/signup_response.dart';

class SignupRepo {
  final ApiService _apiService;

  SignupRepo(this._apiService);

  /// Appelle la méthode multipart définie dans ApiService
  Future<ApiResult<SignupErrorResponse>> signup(SignupRequest req) async {
    try {
      final response = await _apiService.signup(req);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }
}
