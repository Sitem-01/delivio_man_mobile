
import 'package:json_annotation/json_annotation.dart';
part'check_email_request.g.dart';
@JsonSerializable()
class CheckEmailRequest {
  String email;

  CheckEmailRequest({required this.email});

 Map<String , dynamic> toJson()=> _$CheckEmailRequestToJson(this) ;
}