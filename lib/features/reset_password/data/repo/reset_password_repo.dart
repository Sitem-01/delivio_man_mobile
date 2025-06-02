

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../check_email_request.dart';
import '../check_email_response.dart';
import '../code_verification_request.dart';
import '../code_verification_response.dart';
import '../new_password_request.dart';
import '../new_password_response.dart';

class ResetPasswordRepo {
 final ApiService _apiService;

  ResetPasswordRepo(this._apiService);

  Future<ApiResult<CheckEmailResponse>> sendEmailRepo(CheckEmailRequest checkEmailRequest) async {
    try {
     final response = await _apiService.sendEmail(checkEmailRequest);
      return ApiResult.success(response);
      
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
   Future<ApiResult<CodeVerificationResponse>> codeVerificationRepo(CodeVerificationRequest codeVerificationRequest) async {
    try {
     final response = await _apiService.verifyCode(codeVerificationRequest);
      return ApiResult.success(response);
      
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
  }


   }
  Future<ApiResult<NewPasswordResponse>> newPasswordRepo(NewPasswordRequest newPasswordRequest) async {
    try {
     final response = await _apiService.newPassword(newPasswordRequest);
      return ApiResult.success(response);
      
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
}}