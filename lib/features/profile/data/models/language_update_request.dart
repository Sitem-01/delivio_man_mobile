import 'package:json_annotation/json_annotation.dart';

part 'language_update_request.g.dart';

@JsonSerializable()
class LanguageUpdateRequest {
  final String languageCode;

  LanguageUpdateRequest({
    required this.languageCode,
  });

  factory LanguageUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$LanguageUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageUpdateRequestToJson(this);
}