// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profits_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfitsResponseImpl _$$ProfitsResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfitsResponseImpl(
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => ProfitItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: ProfitsMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ProfitsResponseImplToJson(
        _$ProfitsResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'meta': instance.meta,
    };

_$ProfitItemImpl _$$ProfitItemImplFromJson(Map<String, dynamic> json) =>
    _$ProfitItemImpl(
      id: (json['id'] as num).toInt(),
      restaurantId: (json['restaurant_id'] as num).toInt(),
      orderId: (json['order_id'] as num).toInt(),
      deliveryManId: (json['deliveryMan_id'] as num).toInt(),
      profit: (json['profit'] as num).toDouble(),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$$ProfitItemImplToJson(_$ProfitItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'restaurant_id': instance.restaurantId,
      'order_id': instance.orderId,
      'deliveryMan_id': instance.deliveryManId,
      'profit': instance.profit,
      'createdAt': instance.createdAt,
    };

_$ProfitsMetaImpl _$$ProfitsMetaImplFromJson(Map<String, dynamic> json) =>
    _$ProfitsMetaImpl(
      message: json['message'] as String,
      code: (json['code'] as num).toInt(),
    );

Map<String, dynamic> _$$ProfitsMetaImplToJson(_$ProfitsMetaImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'code': instance.code,
    };
