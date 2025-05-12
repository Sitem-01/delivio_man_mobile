

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  bool? status;
  String? message;
  @JsonKey(name: 'response')
  UserData? userData;

  LoginResponse({
    this.status,
    this.message,
    this.userData,
  });
  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}
@JsonSerializable()
class UserData {
  String? token;
  @JsonKey(name: 'first_name')
  String? firstName;
  @JsonKey(name: 'last_name')
  String? lastName;

  String? phone;
  String? email;
  @JsonKey(name: 'language_code')
  String? languageCode;
  @JsonKey(name: 'country_code')
  String? countryCode;
  UserData({
    this.token,
    this.firstName,
    this.lastName,
    this.phone,
    this.email,
    this.languageCode,
    this.countryCode,
  });
   factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}

