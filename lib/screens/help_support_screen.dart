import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../services/user_service.dart';

/// Help & Support Page - AI Chat, Counselor, Feedback
/// FULLY RESPONSIVE with Indian helplines and EAP
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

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
                    'Help & Support',
                    style: TextStyle(
                      color: userService.isDarkMode ? Colors.white : AppColors.darkText,
                      fontSize: isMobile ? 20 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
                // Content
                SliverPadding(
                  padding: EdgeInsets.all(horizontalPadding),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Emergency Notice
                      _buildEmergencyNotice(isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 24),
                      
                      // AI Chat Section
                      _buildSectionHeader('Get Instant Help', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildAIChatCard(context, isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 32),
                      
                      // Professional Help Section
                      _buildSectionHeader('Talk to a Professional', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildCounselorOption(
                        context,
                        'Chat with Counselor',
                        'Text-based confidential chat',
                        Icons.chat_outlined,
                        AppColors.accentBlue,
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 12),
                      _buildCounselorOption(
                        context,
                        'Voice Call',
                        'Speak directly with a counselor',
                        Icons.phone_outlined,
                        Colors.green.shade600,
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 12),
                      _buildCounselorOption(
                        context,
                        'Video Call',
                        'Face-to-face video session',
                        Icons.videocam_outlined,
                        AppColors.accentPurple,
                        isMobile,
                        userService.isDarkMode,
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Anonymous Feedback Section
                      _buildSectionHeader('Anonymous Feedback', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildFeedbackCard(context, isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 32),
                      
                      // Resources Section
                      _buildSectionHeader('Emergency & Support Resources', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildResourceLink(
                        context,
                        'Mental Health Crisis Helpline',
                        'KIRAN - 1800-599-0019 (24/7)',
                        Icons.phone_in_talk,
                        isMobile,
                        userService.isDarkMode,
                        isHelpline: true,
                        helplineNumber: '1800-599-0019',
                      ),
                      const SizedBox(height: 12),
                      _buildResourceLink(
                        context,
                        'Vandrevala Foundation',
                        '1860-2662-345 / 1800-2333-330',
                        Icons.support_agent,
                        isMobile,
                        userService.isDarkMode,
                        isHelpline: true,
                        helplineNumber: '1860-2662-345',
                      ),
                      const SizedBox(height: 12),
                      _buildResourceLink(
                        context,
                        'Employee Assistance Program',
                        'Learn about your benefits',
                        Icons.work_outline,
                        isMobile,
                        userService.isDarkMode,
                        isEAP: true,
                      ),
                      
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

  Widget _buildEmergencyNotice(bool isMobile, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.red.shade900.withOpacity(0.3) : Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode ? Colors.red.shade700 : Colors.red.shade200, 
          width: 2
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: isDarkMode ? Colors.red.shade400 : Colors.red.shade700,
            size: isMobile ? 24 : 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'If you\'re in crisis, call emergency services (112) or KIRAN Mental Health Helpline: 1800-599-0019 (Available 24/7 in multiple languages)',
              style: TextStyle(
                color: isDarkMode ? Colors.red.shade200 : Colors.red.shade900,
                fontSize: isMobile ? 12 : 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isMobile, bool isDarkMode) {
    return Text(
      title,
      style: TextStyle(
        fontSize: isMobile ? 18 : 20,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white : AppColors.darkText,
      ),
    );
  }

  Widget _buildAIChatCard(BuildContext context, bool isMobile, bool isDarkMode) {
    return GestureDetector(
      onTap: () {
        _openAIChat(context);
      },
      child: Container(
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
              color: AppColors.accentBlue.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.smart_toy_outlined,
                size: isMobile ? 32 : 40,
                color: AppColors.accentBlue,
              ),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Wellness Assistant',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Chat with our AI for instant support',
                    style: TextStyle(
                      fontSize: isMobile ? 13 : 14,
                      color: AppColors.darkText.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.darkText,
              size: isMobile ? 20 : 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounselorOption(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool isMobile,
    bool isDarkMode,
  ) {
    return GestureDetector(
      onTap: () {
        _openCounselorSession(context, title);
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 20),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                    ),
                  ),
                ],
              ),
            ),
            
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isDarkMode ? Colors.grey[600] : AppColors.lightText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackCard(BuildContext context, bool isMobile, bool isDarkMode) {
    return GestureDetector(
      onTap: () {
        _openFeedbackForm(context);
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 20 : 24),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.softGreen.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.feedback_outlined,
                color: Colors.green,
                size: 32,
              ),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Share Your Thoughts',
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Completely anonymous and confidential',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                    ),
                  ),
                ],
              ),
            ),
            
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isDarkMode ? Colors.grey[600] : AppColors.lightText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceLink(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    bool isMobile,
    bool isDarkMode, {
    bool isHelpline = false,
    String? helplineNumber,
    bool isEAP = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isHelpline && helplineNumber != null) {
          _showHelplineDialog(context, title, helplineNumber);
        } else if (isEAP) {
          _showEAPDialog(context);
        }
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 20),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accentBlue.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.accentBlue, size: 28),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: isMobile ? 15 : 16,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                    ),
                  ),
                ],
              ),
            ),
            
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isDarkMode ? Colors.grey[600] : AppColors.lightText,
            ),
          ],
        ),
      ),
    );
  }

  void _showHelplineDialog(BuildContext context, String title, String number) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.phone_in_talk, color: AppColors.accentBlue),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.softGreen.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accentBlue,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: number));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Number copied to clipboard'),
                          duration: Duration(seconds: 2),
                          backgroundColor: AppColors.softGreen,
                        ),
                      );
                    },
                    icon: const Icon(Icons.copy, color: AppColors.accentBlue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '• Available 24/7\n'
              '• Confidential support\n'
              '• Multilingual assistance',
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showEAPDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.work_outline, color: AppColors.accentBlue),
            SizedBox(width: 8),
            Expanded(child: Text('Employee Assistance Program')),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Terms & Conditions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '1. Eligibility\n'
                '• All full-time and part-time employees\n'
                '• Immediate family members covered\n'
                '• Available from day one of employment\n\n'
                '2. Services Covered\n'
                '• Mental health counseling (up to 10 sessions/year)\n'
                '• Work-life balance support\n'
                '• Legal and financial consultation\n'
                '• Stress management programs\n\n'
                '3. Confidentiality\n'
                '• All sessions are strictly confidential\n'
                '• No information shared with employer\n'
                '• Protected under privacy laws\n\n'
                '4. Access & Scheduling\n'
                '• 24/7 helpline available\n'
                '• Online and in-person sessions\n'
                '• Flexible appointment times\n\n'
                '5. Welfare Benefits\n'
                '• Free counseling sessions\n'
                '• No out-of-pocket costs\n'
                '• Immediate crisis support\n'
                '• Referral to specialists if needed',
                style: TextStyle(fontSize: 13, height: 1.5),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Enrolled in EAP'),
                  backgroundColor: AppColors.accentBlue,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentBlue,
            ),
            child: const Text('Enroll Now'),
          ),
        ],
      ),
    );
  }

  void _openAIChat(BuildContext context) {
    debugPrint('Opening AI Chat');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.smart_toy_outlined, color: AppColors.accentBlue),
            SizedBox(width: 8),
            Text('AI Assistant'),
          ],
        ),
        content: const Text(
          'The AI chat feature will be available here. You can ask questions about wellness, stress management, and more.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  void _openCounselorSession(BuildContext context, String type) {
    debugPrint('Opening $type');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(type),
        content: const Text(
          'This feature will connect you with a licensed counselor. Booking system coming soon.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _openFeedbackForm(BuildContext context) {
    debugPrint('Opening Feedback Form');
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Anonymous Feedback',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Share your thoughts...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thank you for your feedback!'),
                      backgroundColor: AppColors.softGreen,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Submit'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}