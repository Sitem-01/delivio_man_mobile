// lib/features/language/data/models/language_request.dart
class LanguageRequest {
  final String languageCode;

  LanguageRequest({required this.languageCode});

  Map<String, dynamic> toJson() => {
    'languageCode': languageCode,
  };
}
