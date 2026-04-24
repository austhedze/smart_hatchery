


import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iot_appy/screens/dashboard/dashboard_screen.dart';
import 'package:iot_appy/screens/onboarding_screen.dart';
import 'package:iot_appy/services/theme_provider.dart';
import 'package:iot_appy/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  final ThemeProvider themeProvider;
  
  const SplashScreen({super.key, required this.themeProvider});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeLogo;
  late Animation<double> _fadeText;
  late Animation<double> _scaleLogo;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Staggered Animation Sequence
    _fadeLogo = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );

    _scaleLogo = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack)),
    );

    _fadeText = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.8, curve: Curves.easeIn)),
    );

    _controller.forward();

    // Trigger haptic halfway through the logo scale
    Future.delayed(const Duration(milliseconds: 600), () => HapticFeedback.lightImpact());

    // Logic for transition
    _initApp();
  }

  Future<void> _initApp() async {
    // Wait for animation + a small delay for branding presence
    await Future.delayed(const Duration(milliseconds: 6200));// from 3200 to 6200 to give more time for the branding to be present
    if (mounted) _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() {
    final user = FirebaseAuth.instance.currentUser;
    final target = user != null 
        ? DashboardScreen(themeProvider: widget.themeProvider) 
        : const OnboardingScreen();

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => target,
        transitionDuration: const Duration(milliseconds: 1000),
        transitionsBuilder: (_, a, __, c) => FadeTransition(opacity: a, child: c),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Industry Tip: Use a clean white or very dark grey background to make colors pop
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color backgroundColor = isDark ? const Color(0xFF121212) : Colors.white;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: backgroundColor,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- Branded Logo ---
                  FadeTransition(
                    opacity: _fadeLogo,
                    child: ScaleTransition(
                      scale: _scaleLogo,
                      child: Image.asset(
                        'assets/icons/icon.png',
                        width: 120,
                        height: 120,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // --- Branded Title ---
                  FadeTransition(
                    opacity: _fadeText,
                    child: Column(
                      children: [
                        Text(
                    //      'Poultry Incubator',
                                      'Smart Hatchery',
                          style: GoogleFonts.inter(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: AppColors.brandColor, // Your Forest Green
                            letterSpacing: -1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Precision Agri-Tech Systems',
                        //  'Poultry Eggs Incubator Monitoring and Control',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isDark ? Colors.white38 : Colors.black38,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // --- Bottom Progress (Subtle) ---
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fadeText,
                child: const Center(
                  child: CupertinoActivityIndicator(radius: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}