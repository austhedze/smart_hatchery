

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:iot_appy/screens/auth/login_screen.dart';
// import 'package:iot_appy/screens/auth/register_screen.dart';
// import 'package:iot_appy/services/theme_provider.dart';
// import 'package:iot_appy/theme/app_colors.dart';
// import 'package:lottie/lottie.dart';

// final themeProvider = ThemeProvider(); // Global instance for theme management

// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Detect dark mode to make the screen theme-responsive just like the splash screen
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final bgColor = Theme.of(context).scaffoldBackgroundColor;
//     final textColor = isDark ? Colors.white70 : Colors.black87;
//     final textMuted = isDark ? Colors.white38 : Colors.black38;

//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//         systemNavigationBarColor: isDark ? bgColor : Colors.white.withValues(alpha: 0.98),
//         systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
//         systemStatusBarContrastEnforced: true,
//         statusBarColor: Colors.transparent,
//         statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
//         statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
//       ),
//       child: Scaffold(
//         backgroundColor: bgColor,
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Spacer(flex: 3),
                
          
//                 // --- Brand / Logo Section ---
// Align(
//   alignment: Alignment.center,
//   child: SizedBox(
//     width: 160,
//     height: 160,
//     child: Center(
//       child: Lottie.asset(
//         'assets/lotties/chicken_littl.json',
//         width: 250,// from 130
//         height: 250,//From 130
//         fit: BoxFit.contain,
//         // Fallback if Lottie fails
//         errorBuilder: (context, error, stackTrace) => const Icon(
//           Icons.wifi_rounded,
//           size: 80,
//           color: AppColors.brandColor,
//         ),
//       ),
//     ),
//   ),
// ),
//                 const SizedBox(height: 32),
                
//                 // --- Title ---
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text:  TextSpan(
//                     children: [
//                       TextSpan(
//                         text: 'Poultry Incubator',
//                         style: GoogleFonts.inter(
//                           fontSize: 30,
//                           fontWeight: FontWeight.w800,
//                           color: AppColors.brandColor,
//                           letterSpacing: -1.0,
//                           height: 1.1,
//                         ),
//                       ),
                
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 // --- Subtitle ---
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                   child: Text(
//                     'Automate, Monitor, Control, be Free',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 15,
//                       color: textColor,
//                       height: 1.5,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
                
//                 const Spacer(flex: 4),
                
//                 // --- Action Buttons ---
//                 SizedBox(
//                   height: 56,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       // Navigate to Sign In / Login Screen
//                        Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(themeProvider: themeProvider)));
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.amber,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                       elevation: 0,
//                     ),
//                     child: const Text(
//                       'Sign In', 
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
                
//                 SizedBox(
//                   height: 56,
//                   child: OutlinedButton(
//                     onPressed: () {
//                       // Navigate to Sign Up / Register Screen
//                        Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(themeProvider: themeProvider)));
//                     },
//                     style: OutlinedButton.styleFrom(
//                       side: BorderSide(color: AppColors.brandColor.withValues(alpha: 0.5), width: 2),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                     ),
//                     child: const Text(
//                       'Create Account', 
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.brandColor),
//                     ),
//                   ),
//                 ),
                
//                 const SizedBox(height: 48),
                
//                 // --- Footer Tagline ---
//                 Text(
//                   'SMART IOT MONITORING\nSYSTEMS',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: textMuted,
//                     letterSpacing: 1.5,
//                     fontWeight: FontWeight.w700,
//                     height: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }










// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:iot_appy/screens/auth/login_screen.dart';
// import 'package:iot_appy/screens/auth/register_screen.dart';
// import 'package:iot_appy/services/theme_provider.dart';
// import 'package:iot_appy/theme/app_colors.dart';

// // Note: It's better to pass the themeProvider through the constructor 
// // or use Provider/Riverpod, but keeping your logic for consistency.
// final themeProvider = ThemeProvider(); 

// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final bgColor = Theme.of(context).scaffoldBackgroundColor;
    
//     // Modern UI colors
//     final secondaryTextColor = isDark ? Colors.white60 : Colors.black54;

//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//         systemNavigationBarColor: bgColor,
//         systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
//         statusBarColor: Colors.transparent,
//         statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
//         statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
//       ),
//       child: Scaffold(
//         backgroundColor: bgColor,
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             child: Column(
//               children: [
//                 const Spacer(flex: 2),
                
//                 // --- Brand Logo Section ---
//                 // No container, just a clean, high-res image placement
//                 Image.asset(
//                   'assets/icons/icon.png',
//                   width: 140, 
//                   height: 140,
//                   fit: BoxFit.contain,
//                 ),
                
//                 const SizedBox(height: 40),
                
//                 // --- Title Section ---
//                 Text(
//                   'Poultry Incubator',
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.inter(
//                     fontSize: 32,
//                     fontWeight: FontWeight.w900,
//                     color: AppColors.brandColor,
//                     letterSpacing: -1.2,
//                   ),
//                 ),
                
//                 const SizedBox(height: 12),
                
//                 // --- Subtitle Section ---
//                 Text(
//                   'Automate, Monitor, Control, be Free',
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.inter(
//                     fontSize: 16,
//                     color: secondaryTextColor,
//                     fontWeight: FontWeight.w400,
//                     letterSpacing: 0.2,
//                   ),
//                 ),
                
//                 const Spacer(flex: 3),
                
//                 // --- Action Buttons Section ---
//                 // Primary Button: Brand Color (Solid)
//                 SizedBox(
//                   width: double.infinity,
//                   height: 58,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(themeProvider: themeProvider)));
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.brandColor, // Using Brand Color for better identity
//                       foregroundColor: Colors.white,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                     child: Text(
//                       'Sign In', 
//                       style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700),
//                     ),
//                   ),
//                 ),
                
//                 const SizedBox(height: 16),
                
//                 // Secondary Button: Outlined (Clean)
//                 SizedBox(
//                   width: double.infinity,
//                   height: 58,
//                   child: OutlinedButton(
//                     onPressed: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(themeProvider: themeProvider)));
//                     },
//                     style: OutlinedButton.styleFrom(
//                       side: BorderSide(color: AppColors.brandColor.withOpacity(0.2), width: 1.5),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                     child: Text(
//                       'Create Account', 
//                       style: GoogleFonts.inter(
//                         fontSize: 16, 
//                         fontWeight: FontWeight.w700, 
//                         color: AppColors.brandColor
//                       ),
//                     ),
//                   ),
//                 ),
                
//                 const Spacer(flex: 1),
                
//                 // --- Footer ---
//                 Opacity(
//                   opacity: 0.5,
//                   child: Text(
//                     'SMART IOT MONITORING SYSTEMS',
//                     textAlign: TextAlign.center,
//                     style: GoogleFonts.inter(
//                       fontSize: 11,
//                       color: secondaryTextColor,
//                       letterSpacing: 2.0,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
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
import 'package:iot_appy/screens/auth/register_screen.dart';
import 'package:iot_appy/theme/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Internal palette for the "Industry Vibe"
  static const Color brandGreen = Color(0xFF2D5A27);

  static const Color textMain = Color(0xFF1A1C1E);
  static const Color textSecondary = Color(0xFF6C757D);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: [
                const Spacer(flex: 2),
                
                // --- Brand Logo Section ---
                // Using a Container with a very soft shadow to give it a "physical" feel
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: brandGreen.withOpacity(0.08),
                        blurRadius: 40,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/icons/icon.png',
                    width: 120, 
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ),
                
                const SizedBox(height: 48),
                
                // --- Title Section ---
                Text(
                  'Smart Hatchery',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: textMain,
                    letterSpacing: -1.0,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // --- Subtitle Section ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'Professional grade monitoring and environment control for high-yield incubation.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: textSecondary,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                
                const Spacer(flex: 3),
                
                // --- Action Buttons Section ---
                
                // Primary Button: Amber (The High-Energy CTA)
                _buildActionButton(
                  label: 'Sign In',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                   Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(themeProvider: themeProvider)));
                    // Navigation logic here
                  },
                  backgroundColor: AppColors.ctaAmber,
                  textColor: Colors.white,
                ),
                
                const SizedBox(height: 16),
                
                // Secondary Button: Clean & Subtle
                _buildActionButton(
                  label: 'Create Account',
                  onPressed: () {
                   HapticFeedback.lightImpact();
                    // Navigation logic here
                    Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(themeProvider: themeProvider)));
                  },
                  backgroundColor: Colors.white,
                  textColor: brandGreen,
                  isOutlined: true,
                ),
                
                const Spacer(flex: 1),
                
                // --- Footer ---
                Column(
                  children: [
                    Text(
                      'PRECISION AGRI-TECH',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: brandGreen.withOpacity(0.6),
                        letterSpacing: 2.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 3,
                      decoration: BoxDecoration(
                        color: brandGreen.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Refined Button Builder for Consistency
  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required Color textColor,
    bool isOutlined = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: isOutlined 
        ? OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: brandGreen.withOpacity(0.15), width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 0,
            ),
            child: Text(
              label,
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: textColor),
            ),
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              foregroundColor: textColor,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: Text(
              label,
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
    );
  }
}