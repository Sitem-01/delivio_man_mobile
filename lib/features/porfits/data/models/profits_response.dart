import 'package:freezed_annotation/freezed_annotation.dart';

part 'profits_response.freezed.dart';
part 'profits_response.g.dart';

@freezed
class ProfitsResponse with _$ProfitsResponse {
  factory ProfitsResponse({
    required bool status,
    required List<ProfitItem> data,
    required ProfitsMeta meta,
  }) = _ProfitsResponse;

  factory ProfitsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfitsResponseFromJson(json);
}

@freezed
class ProfitItem with _$ProfitItem {
  factory ProfitItem({
    required int id,
    @JsonKey(name: 'restaurant_id') required int restaurantId,
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'deliveryMan_id') required int deliveryManId,
    required double profit,
    required String createdAt,
  }) = _ProfitItem;

  factory ProfitItem.fromJson(Map<String, dynamic> json) =>
      _$ProfitItemFromJson(json);
}

@freezed
class ProfitsMeta with _$ProfitsMeta {
  factory ProfitsMeta({
    required String message,
    required int code,
  }) = _ProfitsMeta;

  factory ProfitsMeta.fromJson(Map<String, dynamic> json) =>
      _$ProfitsMetaFromJson(json);
}