
import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/profile/data/models/phone_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_request.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:dio/dio.dart';

class ProfileRepository {
  final ApiService _apiService;

  ProfileRepository(this._apiService);

  Future<ApiResult<UserData>> getUserProfile() async {
    try {
      final response = await _apiService.getUserProfile();
      print('++++++++++++++++++++++++++');
      print(response.data.phone); // <- ici ça devrait marcher maintenant
      print('++++++++++++++++++++++++++');

      return ApiResult.success(response.data);
        } catch (e) {
      return ApiResult.failure(e.toString());
    }
  }



  Future<UserData> updateUserProfile(ProfileUpdateRequest request) async {
    try {
      final response = await _apiService.updateUserProfile(request);
      if (response.status) {
        return response.data;
      }
      throw Exception(response.meta.message);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  Future<UserData> updatePhoneNumber(String phoneNumber, String countryCode) async {
    try {
      final request = PhoneUpdateRequest(
        phoneNumber: phoneNumber,
        countryCode: countryCode,
      );
      final response = await _apiService.updatePhoneNumber(request);
      if (response.status) {
        return response.data;
      }
      throw Exception(response.meta.message);
    } catch (e) {
      throw Exception('Failed to update phone number: $e');
    }
  }

  

  Future<UserData> updateProfileImage(String imagePath) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imagePath),
      });
      final response = await _apiService.updateProfileImage(formData);
      if (response.status) {
        return response.data;
      }
      throw Exception(response.meta.message);
    } catch (e) {
      throw Exception('Failed to update profile image: $e');
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.logout();
    } catch (e) {
      throw Exception('Failed to logout: $e');
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _apiService.deleteUserAccount();
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }
}