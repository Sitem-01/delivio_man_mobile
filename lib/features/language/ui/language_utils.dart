// fichier: language_utils.dart
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:flutter/material.dart';

String getLanguageNameFromCode(BuildContext context, String code) {
  final Map<String, String> languageMap = {
    "fr": S.of(context).francais,
    "en": S.of(context).anglais,
    "ar": S.of(context).arabe,

  };
  return languageMap[code] ?? code;
}
