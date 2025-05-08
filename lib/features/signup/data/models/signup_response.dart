import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
part 'signup_response.g.dart';

@JsonSerializable()
class SignupResponse {
  final String id;
  final String name;
  final String email;
  final String phone;
  @JsonKey(name: 'profile_photo')
  final String profilePhotoUrl;
  final String token;

  SignupResponse({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profilePhotoUrl,
    required this.token,
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) => _$SignupResponseFromJson(json);
}