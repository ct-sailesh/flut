import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:enterprise_flutter_app/components/compass_painter.dart';
import 'package:enterprise_flutter_app/services/storage_service.dart';
import 'package:enterprise_flutter_app/stores/auth_store.dart';
import 'package:get_it/get_it.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _landscapeAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    // Compass rotates twice
    _rotationAnimation = Tween<double>(begin: 0.0, end: 4 * 3.14159265).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeInOutCubic),
      ),
    );

    // Landscape peaks fade in from the bottom in the second half
    _landscapeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.9, curve: Curves.easeOut),
      ),
    );

    _controller.forward().then((_) => _navigateToNext());
  }

  Future<void> _navigateToNext() async {
    if (!mounted) return;

    final storage = GetIt.instance<StorageService>();
    final introCompleted = await storage.getIntroCompleted();
    
    if (!introCompleted) {
      context.go('/intro');
      return;
    }

    // Trigger auth state check
    context.read<AuthBloc>().add(AppStartedEvent());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // Handle post-splash routing checks
        if (state is Authenticated) {
          context.go('/dashboard');
        } else if (state is Unauthenticated || state is AuthError) {
          context.go('/login');
        }
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Stack(
          children: [
            // Center animating compass dial & bottom landscape horizon
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: CompassPainter(
                    rotationAngle: _rotationAnimation.value,
                    landscapeProgress: _landscapeAnimation.value,
                    themeColor: theme.colorScheme.primary,
                  ),
                  child: Container(),
                );
              },
            ),
            
            // Fading Title text
            Positioned(
              top: MediaQuery.of(context).size.height * 0.72,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Text(
                    'TERRA EXPLORER',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 6.0,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'ORIENTING YOUR DIGITAL PATHWAY',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      letterSpacing: 2.0,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
