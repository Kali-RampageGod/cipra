import 'package:flutter/material.dart';
import 'alerts_page.dart';
import 'home_tabs.dart'; // FIX: Hide SelectAreaPage to resolve ambiguous import
import 'onboarding_screen.dart';
import 'select_area_page.dart';
import 'settings_page.dart';
import 'splash_screen.dart';

// -------------------------------------------------------------------
// STYLE GUIDE: COLORS & THEME
// -------------------------------------------------------------------

class AppColors {
  static const Color primaryTeal = Color(0xFF00C7B7); // #00c7b7
  static const Color darkNavy =
      Color(0xFF0E1A38); // #0e1a38 - Primary background
  static const Color softBackground =
      Color(0xFFF0F0F5); // Soft off-white for neumorphic base
  static const Color softLavender =
      Color(0xFFE6E6FA); // Used for subtle highlights/glow
  static const Color lightShadowColor =
      Color(0xFFFFFFFF); // Light source for neumorphism
  static const Color darkShadowColor =
      Color(0xFFB0B8C6); // Dark source for neumorphism
  static const double borderRadius = 30.0;
}

// -------------------------------------------------------------------
// WIDGET: SoftContainer (Neumorphism / Soft 3D)
// -------------------------------------------------------------------

class SoftContainer extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final EdgeInsets padding;
  final double blurRadius;
  final Color baseColor;
  final double depth;

  const SoftContainer({
    super.key,
    this.child,
    this.borderRadius = AppColors.borderRadius,
    this.padding = const EdgeInsets.all(20),
    this.blurRadius = 15.0,
    this.baseColor = AppColors.softBackground,
    this.depth = 5.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: baseColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          // Darker, offset shadow (simulates depth)
          BoxShadow(
            // FIX: Replaced .withOpacity(0.3) with .withAlpha(77)
            color: AppColors.darkShadowColor.withAlpha(77),
            offset: Offset(depth, depth),
            blurRadius: blurRadius,
          ),
          // Lighter, inverse offset shadow (simulates light source/glow)
          BoxShadow(
            color: AppColors.lightShadowColor,
            offset: Offset(-depth / 2, -depth / 2),
            blurRadius: blurRadius / 2,
          ),
        ],
      ),
      child: child,
    );
  }
}

// -------------------------------------------------------------------
// MAIN APP CLASS
// -------------------------------------------------------------------

void main() {
  runApp(const CIPRAApp());
}

class CIPRAApp extends StatelessWidget {
  const CIPRAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "CIPRA",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',

        // --- Custom Theme Styling ---
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryTeal,
          primary: AppColors.primaryTeal,
          surface: AppColors
              .softBackground, // FIX: Used 'surface' instead of deprecated 'background'
        ),
        scaffoldBackgroundColor: AppColors.softBackground,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.softBackground,
          elevation: 0,
          titleTextStyle: const TextStyle(
            color: AppColors.darkNavy,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Update button style for Soft 3D
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryTeal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppColors.borderRadius),
            ),
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
            elevation: 8, // Soft shadow for 3D press
          ),
        ),
        // Update Card Theme for consistent rounding
        cardTheme: CardThemeData(
          // FIX: Changed CardTheme.copyWith to CardThemeData
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.borderRadius),
          ),
          elevation: 0, // Cards will use SoftContainer for shadow
          color: AppColors.softBackground, // Set card color to match background
        ),
      ),

      // FIRST SCREEN
      initialRoute: "/",

      // ROUTES
      routes: {
        "/": (context) => const SplashScreen(),
        "/onboarding": (context) => const OnboardingScreen(),
        "/selectArea": (context) => const SelectAreaPage(),

        // HOME TAB ROUTE → expects: selectedArea
        "/home": (context) {
          final selectedArea =
              ModalRoute.of(context)!.settings.arguments as String;
          // HomeTabs now uses the new theme and bottom nav
          return HomeTabs(userArea: selectedArea);
        },

        // TRAFFIC PAGE → expects: selectedArea
        "/traffic": (context) {
          // Placeholder page, kept for completeness
          // Assuming TrafficPage is defined elsewhere
          // return TrafficPage(userArea: selectedArea);
          return Scaffold(
              appBar: AppBar(title: const Text("Traffic Page Placeholder")));
        },

        // HYGIENE PAGE → expects: selectedArea
        "/hygiene": (context) {
          // Placeholder page, kept for completeness
          // Assuming HygienePage is defined elsewhere
          // return HygienePage(userArea: selectedArea);
          return Scaffold(
              appBar: AppBar(title: const Text("Hygiene Page Placeholder")));
        },
        "/alert": (context) {
          final selectedArea =
              ModalRoute.of(context)!.settings.arguments as String?;
          // AlertsPage now uses the new card design
          return AlertsPage(userArea: selectedArea);
        },
        "/settings": (context) => const SettingsPage(),
      },
    );
  }
}
