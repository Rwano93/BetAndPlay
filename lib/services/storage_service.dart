import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class StorageService {
  static SharedPreferences? _prefs;
  
  Future<void> _init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }
  
  Future<String?> getString(String key) async {
    await _init();
    return _prefs?.getString(key);
  }
  
  Future<bool> setString(String key, String value) async {
    await _init();
    return _prefs?.setString(key, value) ?? false;
  }
  
  Future<int?> getInt(String key) async {
    await _init();
    return _prefs?.getInt(key);
  }
  
  Future<bool> setInt(String key, int value) async {
    await _init();
    return _prefs?.setInt(key, value) ?? false;
  }
  
  Future<bool?> getBool(String key) async {
    await _init();
    return _prefs?.getBool(key);
  }
  
  Future<bool> setBool(String key, bool value) async {
    await _init();
    return _prefs?.setBool(key, value) ?? false;
  }
  
  Future<List<String>?> getStringList(String key) async {
    await _init();
    return _prefs?.getStringList(key);
  }
  
  Future<bool> setStringList(String key, List<String> value) async {
    await _init();
    return _prefs?.setStringList(key, value) ?? false;
  }
  
  Future<bool> remove(String key) async {
    await _init();
    return _prefs?.remove(key) ?? false;
  }
  
  Future<bool> clear() async {
    await _init();
    return _prefs?.clear() ?? false;
  }
  
  // Synchronous version for immediate access
  String? getStringSync(String key) {
    if (_prefs == null) {
      // Si pas encore initialisé, on retourne null pour éviter les erreurs
      return null;
    }
    try {
      return _prefs!.getString(key);
    } catch (e) {
      debugPrint('Erreur lors de la lecture synchrone de $key: $e');
      return null;
    }
  }
  
  int? getIntSync(String key) {
    if (_prefs == null) {
      // Si pas encore initialisé, on retourne null pour éviter les erreurs
      return null;
    }
    try {
      return _prefs!.getInt(key);
    } catch (e) {
      debugPrint('Erreur lors de la lecture synchrone de $key: $e');
      return null;
    }
  }
  
  bool? getBoolSync(String key) {
    if (_prefs == null) {
      // Si pas encore initialisé, on retourne null pour éviter les erreurs
      return null;
    }
    try {
      return _prefs!.getBool(key);
    } catch (e) {
      debugPrint('Erreur lors de la lecture synchrone de $key: $e');
      return null;
    }
  }
}