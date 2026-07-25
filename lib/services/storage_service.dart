import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  final FlutterSecureStorage _secure = const FlutterSecureStorage();
  static const String _tokenKey = 'session_token';
  static const String _introKey = 'intro_completed';

  StorageService();

  /// Session Token Management
  Future<void> saveToken(String token) async {
    await _secure.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _secure.read(key: _tokenKey);
  }

  Future<void> clearToken() async {
    await _secure.delete(key: _tokenKey);
  }

  /// Onboarding status cache
  Future<void> saveIntroCompleted(bool completed) async {
    final box = await Hive.openBox('settings');
    await box.put(_introKey, completed);
  }

  Future<bool> getIntroCompleted() async {
    final box = await Hive.openBox('settings');
    return box.get(_introKey, defaultValue: false) as bool;
  }

  /// Global Cache Wipe
  Future<void> clearAll() async {
    await _secure.deleteAll();
    final box = await Hive.openBox('settings');
    await box.clear();
  }
}
