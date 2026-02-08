import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';
/// Splash Screen - First screen users see when app launches
/// Purpose: Show branding while app initializes
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to login after 3 seconds
    _navigateToLogin();
  }

  /// Waits 3 seconds then navigates to Login screen
void _navigateToLogin() {
  Timer(const Duration(seconds: 3), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient background for calming effect
      body: Container(
        // Linear gradient from top to bottom
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            // Gradient flows from top to bottom
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD),  // Light blue at top
              Color(0xFFF3E5F5),  // Light lavender at bottom
            ],
          ),
        ),
        
        // Center everything on screen
        child: Center(
          child: Column(
            // Center items vertically
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Icon/Logo placeholder
              // Replace this with your actual logo image later
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30), // Rounded corners
                  boxShadow: [
                    // Soft shadow for depth
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                // Icon inside the container
                child: const Icon(
                  Icons.favorite_rounded, // Heart icon for wellness
                  size: 60,
                  color: Color(0xFF42A5F5),
                ),
              ),
              
              const SizedBox(height: 30), // Spacing
              
              // App Name
              const Text(
                'MindWell',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF37474F),
                  letterSpacing: 1.2,
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Tagline
              const Text(
                'Your Workplace Wellness Companion',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF78909C),
                  fontWeight: FontWeight.w400,
                ),
              ),
              
              const SizedBox(height: 50),
              
              // Loading indicator
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(0xFF42A5F5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}