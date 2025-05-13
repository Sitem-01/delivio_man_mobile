import 'package:json_annotation/json_annotation.dart';

part 'phone_update_request.g.dart';

@JsonSerializable()
class PhoneUpdateRequest {
  final String phoneNumber;
  final String countryCode;

  PhoneUpdateRequest({
    required this.phoneNumber,
    required this.countryCode,
  });

  factory PhoneUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneUpdateRequestToJson(this);
}
