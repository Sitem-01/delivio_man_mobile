import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/profile/data/models/email_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/password_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:delivio_delivery_man/features/profile/data/models/username_update_request.dart';
import 'package:dio/dio.dart';

class ProfileRepository {
  final ApiService _apiService;

  ProfileRepository(this._apiService);

  Future<ApiResult<UserData>> getUserData() async {
    try {
      final response = await _apiService.getUserData();
      return ApiResult.success(response.data);
    } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }

  Future<UserData> updatePhoneNumber(
      String phoneNumber, String countryCode) async {
    try {
      final request = PhoneUpdateRequest(
        phoneNumber: phoneNumber,
        countryCode: countryCode,
      );
      final response = await _apiService.updatePhoneNumber(request);
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Phone update failed');
    }
  }

  Future<UserData> updateUsername(String newUsername) async {
    try {
      final request = UsernameUpdateRequest(username: newUsername);
      final response = await _apiService.updateUsername(request);
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Username update failed');
    }
  }

  Future<UserData> updateEmail(String newEmail) async {
    try {
      final request = EmailUpdateRequest(newEmail: newEmail);
      final response = await _apiService.updateEmail(request);
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Email update failed');
    }
  }

  Future<UserData> updatePassword(
      {required String oldPassword, required String newPassword}) async {
    try {
      final request = PasswordUpdateRequest(
          oldPassword: oldPassword, newPassword: newPassword);
      final response = await _apiService.updatePassword(request);
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Password update failed');
    }
  }
}
