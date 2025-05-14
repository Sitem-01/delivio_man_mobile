import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

part 'signup_request.g.dart';

@JsonSerializable()
class SignupRequest {
  @JsonKey(name: 'username')
  final String userName;
  final String email;
  final String password;
  final String role;
  @JsonKey(name: 'fcm_token')
  final String fcmToken;
  @JsonKey(name: 'phone_number')
  final String phoneNumber;
  @JsonKey(name: 'language_key')
  final String languageKey;
  final String firstName;
  final String lastName;
  final String adresse;
 
  @JsonKey( ignore: true, )
  final File ? profile;

  SignupRequest({
    required this.userName,
    required this.email,
    required this.password,
    required this.role,
    required this.fcmToken,
    required this.phoneNumber,
    required this.languageKey,
    required this.firstName,
    required this.lastName,
    required this.adresse,
    this.profile,
  });

  

  
  Map<String, dynamic> toJson() => _$SignupRequestToJson(this);

/*   // Fonction de conversion statique
  static File? _fileConverterFromJson(String? json) {
    return FileConverter().fromJson(json);
  }

  // Fonction de conversion statique
  static String? _fileConverterToJson(File? file) {
    return FileConverter().toJson(file);
  } */
}
