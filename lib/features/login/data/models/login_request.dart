import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart';

@JsonSerializable()
class LoginRequest {
  final String email;
  final String password;
  //final String role; // ✅ Ajout du champ role

  LoginRequest({
    required this.email,
    required this.password,
    //required this.role, // ✅ Ajout dans le constructeur
  });

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}
