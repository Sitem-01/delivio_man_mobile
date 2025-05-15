// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code_verification_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CodeVerificationRequest _$CodeVerificationRequestFromJson(
        Map<String, dynamic> json) =>
    CodeVerificationRequest(
      otp: json['otp'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$CodeVerificationRequestToJson(
        CodeVerificationRequest instance) =>
    <String, dynamic>{
      'otp': instance.otp,
      'email': instance.email,
      'phone': instance.phone,
    };
