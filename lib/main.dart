import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:enterprise_flutter_app/assets/theme.dart';
import 'package:enterprise_flutter_app/bootstrap.dart';
import 'package:enterprise_flutter_app/route/app_router.dart';
import 'package:enterprise_flutter_app/stores/auth_store.dart';
import 'package:enterprise_flutter_app/stores/theme_store.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(AppStartedEvent()),
        ),
        BlocProvider<ThemeCubit>(
          create: (_) => sl<ThemeCubit>(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: 'Terra Explorer',
            debugShowCheckedModeBanner: false,
            
            // Themes
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,

            // Router
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}
