// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignupErrorResponse _$SignupErrorResponseFromJson(Map<String, dynamic> json) =>
    SignupErrorResponse(
      status: json['status'] as bool,
      error: SignupErrorDetail.fromJson(json['error'] as Map<String, dynamic>),
      meta: SignupErrorMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignupErrorResponseToJson(
        SignupErrorResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'error': instance.error,
      'meta': instance.meta,
    };

SignupErrorDetail _$SignupErrorDetailFromJson(Map<String, dynamic> json) =>
    SignupErrorDetail(
      error: json['error'] as String,
    );

Map<String, dynamic> _$SignupErrorDetailToJson(SignupErrorDetail instance) =>
    <String, dynamic>{
      'error': instance.error,
    };

SignupErrorMeta _$SignupErrorMetaFromJson(Map<String, dynamic> json) =>
    SignupErrorMeta(
      message: json['message'] as String,
      code: (json['code'] as num).toInt(),
    );

Map<String, dynamic> _$SignupErrorMetaToJson(SignupErrorMeta instance) =>
    <String, dynamic>{
      'message': instance.message,
      'code': instance.code,
    };
