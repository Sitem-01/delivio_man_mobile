import 'package:json_annotation/json_annotation.dart';
part 'new_password_request.g.dart';
@JsonSerializable()
class NewPasswordRequest {
  @JsonKey(name: 'new_password')
  String? password;
  String? email;

  NewPasswordRequest({
    this.password,
    this.email,
  });


  Map<String , dynamic> toJson()=> _$NewPasswordRequestToJson(this) ;




}