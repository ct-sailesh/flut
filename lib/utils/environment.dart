import 'package:flutter/services.dart';

enum EnvironmentType { dev, stage, prod }

class Environment {
  static late EnvironmentType _currentEnv;
  static final Map<String, String> _config = {};

  static EnvironmentType get current => _currentEnv;

  /// Load and parse the environment variables from assets.
  static Future<void> init(EnvironmentType env) async {
    _currentEnv = env;
    final fileName = '.env.${env.name}';
    
    try {
      final content = await rootBundle.loadString(fileName);
      _parseEnv(content);
    } catch (e) {
      throw Exception('Failed to load environment file: $fileName. Error: $e');
    }
  }

  static void _parseEnv(String content) {
    final lines = content.split('\n');
    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty || line.startsWith('#')) continue;

      final parts = line.split('=');
      if (parts.length >= 2) {
        final key = parts[0].trim();
        final value = parts.sublist(1).join('=').trim();
        _config[key] = value;
      }
    }
  }

  static String get appName => _config['APP_NAME'] ?? 'Terra Explorer';
  static String get appVersion => _config['APP_VERSION'] ?? '1.0.0';
  static String get apiUrl => _config['API_URL'] ?? '';
  static bool get enableAnalytics => _config['ENABLE_ANALYTICS'] == 'true';
  static bool get featureDarkMode => _config['FEATURE_DARK_MODE'] == 'true';
}
