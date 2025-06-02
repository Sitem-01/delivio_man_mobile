import 'dart:io';

import 'package:delivio_delivery_man/core/networking/api_error_handler.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../../../core/helpers/app_string.dart';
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
        return ApiResult.failure(ApiErrorHandler.handle("Invalid file type. Only images and videos are allowed."));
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
    return ApiResult.failure(ApiErrorHandler.handle(e));
  }
  return ApiResult.failure(ApiErrorHandler.handle(e));
    } on SocketException {
      print("🛑 Erreur de connexion : Vérifiez votre connexion Internet");
      return ApiResult.failure(ApiErrorHandler.handle(SocketException));
    } on FormatException {
      print("🛑 Erreur de format : Réponse du serveur invalide");
      return ApiResult.failure(ApiErrorHandler.handle(FormatException));
    } catch (e) {
      print("🛑 Erreur inattendue: $e");
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
