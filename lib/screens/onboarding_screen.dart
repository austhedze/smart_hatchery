// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:iot_appy/main.dart';
// import 'package:iot_appy/screens/auth/login_screen.dart';
// import 'package:iot_appy/screens/dashboard/wlelcome_screen.dart';
// import 'package:iot_appy/theme/app_colors.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   final List<Map<String, String>> _onboardingData = [
//     {
//       'title': 'Power On Incubator',
//       'desc': 'Ensure the incubator is connected to a stable power source.',
//       'image': 'assets/images/power.png'
//     },
//     {
//       'title': 'Verify Device Connection',
//       'desc': 'Make sure the sensor/controller is connected and responding.',
//       'image': 'assets/images/verify.png'
//     },
//     {
//       'title': 'Start Monitoring',
//       'desc': 'Begin tracking real-time temperature and humidity conditions.',
//       'image': 'assets/images/monitor2.png'
//     },

//   ];

//   void _completeOnboarding() {
//     Navigator.pushReplacement(
//       context,
//     //  MaterialPageRoute(builder: (context) => LoginScreen(themeProvider: themeProvider)),
//     MaterialPageRoute(builder: (context) => const WelcomeScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // final isDark = Theme.of(context).brightness == Brightness.dark;
//        return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//         systemNavigationBarColor:  Colors.white.withValues(alpha: 0.98),
//         systemNavigationBarIconBrightness: Brightness.light ,
//         systemStatusBarContrastEnforced: true,
//         statusBarColor: Colors.white,
//         statusBarBrightness:  Brightness.light,
//         statusBarIconBrightness: Brightness.dark,
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               // Top Bar with Skip Button
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: _completeOnboarding,
//                       child: const Text('Skip', style: TextStyle(color: AppColors.brandColor, fontSize: 15, fontWeight: FontWeight.w600)),
//                     ),
//                   ],
//                 ),
//               ),

//               // Page View
//               Expanded(
//                 child: PageView.builder(
//                   controller: _pageController,
//                   onPageChanged: (index) => setState(() => _currentPage = index),
//                   itemCount: _onboardingData.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.all(40.0),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           // Custom Slide Animation for Image
//                           AnimatedContainer(
//                             duration: const Duration(milliseconds: 500),
//                             curve: Curves.easeOutQuart,
//                             height: 280,
//                             margin: EdgeInsets.only(top: _currentPage == index ? 0 : 40),
//                             child: Image.asset(
//                               _onboardingData[index]['image']!,
//                               fit: BoxFit.contain,
//                             ),
//                           ),
//                           const SizedBox(height: 48),
//                           Text(
//                             _onboardingData[index]['title']!,
//                             textAlign: TextAlign.center,
//                             style:  GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.brandColor, letterSpacing: -0.5),
//                           ),
//                           const SizedBox(height: 16),
//                           Text(
//                             _onboardingData[index]['desc']!,
//                             textAlign: TextAlign.center,
//                             style: GoogleFonts.inter(fontSize: 15, color: const Color.fromARGB(255, 100, 100, 100), height: 1.5),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               // Bottom Controls
//               Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Animated Dots Indicator
//                     Row(
//                       children: List.generate(
//                         _onboardingData.length,
//                         (index) => AnimatedContainer(
//                           duration: const Duration(milliseconds: 300),
//                           margin: const EdgeInsets.only(right: 6),
//                           height: 8,
//                           width: _currentPage == index ? 24 : 8,
//                           decoration: BoxDecoration(
//                             color: _currentPage == index ? AppColors.brandColor : const Color.fromARGB(255, 200, 200, 200),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                         ),
//                       ),
//                     ),

//                     // Next / Get Started Button
//                     AnimatedContainer(
//                       duration: const Duration(milliseconds: 300),
//                       width: _currentPage == _onboardingData.length - 1 ? 140 : 60,
//                       height: 60,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           if (_currentPage == _onboardingData.length - 1) {
//                             _completeOnboarding();
//                           } else {
//                             _pageController.nextPage(
//                               duration: const Duration(milliseconds: 500),
//                               curve: Curves.easeOutQuart,
//                             );
//                           }
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.ctaAmber,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                           padding: EdgeInsets.zero,
//                           elevation: 0,
//                         ),
//                         child: _currentPage == _onboardingData.length - 1
//                             ? const Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700))
//                             : const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iot_appy/main.dart';
import 'package:iot_appy/screens/auth/login_screen.dart';
import 'package:iot_appy/services/theme_provider.dart';
//import 'package:iot_appy/screens/dashboard/wlelcome_screen.dart';
import 'package:iot_appy/theme/app_colors.dart';

//declare theme globally to be used in the onboarding screen, since it is not a child of the main app widget where the theme provider is declared. This is a workaround to access the theme provider in the onboarding screen without passing it through multiple constructors. In a real app, you would likely use a more robust state management solution to handle this.
final themeProvider = ThemeProvider();

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;


  static const Color ctaAmber = Color(0xFFF5A623);
  static const Color textLight = Color(0xFF6C757D);

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'Power On Incubator',
      'desc':
          'Ensure your hardware is connected to a stable power source to begin the cycle.',
      'image': 'assets/images/power.png',
    },
    {
      'title': 'Verify Connection',
      'desc':
          'Ensure the Incubator is synced with your local network for real-time data.',
      'image': 'assets/images/verify.png',
    },
    {
      'title': 'Start Monitoring',
      'desc':
          'Track precise temperature and humidity conditions to maximize hatch rates.',
      'image': 'assets/images/monitor.png',
    },
  ];

  void _completeOnboarding() {
    HapticFeedback.heavyImpact(); // Signal the end of the onboarding flow
    Navigator.pushReplacement(
      context,
      //MaterialPageRoute(builder: (context) => const WelcomeScreen()),
          MaterialPageRoute(builder: (context) => LoginScreen(themeProvider: themeProvider)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarColor: Colors.white,
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // --- Top Navigation (Skip) ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _completeOnboarding,
                    child: Text(
                      'Skip',
                      style: GoogleFonts.inter(
                        color: textLight,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              // --- Page Content ---
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Image with subtle vertical breathing animation
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            curve: Curves.easeOutCubic,
                            height: 260,
                            margin: EdgeInsets.only(
                              bottom: _currentPage == index ? 40 : 60,
                            ),
                            child: Image.asset(
                              _onboardingData[index]['image']!,
                              fit: BoxFit.contain,
                            ),
                          ),
                          Text(
                            _onboardingData[index]['title']!,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AppColors.brandColor,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _onboardingData[index]['desc']!,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              color: textLight,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // --- Bottom Controls (Indicators & CTA) ---
              _buildBottomControls(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    final bool isLastPage = _currentPage == _onboardingData.length - 1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 1. Modern Page Indicators
          Row(
            children: List.generate(
              _onboardingData.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(right: 8),
                height: 6,
                width: _currentPage == index ? 24 : 6,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppColors.brandColor
                      : const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),

          // 2. High-Efficiency CTA Button
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _currentPage == _onboardingData.length - 1 ? 140 : 60,
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                if (_currentPage == _onboardingData.length - 1) {
                  _completeOnboarding();
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutQuart,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.zero,
                elevation: 0,
              ),
              child: _currentPage == _onboardingData.length - 1
                  ? const Text(
                      'Get Started',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  : const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 20,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
