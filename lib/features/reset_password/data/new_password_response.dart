
import 'package:json_annotation/json_annotation.dart';
part 'new_password_response.g.dart';
@JsonSerializable()
class NewPasswordResponse {
  String? message;
  bool? statut;

  NewPasswordResponse({this.message, this.statut});

 

  factory NewPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$NewPasswordResponseFromJson(json);
}