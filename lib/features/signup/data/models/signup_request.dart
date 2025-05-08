import 'dart:io';

import 'package:json_annotation/json_annotation.dart';
part'signup_request.g.dart' ;

@JsonSerializable()
class SignupRequest {
  final String email ;
  final String password ;
  final String firstName;
  final String lastName;
  final String languageCode;
  final String countryCode;
  final String phone;

  @JsonKey(fromJson: _fileFromJson, toJson: _fileToJson)
  final File? imageFile;


  SignupRequest({ required this.email , required this.password ,
  required this.firstName, required this.phone , required this.languageCode,
    required this.lastName , required this.countryCode , this.imageFile });

  Map<String , dynamic> toJson()=> _$SignupRequestToJson(this) ;

  static File? _fileFromJson(String? path) => path != null ? File(path) : null;
  static String? _fileToJson(File? file) => file?.path;
}