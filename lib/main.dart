import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/user_service.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserService(),
      child: const MindWellApp(),
    ),
  );
}

class MindWellApp extends StatelessWidget {
  const MindWellApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to Dark Mode changes from UserService
    return Consumer<UserService>(
      builder: (context, userService, child) {
        return MaterialApp(
          title: 'MindWell - Workplace Wellness',
          debugShowCheckedModeBanner: false,
          themeMode: userService.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            primarySwatch: Colors.blue,
            fontFamily: 'Roboto',
            scaffoldBackgroundColor: const Color(0xFFFAFAFA),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            fontFamily: 'Roboto',
            scaffoldBackgroundColor: const Color(0xFF1A1A1A),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}