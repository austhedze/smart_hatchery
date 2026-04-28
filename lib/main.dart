import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'theme/app_theme.dart';
import 'services/theme_provider.dart';
import 'screens/splash_screen.dart';
import 'services/fcm_service.dart';

import 'services/database_service.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

final themeProvider = ThemeProvider();
//final themeProvider = ThemeProvider();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  
  // Initialize FCM Service
  await FcmService().initialize();
  
  // Initialize Database Service globally so it listens for alerts regardless of active widgets
  DatabaseService();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(IoTIncubatorApp(themeProvider: themeProvider));
}

class IoTIncubatorApp extends StatelessWidget {
  final ThemeProvider themeProvider;

  const IoTIncubatorApp({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeProvider,
      builder: (context, _) {
        return MaterialApp(
          navigatorKey: FcmService.navigatorKey,
          title: 'IoT Incubator',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          home: SplashScreen(themeProvider: themeProvider),
       // home : OnboardingScreen(),
       
        );
      },
    );
  }
}


class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Return Splash Screen unconditionally!
    // The Splash Screen handles the 3.5s delay AND checks Firebase Auth itself!
    
    // FIX: Use the global themeProvider instead of creating a new instance
    return SplashScreen(themeProvider: themeProvider); 
  }
}