import 'package:json_annotation/json_annotation.dart';

part 'phone_update_request.g.dart';

@JsonSerializable()
class PhoneUpdateRequest {
  final String phone;
  

  PhoneUpdateRequest({
    required this.phone,
    
  });

  factory PhoneUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneUpdateRequestToJson(this);
}
