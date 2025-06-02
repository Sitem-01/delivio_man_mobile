import 'package:json_annotation/json_annotation.dart';

part 'username_update_request.g.dart';

@JsonSerializable()
class UsernameUpdateRequest {
  @JsonKey(name: 'username')
  final String userName;

  UsernameUpdateRequest({
    required this.userName,
  });

  factory UsernameUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UsernameUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UsernameUpdateRequestToJson(this);
}