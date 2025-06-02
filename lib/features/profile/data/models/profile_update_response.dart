import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_update_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  final bool status; // Correspond à "status"
  final UserData data; // Correspond à "data"
  final Meta meta; // Correspond à "meta"

  ProfileResponse({
    required this.status,
    required this.data,
    required this.meta,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);
}

@JsonSerializable()
class Meta {
  late final String message;
  final int code;

  Meta({
    required this.message,
    required this.code,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);

  Map<String, dynamic> toJson() => _$MetaToJson(this);
}