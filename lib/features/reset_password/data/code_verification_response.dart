
import 'package:json_annotation/json_annotation.dart';
part 'code_verification_response.g.dart';

@JsonSerializable() 
class CodeVerificationResponse       {

  String? message;
  bool? statut; 

  CodeVerificationResponse({
    this.message,
    this.statut,
  }); 


factory CodeVerificationResponse.fromJson(Map<String, dynamic> json) =>
      _$CodeVerificationResponseFromJson(json);
}