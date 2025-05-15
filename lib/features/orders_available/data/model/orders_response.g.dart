// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersResponse _$OrdersResponseFromJson(Map<String, dynamic> json) =>
    OrdersResponse(
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: Meta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrdersResponseToJson(OrdersResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'meta': instance.meta,
    };

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      restaurantId: (json['restaurantId'] as num).toInt(),
      paymentMethod: json['paymentMethod'] as String,
      deliveryFee: (json['deliveryFee'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      address: json['address'] as String,
      amountPaid: (json['amountPaid'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      paymentStatus: json['paymentStatus'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      isArchived: json['isArchived'] as bool,
      deliveryManId: (json['deliveryManId'] as num?)?.toInt(),
      restaurant:
          Restaurant.fromJson(json['restaurant'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'restaurantId': instance.restaurantId,
      'paymentMethod': instance.paymentMethod,
      'deliveryFee': instance.deliveryFee,
      'totalAmount': instance.totalAmount,
      'address': instance.address,
      'amountPaid': instance.amountPaid,
      'quantity': instance.quantity,
      'paymentStatus': instance.paymentStatus,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'isArchived': instance.isArchived,
      'deliveryManId': instance.deliveryManId,
      'restaurant': instance.restaurant,
    };

Restaurant _$RestaurantFromJson(Map<String, dynamic> json) => Restaurant(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      label: json['label'] as String?,
      restaurantAddress: json['restaurant_address'] as String?,
      restaurantDescription: json['restaurant_description'] as String?,
      restaurantEmail: json['restaurant_email'] as String?,
      restaurantLocation: RestaurantLocation.fromJson(
          json['restaurant_location'] as Map<String, dynamic>),
      restaurantLogo: json['restaurant_logo'] as String?,
      restaurantName: json['restaurant_name'] as String?,
      restaurantPhone: json['restaurant_phone'] as String?,
      hasBranch: json['hasBranch'] as bool? ?? false,
      hasPromotion: json['has_promotion'] as bool?,
      promotionDescription: json['promotionDescription'] as String?,
      promotionValue: (json['promotion_value'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toInt(),
      isAvailable: json['isAvailable'] as bool?,
      availableTimes: json['availableTimes'] as Map<String, dynamic>? ?? {},
      approximateDeliveryTime:
          (json['approximate_delivery_time'] as num?)?.toInt(),
      deliveryPrice: (json['delivery_price'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RestaurantToJson(Restaurant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'label': instance.label,
      'restaurant_address': instance.restaurantAddress,
      'restaurant_description': instance.restaurantDescription,
      'restaurant_email': instance.restaurantEmail,
      'restaurant_location': instance.restaurantLocation,
      'restaurant_logo': instance.restaurantLogo,
      'restaurant_name': instance.restaurantName,
      'restaurant_phone': instance.restaurantPhone,
      'hasBranch': instance.hasBranch,
      'has_promotion': instance.hasPromotion,
      'promotionDescription': instance.promotionDescription,
      'promotion_value': instance.promotionValue,
      'rating': instance.rating,
      'isAvailable': instance.isAvailable,
      'availableTimes': instance.availableTimes,
      'approximate_delivery_time': instance.approximateDeliveryTime,
      'delivery_price': instance.deliveryPrice,
    };

RestaurantLocation _$RestaurantLocationFromJson(Map<String, dynamic> json) =>
    RestaurantLocation(
      lat: RestaurantLocation._toDouble(json['lat']),
      lng: RestaurantLocation._toDouble(json['lng']),
    );

Map<String, dynamic> _$RestaurantLocationToJson(RestaurantLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };

Meta _$MetaFromJson(Map<String, dynamic> json) => Meta(
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
    );

Map<String, dynamic> _$MetaToJson(Meta instance) => <String, dynamic>{
      'message': instance.message,
      'code': instance.code,
    };
