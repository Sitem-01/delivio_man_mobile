import 'package:json_annotation/json_annotation.dart';

part 'user_data.g.dart';

@JsonSerializable()
class UserData {
  final int? id;

  @JsonKey(name: "username")
  final String? username;

  @JsonKey(name: "first_name")
  final String? firstName;

  @JsonKey(name: "last_name")
  final String? lastName;

  final String? email;

  final String? phone;

  final String? adresse;

  @JsonKey(name: "image_url")
  final String? profileImage;

  final String? createdAt;
  final String? updatedAt;
  final String? role;
  final bool? isActive;

  @JsonKey(name: "refresh_token")
  final String? refreshToken;

  final String? token;

  UserData({
    this.id,
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.adresse,
    this.profileImage,
    this.createdAt,
    this.updatedAt,
    this.role,
    this.isActive,
    this.refreshToken,
    this.token,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}