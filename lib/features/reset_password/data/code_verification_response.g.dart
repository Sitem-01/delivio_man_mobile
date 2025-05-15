// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code_verification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CodeVerificationResponse _$CodeVerificationResponseFromJson(
        Map<String, dynamic> json) =>
    CodeVerificationResponse(
      message: json['message'] as String?,
      statut: json['statut'] as bool?,
    );

Map<String, dynamic> _$CodeVerificationResponseToJson(
        CodeVerificationResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'statut': instance.statut,
    };
