import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static final SharedPrefsHelper _instance = SharedPrefsHelper._internal();
  static SharedPrefsHelper get instance => _instance;
  
  SharedPreferences? _prefs;
  
  SharedPrefsHelper._internal();
  
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }
  
  Future<bool> isLoggedIn() async {
    await init();
    return _prefs?.getBool('isLoggedIn') ?? false;
  }
  
  Future<void> setLoggedIn(bool value) async {
    await init();
    await _prefs?.setBool('isLoggedIn', value);
  }
  

  Future<bool> isOnboardingSeen() async {
    await init();
    return _prefs?.getBool('onboarding_seen') ?? false;
  }
  
  Future<void> setOnboardingSeen(bool value) async {
    await init();
    await _prefs?.setBool('onboarding_seen', value);
  }
  

}