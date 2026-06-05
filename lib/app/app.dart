import 'package:arenaticket_app/app/theme/app_theme.dart';
import 'package:arenaticket_app/features/splash/presentation/pages/splash_page.dart';
import 'package:flutter/material.dart';

class ArenaTicketApp extends StatelessWidget {
  const ArenaTicketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArenaTicket',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: const SplashPage(),
    );
  }
}
