import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:enterprise_flutter_app/assets/styles.dart';
import 'package:enterprise_flutter_app/components/custom_button.dart';
import 'package:enterprise_flutter_app/services/storage_service.dart';
import 'package:get_it/get_it.dart';

class IntroSlide {
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;

  const IntroSlide({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}

class IntroSliderScreen extends StatefulWidget {
  const IntroSliderScreen({super.key});

  @override
  State<IntroSliderScreen> createState() => _IntroSliderScreenState();
}

class _IntroSliderScreenState extends State<IntroSliderScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // Dynamic Array for Slides configuration
  final List<IntroSlide> _slides = const [
    IntroSlide(
      title: 'Discover New Lands',
      description: 'Navigate uncharted territories with real-time vector map tracking.',
      icon: Icons.terrain,
      gradient: [Color(0xFF0F172A), Color(0xFF1E293B)],
    ),
    IntroSlide(
      title: 'Orient Your Venture',
      description: 'Align business operations with smart compass vectors and metrics.',
      icon: Icons.explore,
      gradient: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
    ),
    IntroSlide(
      title: 'Reach Your Destination',
      description: 'Connect safely through encrypted networks and local databases.',
      icon: Icons.flag,
      gradient: [Color(0xFF064E3B), Color(0xFF10B981)],
    ),
  ];

  Future<void> _completeOnboarding() async {
    final storage = GetIt.instance<StorageService>();
    await storage.saveIntroCompleted(true);
    if (mounted) {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Slides PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: _slides.length,
            itemBuilder: (context, index) {
              final slide = _slides[index];
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: slide.gradient,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppStyles.lg, vertical: AppStyles.xl),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        
                        // Floating Icon Card
                        Container(
                          padding: const EdgeInsets.all(AppStyles.xl),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.2)),
                          ),
                          child: Icon(
                            slide.icon,
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 48),
                        
                        // Title
                        Text(
                          slide.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            letterSpacing: 1.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        
                        // Description
                        Text(
                          slide.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 16,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
            
          ),

          // Top Skip button
          Positioned(
            top: 60,
            right: 20,
            child: TextButton(
              onPressed: _completeOnboarding,
              child: const Text(
                'Skip',
                style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Bottom Action Controller
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Navigation Indicator Dots
                Row(
                  children: List.generate(
                    _slides.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 6),
                      height: 8,
                      width: _currentIndex == index ? 24 : 8,
                      decoration: BoxDecoration(
                        color: _currentIndex == index ? Colors.white : Colors.white38,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                
                // Primary Action Button
                CustomButton(
                  text: _currentIndex == _slides.length - 1 ? 'Get Started' : 'Next',
                  onPressed: () {
                    if (_currentIndex < _slides.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      _completeOnboarding();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
