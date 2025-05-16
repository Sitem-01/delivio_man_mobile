import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
part 'signup_response.g.dart';

@JsonSerializable()
class SignupErrorResponse {
  final bool status;
  final SignupErrorDetail error;
  final SignupErrorMeta meta;

  SignupErrorResponse({
    required this.status,
    required this.error,
    required this.meta,
  });

  factory SignupErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$SignupErrorResponseFromJson(json);
}

@JsonSerializable()
class SignupErrorDetail {
  final String error;

  SignupErrorDetail({required this.error});

  factory SignupErrorDetail.fromJson(Map<String, dynamic> json) =>
      _$SignupErrorDetailFromJson(json);
}

@JsonSerializable()
class SignupErrorMeta {
  final String message;
  final int code;

  SignupErrorMeta({required this.message, required this.code});

  factory SignupErrorMeta.fromJson(Map<String, dynamic> json) =>
      _$SignupErrorMetaFromJson(json);
}