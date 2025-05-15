// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersRequest _$OrdersRequestFromJson(Map<String, dynamic> json) =>
    OrdersRequest(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$OrdersRequestToJson(OrdersRequest instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
