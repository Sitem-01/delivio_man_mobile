

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

class LoginRepo {
  final ApiService _apiService;

  LoginRepo(this._apiService);

  Future<ApiResult<LoginResponse>> login(LoginRequest loginRequest) async {
    try {
      final response = await _apiService.login(loginRequest);

      print("🔐 Login status: ${response.status}");
      if (response.status == true) {
        return ApiResult.success(response);
      } else {
        return ApiResult.failure(response.message ?? "Mot de passe incorrect !");
      }
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

}