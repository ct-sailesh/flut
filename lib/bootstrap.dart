import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:enterprise_flutter_app/utils/environment.dart';
import 'package:enterprise_flutter_app/utils/http_client.dart';
import 'package:enterprise_flutter_app/services/storage_service.dart';
import 'package:enterprise_flutter_app/services/auth_service.dart';
import 'package:enterprise_flutter_app/stores/auth_store.dart';
import 'package:enterprise_flutter_app/stores/theme_store.dart';

final sl = GetIt.instance;

/// Bootstraps the application by running configuration steps in order.
Future<void> bootstrap(EnvironmentType envType, FutureOr<Widget> Function() builder) async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    // 1. Load Environment Configuration
    await Environment.init(envType);

    // 2. Initialize Hive local cache
    await Hive.initFlutter();

    // 3. Register Global Dependencies (Dependency Injection)
    _registerDependencies();

    // 4. Handle Global Flutter errors
    FlutterError.onError = (FlutterErrorDetails details) {
      if (kDebugMode) {
        print('Flutter Error: ${details.exception}');
      }
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      if (kDebugMode) {
        print('Platform Error: $error');
      }
      return true;
    };

    // 5. Build and launch Application
    final appWidget = await builder();
    runApp(appWidget);
  }, (error, stack) {
    if (kDebugMode) {
      print('Zoned crash: $error');
    }
  });
}

/// Dynamic inline registration of services/stores
void _registerDependencies() {
  // HTTP Client
  sl.registerLazySingleton<HttpClient>(() => HttpClient(baseUrl: Environment.apiUrl));

  // Storage Service
  sl.registerLazySingleton<StorageService>(() => StorageService());

  // Auth Service
  sl.registerLazySingleton<AuthService>(() => AuthService(sl<HttpClient>()));

  // Auth Bloc State Store
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      authService: sl<AuthService>(),
      storageService: sl<StorageService>(),
    ),
  );

  // Theme Cubit Mode Store
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
