import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'home_screen.dart';

void main() {
  // CRITICAL: Disable features that cause Impeller crashes
  debugDisableShadows = true;
  debugRepaintRainbowEnabled = false;
  debugProfileBuildsEnabled = false;
  debugProfilePaintsEnabled = false;
  
  // Force software rendering if needed
  // debugPrint = (String? message, {int? wrapWidth}) {};
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false, // M3 causes Impeller issues
        visualDensity: VisualDensity.standard,
        // Disable animations that might cause issues
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      home: const HomeScreen(),
    );
  }
}