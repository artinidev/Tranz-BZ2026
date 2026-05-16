import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'widgets/notification_banner.dart';

import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'providers/delivery_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize Notifications
  try {
     // await NotificationService().initialize();
     // Commented out until we are sure it won't crash on emulator without Play Services sometimes
  } catch (e) {
    debugPrint("Notification init failed: $e");
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => DeliveryProvider()),
      ],
      child: const TruckApp(),
    ),
  );
}

class TruckApp extends StatelessWidget {
  const TruckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trans BZ',
      theme: AppTheme.darkTheme,
      home: const NotificationBannerWrapper(
        child: SplashScreen(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}