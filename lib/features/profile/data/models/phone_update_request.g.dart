// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneUpdateRequest _$PhoneUpdateRequestFromJson(Map<String, dynamic> json) =>
    PhoneUpdateRequest(
      phoneNumber: json['phoneNumber'] as String,
      countryCode: json['countryCode'] as String,
    );

Map<String, dynamic> _$PhoneUpdateRequestToJson(PhoneUpdateRequest instance) =>
    <String, dynamic>{
      'phoneNumber': instance.phoneNumber,
      'countryCode': instance.countryCode,
    };
