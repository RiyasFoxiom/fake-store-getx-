import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static SharedPreferences? _sharedPref;

  static Future<SharedPreferences> get _instance async =>
      _sharedPref ??= await SharedPreferences.getInstance();

  static Future<void> init() async {
    _sharedPref = await _instance;
  }

  static Future<bool> save({
    required String key,
    required dynamic value,
  }) async {
    if (_sharedPref == null) await init();

    if (value is String) {
      return _sharedPref!.setString(key, value);
    } else if (value is bool) {
      return _sharedPref!.setBool(key, value);
    } else if (value is int) {
      return _sharedPref!.setInt(key, value);
    } else if (value is double) {
      return _sharedPref!.setDouble(key, value);
    } else {
      return _sharedPref!.setString(key, jsonEncode(value));
    }
  }

  static dynamic get(String key) {
    return _sharedPref?.get(key);
  }

  static Future<String?> getToken(String key) async {
    if (_sharedPref == null) {
      await init();
    }
    return _sharedPref!.getString(key);
  }

  static Future<bool> remove(String key) async {
    if (_sharedPref == null) await init();
    return _sharedPref!.remove(key);
  }

  static Future<bool> clear() async {
    if (_sharedPref == null) await init();
    return _sharedPref!.clear();
  }
}
