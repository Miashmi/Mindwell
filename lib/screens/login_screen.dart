import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../services/user_service.dart';
import 'main_navigation_screen.dart';

/// Login/Signup Screen with User/Company toggle and Google Sign-in
/// FULLY RESPONSIVE - Adapts to mobile, tablet, and desktop
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoginMode = true;
  bool isUserAccount = true;
  
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    
    debugPrint('Login attempt:');
    debugPrint('Email: $email');
    debugPrint('Password: $password');
    debugPrint('Account Type: ${isUserAccount ? "User" : "Company"}');
    
    // Navigate to Main App
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
    );
  }

  void _handleSignUp() {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Please fill all fields',
            style: TextStyle(color: Colors.white), // White text for error
          ),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }
    
    debugPrint('Sign Up attempt:');
    debugPrint('Name: $name');
    debugPrint('Email: $email');
    debugPrint('Password: $password');
    debugPrint('Account Type: ${isUserAccount ? "User" : "Company"}');
    
    // Save user data to service using Provider
    final userService = Provider.of<UserService>(context, listen: false);
    userService.saveUserData(name, email);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Welcome, $name! Account created successfully.',
          style: const TextStyle(color: AppColors.darkText), // CHANGED to dark text
        ),
        backgroundColor: AppColors.softGreen,
      ),
    );
    
    // Navigate to Main App
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
    );
  }

  Future<void> _handleGoogleSignIn() async {
    try {
      debugPrint('Google Sign-In clicked');
      debugPrint('Account Type: ${isUserAccount ? "User" : "Company"}');
      
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentBlue),
          ),
        ),
      );
      
      // Attempt Google Sign-in
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      // Close loading dialog
      if (mounted) Navigator.pop(context);
      
      if (googleUser != null) {
        debugPrint('Google Sign-in successful');
        debugPrint('Name: ${googleUser.displayName}');
        debugPrint('Email: ${googleUser.email}');
        
        // Save user data to service using Provider
        if (mounted) {
          final userService = Provider.of<UserService>(context, listen: false);
          userService.saveUserData(
            googleUser.displayName ?? 'User',
            googleUser.email,
          );
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Welcome, ${googleUser.displayName}!',
                style: const TextStyle(color: AppColors.darkText), // CHANGED to dark text
              ),
              backgroundColor: AppColors.softGreen,
            ),
          );
          
          // Navigate to Main App
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Google Sign-in cancelled',
                style: TextStyle(color: Colors.white), // White text for grey background
              ),
              backgroundColor: AppColors.lightText,
            ),
          );
        }
      }
    } catch (error) {
      // Close loading dialog if still open
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      
      debugPrint('Google Sign-in error: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Google Sign-in failed: ${error.toString()}',
              style: const TextStyle(color: Colors.white), // White text for error
            ),
            backgroundColor: AppColors.errorRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    
    final isMobile = width < 600;
    final isTablet = width >= 600 && width < 1024;
    
    final cardWidth = isMobile 
        ? width * 0.9
        : isTablet 
            ? 500.0
            : 450.0;
    
    final horizontalPadding = isMobile ? 20.0 : 40.0;
    final logoSize = isMobile ? 70.0 : 80.0;
    final titleSize = isMobile ? 24.0 : 28.0;
    final subtitleSize = isMobile ? 13.0 : 14.0;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gradientStart,
              AppColors.gradientEnd,
            ],
          ),
        ),
        
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: logoSize,
                      height: logoSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite_rounded,
                        size: 40,
                        color: AppColors.accentBlue,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // App Name
                    Text(
                      'MindWell',
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                        letterSpacing: 1.2,
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      'Your Workplace Wellness Companion',
                      style: TextStyle(
                        fontSize: subtitleSize,
                        color: AppColors.lightText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Login/Sign Up Card
                    Container(
                      width: cardWidth,
                      padding: EdgeInsets.all(isMobile ? 24 : 32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            isLoginMode ? 'Welcome Back' : 'Create Account',
                            style: TextStyle(
                              fontSize: isMobile ? 22 : 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkText,
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          
                          Text(
                            isLoginMode
                                ? 'Sign in to continue to MindWell'
                                : 'Join MindWell today',
                            style: TextStyle(
                              fontSize: isMobile ? 13 : 14,
                              color: AppColors.lightText,
                            ),
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Account Type Toggle (User/Company)
                          _buildAccountTypeToggle(),
                          
                          const SizedBox(height: 24),
                          
                          // Name field (only for Sign Up)
                          if (!isLoginMode) ...[
                            CustomTextField(
                              label: 'Full Name',
                              hint: 'Enter your full name',
                              icon: Icons.person,
                              controller: nameController,
                            ),
                            const SizedBox(height: 16),
                          ],
                          
                          // Email field
                          CustomTextField(
                            label: 'Email',
                            hint: 'Enter your email',
                            icon: Icons.email,
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Password field
                          CustomTextField(
                            label: 'Password',
                            hint: 'Enter your password',
                            icon: Icons.lock,
                            isPassword: true,
                            controller: passwordController,
                          ),
                          
                          // Forgot Password (only for Login)
                          if (isLoginMode) ...[
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () {
                                  debugPrint('Forgot password clicked');
                                },
                                child: Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    color: AppColors.accentBlue,
                                    fontWeight: FontWeight.w500,
                                    fontSize: isMobile ? 13 : 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                          
                          SizedBox(height: isMobile ? 20 : 24),
                          
                          // Login/Sign Up button
                          CustomButton(
                            text: isLoginMode ? 'Login' : 'Sign Up',
                            onPressed: isLoginMode ? _handleLogin : _handleSignUp,
                            backgroundColor: AppColors.accentBlue,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Divider with "OR"
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Colors.grey.shade300,
                                  thickness: 1,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontWeight: FontWeight.w500,
                                    fontSize: isMobile ? 12 : 14,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Colors.grey.shade300,
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Google Sign-In button
                          CustomButton(
                            text: 'Continue with Google',
                            onPressed: _handleGoogleSignIn,
                            icon: Icons.g_mobiledata_rounded,
                            isOutlined: true,
                            backgroundColor: AppColors.errorRed,
                            textColor: AppColors.errorRed,
                          ),
                          
                          SizedBox(height: isMobile ? 20 : 24),
                          
                          // Toggle between Login/Sign Up
                          Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Text(
                                isLoginMode
                                    ? "Don't have an account? "
                                    : "Already have an account? ",
                                style: TextStyle(
                                  color: AppColors.lightText,
                                  fontSize: isMobile ? 13 : 14,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isLoginMode = !isLoginMode;
                                  });
                                },
                                child: Text(
                                  isLoginMode ? 'Sign Up' : 'Login',
                                  style: TextStyle(
                                    color: AppColors.accentBlue,
                                    fontWeight: FontWeight.bold,
                                    fontSize: isMobile ? 13 : 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAccountTypeToggle() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          // User option
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isUserAccount = true;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isUserAccount
                      ? AppColors.accentBlue
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person,
                      size: 20,
                      color: isUserAccount ? Colors.white : AppColors.lightText,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'User',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isUserAccount
                            ? Colors.white
                            : AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Company option
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isUserAccount = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: !isUserAccount
                      ? AppColors.accentBlue
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.business,
                      size: 20,
                      color:
                          !isUserAccount ? Colors.white : AppColors.lightText,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Company',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: !isUserAccount
                            ? Colors.white
                            : AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}