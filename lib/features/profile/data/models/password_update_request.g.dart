// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordUpdateRequest _$PasswordUpdateRequestFromJson(
        Map<String, dynamic> json) =>
    PasswordUpdateRequest(
      oldPassword: json['old_password'] as String,
      newPassword: json['new_password'] as String?,
    );

Map<String, dynamic> _$PasswordUpdateRequestToJson(
        PasswordUpdateRequest instance) =>
    <String, dynamic>{
      'old_password': instance.oldPassword,
      'new_password': instance.newPassword,
    };
