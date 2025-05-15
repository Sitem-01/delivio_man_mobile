import 'package:json_annotation/json_annotation.dart';

part 'orders_response.g.dart';

@JsonSerializable()
class OrdersResponse {
  final bool  status;
  final List<Order> data;
  final Meta meta;

  OrdersResponse({
    required this.status,
    required this.data,
    required this.meta,
  });

  factory OrdersResponse.fromJson(Map<String, dynamic> json) =>
      _$OrdersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersResponseToJson(this);
}

@JsonSerializable()
class Order {
  final int id;
  final int userId;
  final int restaurantId;
  final String paymentMethod;
  final double deliveryFee;
  final double totalAmount;
  final String address;
  final double amountPaid;
  final int quantity;
  final String paymentStatus;
  final String status;
  final String createdAt;
  final String updatedAt;
  final bool isArchived;
  final int? deliveryManId;
  final Restaurant restaurant;

  Order({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.paymentMethod,
    required this.deliveryFee,
    required this.totalAmount,
    required this.address,
    required this.amountPaid,
    required this.quantity,
    required this.paymentStatus,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.isArchived,
    required this.deliveryManId,
    required this.restaurant,
  });

  factory Order.fromJson(Map<String, dynamic> json) =>
      _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);
}

@JsonSerializable()
class Restaurant {
  final int id;
  final int userId;
  final String? label;

  @JsonKey(name: 'restaurant_address')
  final String? restaurantAddress;

  @JsonKey(name: 'restaurant_description')
  final String? restaurantDescription;

  @JsonKey(name: 'restaurant_email')
  final String? restaurantEmail;

  @JsonKey(name: 'restaurant_location')
  final RestaurantLocation restaurantLocation;

  @JsonKey(name: 'restaurant_logo')
  final String? restaurantLogo;

  @JsonKey(name: 'restaurant_name')
  final String? restaurantName;

  @JsonKey(name: 'restaurant_phone')
  final String? restaurantPhone;

  @JsonKey(defaultValue: false)
  final bool hasBranch;

  @JsonKey(name: 'has_promotion')
  final bool? hasPromotion;

  final String? promotionDescription;

  @JsonKey(name: 'promotion_value')
  final int? promotionValue;

  final int? rating;
  final bool? isAvailable;

  @JsonKey(defaultValue: {})
  final Map<String, dynamic> availableTimes;

  @JsonKey(name: 'approximate_delivery_time')
  final int? approximateDeliveryTime;

  @JsonKey(name: 'delivery_price')
  final int? deliveryPrice;

  Restaurant({
    required this.id,
    required this.userId,
    this.label,
    this.restaurantAddress,
    this.restaurantDescription,
    this.restaurantEmail,
    required this.restaurantLocation,
    this.restaurantLogo,
    this.restaurantName,
    this.restaurantPhone,
    required this.hasBranch,
    this.hasPromotion,
    this.promotionDescription,
    this.promotionValue,
    this.rating,
    this.isAvailable,
    this.availableTimes = const {},
    this.approximateDeliveryTime,
    this.deliveryPrice,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) =>
      _$RestaurantFromJson(json);

  Map<String, dynamic> toJson() => _$RestaurantToJson(this);
}

@JsonSerializable()
class RestaurantLocation {
  @JsonKey(fromJson: _toDouble)
  final double lat;

  @JsonKey(fromJson: _toDouble)
  final double lng;

  RestaurantLocation({required this.lat, required this.lng});

  factory RestaurantLocation.fromJson(Map<String, dynamic> json) =>
      _$RestaurantLocationFromJson(json);

  Map<String, dynamic> toJson() => _$RestaurantLocationToJson(this);

  static double _toDouble(dynamic value) => (value as num).toDouble();
}

@JsonSerializable()
class Meta {
  final String? message;
  final int code;

  Meta({required this.message, required this.code});

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}
