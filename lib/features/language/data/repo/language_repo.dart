// lib/features/language/data/repo/language_repo.dart

import 'package:delivio_delivery_man/core/networking/api_service.dart';
import 'package:delivio_delivery_man/features/language/data/models/language_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

// features/language/data/repo/language_repo.dart
class LanguageRepo {
  final ApiService _apiService;
  final SharedPreferences _prefs;

  LanguageRepo(this._apiService, this._prefs);

  Future<String?> getSavedLanguage() async {
    return _prefs.getString('selected_language');
  }

  
}