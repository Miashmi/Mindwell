import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../services/user_service.dart';
import 'login_screen.dart';

/// Profile/Account Page - User details, Team code, Points & Rewards
/// FULLY RESPONSIVE with Edit Profile and Dark Mode
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int userPoints = 250;
  String teamCode = 'WELLNESS2026';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final isMobile = width < 600;
    final horizontalPadding = isMobile ? 16.0 : 24.0;

    return Consumer<UserService>(
      builder: (context, userService, child) {
        return Scaffold(
          backgroundColor: userService.isDarkMode ? const Color(0xFF1A1A1A) : AppColors.softWhite,
          body: SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // App Bar
                SliverAppBar(
                  floating: true,
                  backgroundColor: userService.isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
                  elevation: 0,
                  title: Text(
                    'Profile',
                    style: TextStyle(
                      color: userService.isDarkMode ? Colors.white : AppColors.darkText,
                      fontSize: isMobile ? 20 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.settings_outlined,
                          color: AppColors.accentBlue),
                      onPressed: () {
                        debugPrint('Settings clicked');
                      },
                    ),
                  ],
                ),
                
                // Content
                SliverPadding(
                  padding: EdgeInsets.all(horizontalPadding),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Profile Header Card
                      _buildProfileHeader(isMobile, userService),
                      
                      const SizedBox(height: 24),
                      
                      // Points & Rewards Card
                      _buildPointsCard(isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 24),
                      
                      // Team Section
                      _buildSectionHeader('Team', isMobile, userService.isDarkMode),
                      const SizedBox(height: 12),
                      _buildTeamCard(context, isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 24),
                      
                      // Account Options
                      _buildSectionHeader('Account', isMobile, userService.isDarkMode),
                      const SizedBox(height: 12),
                      _buildAccountOption(
                        'Edit Profile',
                        Icons.person_outline,
                        () {
                          _showEditProfileDialog(context, userService);
                        },
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildAccountOption(
                        'Dark Mode',
                        userService.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        () {
                          userService.toggleDarkMode();
                        },
                        isMobile,
                        userService.isDarkMode,
                        trailing: Switch(
                          value: userService.isDarkMode,
                          onChanged: (value) {
                            userService.toggleDarkMode();
                          },
                          activeColor: AppColors.accentBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildAccountOption(
                        'Notifications',
                        Icons.notifications_outlined,
                        () {
                          debugPrint('Notifications clicked');
                        },
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildAccountOption(
                        'Privacy & Security',
                        Icons.lock_outline,
                        () {
                          debugPrint('Privacy clicked');
                        },
                        isMobile,
                        userService.isDarkMode,
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Support Options
                      _buildSectionHeader('Support', isMobile, userService.isDarkMode),
                      const SizedBox(height: 12),
                      _buildAccountOption(
                        'Help Center',
                        Icons.help_outline,
                        () {
                          debugPrint('Help center clicked');
                        },
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildAccountOption(
                        'About',
                        Icons.info_outline,
                        () {
                          debugPrint('About clicked');
                        },
                        isMobile,
                        userService.isDarkMode,
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Logout Button
                      _buildLogoutButton(context, isMobile),
                      
                      const SizedBox(height: 80),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, bool isMobile, bool isDarkMode) {
    return Text(
      title,
      style: TextStyle(
        fontSize: isMobile ? 16 : 18,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white : AppColors.darkText,
      ),
    );
  }

  Widget _buildProfileHeader(bool isMobile, UserService userService) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.lightBlue, AppColors.lavender],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentBlue.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Profile Picture
          CircleAvatar(
            radius: isMobile ? 35 : 40,
            backgroundColor: Colors.white,
            child: Text(
              userService.userName.split(' ').map((e) => e[0]).take(2).join(),
              style: TextStyle(
                fontSize: isMobile ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: AppColors.accentBlue,
              ),
            ),
          ),
          
          SizedBox(width: isMobile ? 16 : 20),
          
          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userService.userName,
                  style: TextStyle(
                    fontSize: isMobile ? 20 : 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  userService.userEmail,
                  style: TextStyle(
                    fontSize: isMobile ? 13 : 14,
                    color: AppColors.lightText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsCard(bool isMobile, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accentBlue.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.emoji_events,
                  color: AppColors.accentBlue,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Points & Rewards',
                      style: TextStyle(
                        fontSize: isMobile ? 16 : 18,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : AppColors.darkText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete activities to earn more',
                      style: TextStyle(
                        fontSize: isMobile ? 12 : 13,
                        color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.lightBlue, AppColors.lavender],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.stars,
                  color: AppColors.accentPurple,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  '$userPoints',
                  style: TextStyle(
                    fontSize: isMobile ? 32 : 36,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'points',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    color: AppColors.lightText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamCard(BuildContext context, bool isMobile, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.softGreen.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.groups,
                  color: Colors.green,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Team Code',
                      style: TextStyle(
                        fontSize: isMobile ? 13 : 14,
                        color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          teamCode,
                          style: TextStyle(
                            fontSize: isMobile ? 18 : 20,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : AppColors.darkText,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: teamCode));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Team code copied!'),
                                backgroundColor: AppColors.softGreen,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          child: const Icon(
                            Icons.copy,
                            size: 18,
                            color: AppColors.accentBlue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                _showJoinTeamDialog(context);
              },
              icon: const Icon(Icons.add, size: 20),
              label: const Text('Join Another Team'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accentBlue,
                side: const BorderSide(color: AppColors.accentBlue),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountOption(
    String title,
    IconData icon,
    VoidCallback onTap,
    bool isMobile,
    bool isDarkMode, {
    Widget? trailing,
  }) {
    return GestureDetector(
      onTap: trailing == null ? onTap : null,
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 18),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.03),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.accentBlue,
              size: isMobile ? 22 : 24,
            ),
            SizedBox(width: isMobile ? 12 : 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: isMobile ? 15 : 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.darkText,
                ),
              ),
            ),
            trailing ?? Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isDarkMode ? Colors.grey[600] : AppColors.lightText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, bool isMobile) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          _showLogoutDialog(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightBlue, // CHANGED FROM errorRed to lightBlue
          foregroundColor: AppColors.darkText, // Added dark text color
          padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Logout',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, UserService userService) {
    final nameController = TextEditingController(text: userService.userName);
    final emailController = TextEditingController(text: userService.userEmail);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              userService.saveUserData(
                nameController.text.trim(),
                emailController.text.trim(),
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile updated successfully!'),
                  backgroundColor: AppColors.softGreen,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentBlue,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showJoinTeamDialog(BuildContext context) {
    final TextEditingController codeController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Join Team'),
        content: TextField(
          controller: codeController,
          decoration: InputDecoration(
            hintText: 'Enter team code',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          textCapitalization: TextCapitalization.characters,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Joined team successfully!'),
                  backgroundColor: AppColors.softGreen,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentBlue,
            ),
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightBlue, // CHANGED FROM errorRed to lightBlue
              foregroundColor: AppColors.darkText, // Added dark text color
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}