import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:dio/dio.dart';
import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/profile/data/models/email_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/password_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:delivio_delivery_man/features/profile/data/models/username_update_request.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_error_model.dart';
import '../models/photo_update_request.dart';

class ProfileRepository {
  final ApiService _apiService;
  final Dio _dio;

  ProfileRepository(this._apiService , this._dio);

  Future<ApiResult<ProfileResponse>> getUserData() async {
    try {
      final response = await _apiService.getUserData();
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<ProfileResponse>> updatePhoneNumber(PhoneUpdateRequest phoneUpdateRequest) async {
    try {
     
      final response = await _apiService.updatePhoneNumber(phoneUpdateRequest);
      return ApiResult.success(response);
    } on DioException catch (e) {
      return ApiResult.failure(e.response?.data['message'] ?? 'Phone update failed');
    }
  }

  Future<ApiResult<ProfileResponse>> updateUsername(UsernameUpdateRequest usernameUpdateRequest) async {
    try {
      
      final response = await _apiService.updateUsername(usernameUpdateRequest);
      return ApiResult.success(response);
    } on DioException catch (e) {
      return ApiResult.failure(e.response?.data['message'] ?? 'Username update failed');
    }
  }

  Future<ApiResult<ProfileResponse>> updateEmail(String newEmail) async {
    try {
      final request = EmailUpdateRequest(newEmail: newEmail);
      final response = await _apiService.updateEmail(request);
      return ApiResult.success(response);
    } on DioException catch (e) {
      return ApiResult.failure(e.response?.data['message'] ?? 'Email update failed');
    }
  }

  Future<ApiResult<ProfileResponse>> updatePassword({required String oldPassword, required String newPassword}) async {
    try {
      final request = PasswordUpdateRequest(oldPassword: oldPassword, newPassword: newPassword);
      final response = await _apiService.updatePassword(request);
      return ApiResult.success(response);
    } on DioException catch (e) {
      return ApiResult.failure(e.response?.data['message'] ?? 'Password update failed');
    }
  }
  Future<ApiResult<UserData>> updateImage(PhotoUpdateRequest photoUpdateRequest) async {
    try {
      final file = photoUpdateRequest.profile;
      final mimeType = lookupMimeType(file!.path);

      if (mimeType == null || (!mimeType.startsWith('image/') && !mimeType.startsWith('video/'))) {
        return ApiResult.failure(ApiErrorHandler.handle( 
          "Invalid file type. Only images and videos are allowed."
        ));
      }

      final formData = FormData.fromMap({
        "profile": await MultipartFile.fromFile(
          file!.path,
          filename: "profile.${file.path.split('.').last}",
          contentType: MediaType.parse(mimeType),
        ),
        
      });
      const token ="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjQsImVtYWlsIjoiYW1yaS5zbGltQHlhaG9vLmNvbSIsInJvbGUiOiJERUxJVkVSWSIsImlhdCI6MTc0NzQ5Mzg0NiwiZXhwIjoxNzQ4MDk4NjQ2fQ.I_AmNvY60cGwuKYS5fbIJnrvf-gikyxQzRy9-Apv0HE";
      final response = await _dio.patch(
        "https://d1b4-2c0f-f698-41c7-14de-f97a-f648-537a-54a6.ngrok-free.app/api/v1/delivery-man/update-profile-image",
        
        data: formData,
        options: Options(contentType: "multipart/form-data" , headers: {'Authorization': 'Bearer $token',}),
      );

      return ApiResult.success(UserData.fromJson(response.data));
    } on DioException catch (e) {
      if (e is DioException) {
    print("🛑 DioException: ${e.response?.statusCode} - ${e.response?.data}");
    return ApiResult.failure(ApiErrorHandler.handle(e));
  }
  return ApiResult.failure(ApiErrorHandler.handle(e));
    } catch (e) {
      print("🛑 Erreur inattendue: $e");
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}