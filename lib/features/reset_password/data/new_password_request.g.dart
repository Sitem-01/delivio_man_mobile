// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewPasswordRequest _$NewPasswordRequestFromJson(Map<String, dynamic> json) =>
    NewPasswordRequest(
      password: json['new_password'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$NewPasswordRequestToJson(NewPasswordRequest instance) =>
    <String, dynamic>{
      'new_password': instance.password,
      'email': instance.email,
    };
