import 'package:json_annotation/json_annotation.dart';

part 'orders_request.g.dart';

@JsonSerializable()
class OrdersRequest {
  @JsonKey(name: 'latitude')
  final double latitude;
  
  @JsonKey(name: 'longitude')
  final double longitude;

  OrdersRequest({
    required this.latitude,
    required this.longitude,
  });

  factory OrdersRequest.fromJson(Map<String, dynamic> json) =>
      _$OrdersRequestFromJson(json);
  Map<String, dynamic> toJson() => _$OrdersRequestToJson(this);
}