// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_password_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewPasswordResponse _$NewPasswordResponseFromJson(Map<String, dynamic> json) =>
    NewPasswordResponse(
      message: json['message'] as String?,
      statut: json['statut'] as bool?,
    );

Map<String, dynamic> _$NewPasswordResponseToJson(
        NewPasswordResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'statut': instance.statut,
    };
