import 'package:json_annotation/json_annotation.dart';
import 'user_data.dart';

part 'user_profile_response.g.dart';

@JsonSerializable()
class UserProfileResponse {
  final bool status;
  final UserData data;
  final Map<String, dynamic>? meta;

  UserProfileResponse({
    required this.status,
    required this.data,
    this.meta,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileResponseToJson(this);
}
