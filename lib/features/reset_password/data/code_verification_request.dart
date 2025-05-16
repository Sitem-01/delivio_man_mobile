import 'package:json_annotation/json_annotation.dart';

part  'code_verification_request.g.dart';
@JsonSerializable()
class CodeVerificationRequest {

  final String otp;
  final String? email;
  final String? phone;

  CodeVerificationRequest({

    required this.otp,
    this.email,
    this.phone,
  });
  Map<String , dynamic> toJson()=> _$CodeVerificationRequestToJson(this) ;

}