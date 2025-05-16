import 'package:json_annotation/json_annotation.dart';

part 'password_update_request.g.dart';

@JsonSerializable()
class PasswordUpdateRequest {
  @JsonKey(name: 'old_password')
  final String oldPassword;

  @JsonKey(name: 'new_password')
  final String? newPassword;
  PasswordUpdateRequest({
    required this.oldPassword,
    required this.newPassword,
  });

  factory PasswordUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$PasswordUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordUpdateRequestToJson(this);
}