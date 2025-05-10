// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignupRequest _$SignupRequestFromJson(Map<String, dynamic> json) =>
    SignupRequest(
      email: json['email'] as String,
      password: json['password'] as String,
      firstName: json['firstName'] as String,
      phone: json['phone'] as String,
      languageCode: json['languageCode'] as String,
      lastName: json['lastName'] as String,
      countryCode: json['countryCode'] as String,
      role: json['role'] as String,
      profile: SignupRequest._fileFromJson(json['profile'] as String?),
    );

Map<String, dynamic> _$SignupRequestToJson(SignupRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'languageCode': instance.languageCode,
      'countryCode': instance.countryCode,
      'phone': instance.phone,
      'role': instance.role,
      'profile': SignupRequest._fileToJson(instance.profile),
    };
