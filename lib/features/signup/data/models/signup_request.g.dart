// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignupRequest _$SignupRequestFromJson(Map<String, dynamic> json) =>
    SignupRequest(
      userName: json['username'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      role: json['role'] as String,
      fcmToken: json['fcm_token'] as String,
      phoneNumber: json['phone_number'] as String,
      languageKey: json['language_key'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      adresse: json['adresse'] as String,
    );

Map<String, dynamic> _$SignupRequestToJson(SignupRequest instance) =>
    <String, dynamic>{
      'username': instance.userName,
      'email': instance.email,
      'password': instance.password,
      'role': instance.role,
      'fcm_token': instance.fcmToken,
      'phone_number': instance.phoneNumber,
      'language_key': instance.languageKey,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'adresse': instance.adresse,
    };
