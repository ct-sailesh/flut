import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:enterprise_flutter_app/layouts/app_navigation_layout.dart';
import 'package:enterprise_flutter_app/screens/splash_screen.dart';
import 'package:enterprise_flutter_app/screens/intro_slider_screen.dart';
import 'package:enterprise_flutter_app/screens/login_screen.dart';
import 'package:enterprise_flutter_app/screens/dashboard_tab.dart';
import 'package:enterprise_flutter_app/screens/profile_tab.dart';
import 'package:enterprise_flutter_app/screens/settings_tab.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'rootNav');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shellNav');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: [
    // 1. Splash Screen Route
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),

    // 2. Intro Onboarding Slider Route
    GoRoute(
      path: '/intro',
      builder: (context, state) => const IntroSliderScreen(),
    ),

    // 3. Login Screen Route
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),

    // 4. Tab Navigation Shell Route
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => AppNavigationLayout(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardTab(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileTab(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsTab(),
        ),
      ],
    ),
  ],
);
