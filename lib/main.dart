import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bindings/initial_binding.dart';
import 'views/main_layout.dart';

import 'services/auth_service.dart';
import 'views/auth/login_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // We can access ThemeController here if we want to listen to changes directly,
    // but GetMaterialApp handles theme modes well with reactive controllers.
    // However, since we initiate ThemeController in binding, we might need it before app starts or just rely on Get defaults.
    // Actually, to use 'Obx' for theme, we need the controller.
    // But Get.changeThemeMode works without wrapping everything in Obx if we use GetMaterialApp.

    return GetMaterialApp(
      title: 'PawPal',
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF97316), // Orange-500
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate-900
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF97316),
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      themeMode: ThemeMode.system, // We'll control this via controller
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();
    return Obx(
      () =>
          authService.isLoggedIn.value ? const MainLayout() : const LoginView(),
    );
  }
}
