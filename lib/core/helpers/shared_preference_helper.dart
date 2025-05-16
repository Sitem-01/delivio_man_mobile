import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  // Instance singleton
  static final SharedPreferencesHelper _instance = SharedPreferencesHelper._internal();

  // Getter pour accéder à l'instance singleton
  factory SharedPreferencesHelper() {
    return _instance;
  }

  // Instantiation de SharedPreferences
  late SharedPreferences _prefs;

  // Constructeur privé
  SharedPreferencesHelper._internal();

  // Initialiser SharedPreferences une seule fois
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Méthodes pour stocker et récupérer des valeurs
  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<void> setDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  double? getDouble(String key) {
    return _prefs.getDouble(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  // Optionnellement, vous pouvez également ajouter une méthode pour vider les préférences
  Future<void> clear() async {
    await _prefs.clear();
  }

}
