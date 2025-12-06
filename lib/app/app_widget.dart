// lib/app/app_widget.dart
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../app/routes/app_router.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Newz',
      theme: AppTheme.lightTheme, // Use your defined light theme
      darkTheme: AppTheme.darkTheme, // Provide the dark theme
      themeMode: ThemeMode.system, // Automatically adapt to system theme (light/dark)
      routerConfig: AppRouter.router, // Use your GoRouter configuration
      debugShowCheckedModeBanner: false,
    );
  }
}