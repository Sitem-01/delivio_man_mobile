import 'dart:io';

import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../models/signup_request.dart';
import '../models/signup_response.dart';


class SignupRepo {
  final Dio _dio;

  SignupRepo(this._dio);

  Future<ApiResult<SignupErrorResponse>> signup(SignupRequest req) async {
    try {
      final file = req.profile;
      final mimeType = lookupMimeType(file!.path);

      if (mimeType == null || (!mimeType.startsWith('image/') && !mimeType.startsWith('video/'))) {
        return ApiResult.failure("Type de fichier invalide. Seules les images et vidéos sont acceptées.");
      }

      final formData = FormData.fromMap({
        "profile": await MultipartFile.fromFile(
          file!.path,
          filename: "profile.${file.path.split('.').last}",
          contentType: MediaType.parse(mimeType),
        ),
        "username": req.userName,
        "email": req.email,
        "password": req.password,
        "role": req.role,
        "fcm_token": req.fcmToken,
        "phone_number": req.phoneNumber,
        "language_key": req.languageKey,
        "first_name": req.firstName,
        "last_name": req.lastName,
        "adresse": req.adresse,
      });

      final response = await _dio.post(
        "https://d1b4-2c0f-f698-41c7-14de-f97a-f648-537a-54a6.ngrok-free.app/api/v1/delivery-man/signup",
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      );

      return ApiResult.success(SignupErrorResponse.fromJson(response.data));
    } on DioException catch (e) {
      if (e is DioException) {
    print("🛑 DioException: ${e.response?.statusCode} - ${e.response?.data}");
    return ApiResult.failure("Erreur ${e.response?.statusCode} : ${e.response?.data}");
  }
  return ApiResult.failure("Erreur inattendue : $e");
    } catch (e) {
      print("🛑 Erreur inattendue: $e");
      return ApiResult.failure("Erreur inattendue : $e");
    }
  }
}
