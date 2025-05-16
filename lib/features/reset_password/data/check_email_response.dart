import 'package:json_annotation/json_annotation.dart';
part 'check_email_response.g.dart';
@JsonSerializable()
class CheckEmailResponse {
  final String? message;
  final bool? statut;

  CheckEmailResponse({this.message, this.statut});

   factory CheckEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckEmailResponseFromJson(json);


}