import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';
import '../services/user_service.dart';
import 'quiz_screen.dart';

/// Personalized Page - Events, Workshops, Quiz
/// FULLY RESPONSIVE
class PersonalizedScreen extends StatefulWidget {
  const PersonalizedScreen({super.key});

  @override
  State<PersonalizedScreen> createState() => _PersonalizedScreenState();
}

class _PersonalizedScreenState extends State<PersonalizedScreen> {
  int userPoints = 150; // Dummy points

  // Mental health YouTube playlists and workshops
  final List<Map<String, String>> workshops = [
    {
      'title': 'Work-Life Balance',
      'duration': '5 sessions ₹100 hrs each',
      'playlist': 'https://www.youtube.com/playlist?list=PLH4JdWHTqvnDL9zp46ZsFJSUQu_8yg_M_',
      'videoCount': '5',
    },
    {
      'title': 'Emotional Intelligence',
      'duration': '4 sessions ₹150 hrs each',
      'playlist': 'https://www.youtube.com/playlist?list=PLH4JdWHTqvnCJYvDQSbC0RvaMnCu5KW-B',
      'videoCount': '4',
    },
  ];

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
                    'Personalized For You',
                    style: TextStyle(
                      color: userService.isDarkMode ? Colors.white : AppColors.darkText,
                      fontSize: isMobile ? 20 : 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: [
                    // Points Badge
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.softGreen,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.stars_rounded,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$userPoints pts',
                              style: const TextStyle(
                                color: AppColors.darkText,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Content
                SliverPadding(
                  padding: EdgeInsets.all(horizontalPadding),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Events Section
                      _buildSectionHeader('Upcoming Events', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildEventCard(
                        'Mindfulness Workshop',
                        'Feb 15, 2026 • 10:00 AM',
                        'Learn meditation techniques',
                        Icons.self_improvement,
                        AppColors.lavender,
                        isMobile,
                        userService.isDarkMode,
                      ),
                      const SizedBox(height: 12),
                      _buildEventCard(
                        'Stress Management Seminar',
                        'Feb 20, 2026 • 2:00 PM',
                        'Expert-led discussion',
                        Icons.psychology_outlined,
                        AppColors.lightBlue,
                        isMobile,
                        userService.isDarkMode,
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Quiz Section
                      _buildSectionHeader('Take a Quiz', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      _buildQuizCard(isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 32),
                      
                      // Workshops Section
                      _buildSectionHeader('Recommended Workshops', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      ...workshops.map((workshop) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildWorkshopCard(
                          workshop['title']!,
                          workshop['duration']!,
                          workshop['playlist']!,
                          workshop['videoCount']!,
                          workshops.indexOf(workshop) == 0 ? Icons.balance : Icons.favorite_outline,
                          workshops.indexOf(workshop) == 0 ? Colors.orange.shade400 : Colors.pink.shade400,
                          isMobile,
                          userService.isDarkMode,
                        ),
                      )),
                      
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
        fontSize: isMobile ? 18 : 20,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white : AppColors.darkText,
      ),
    );
  }

  Widget _buildEventCard(
    String title,
    String datetime,
    String description,
    IconData icon,
    Color color,
    bool isMobile,
    bool isDarkMode,
  ) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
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
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          
          const SizedBox(width: 16),
          
          // Event Info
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
                  datetime,
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 13,
                    color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 13,
                    color: isDarkMode ? Colors.grey[500] : AppColors.lightText,
                  ),
                ),
              ],
            ),
          ),
          
          // Register Button
          ElevatedButton(
            onPressed: () {
              debugPrint('Registered for $title');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Registered for $title!'),
                  backgroundColor: AppColors.softGreen,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentBlue,
              foregroundColor: AppColors.darkText,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12 : 16,
                vertical: isMobile ? 8 : 10,
              ),
            ),
            child: Text(
              'Register',
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard(bool isMobile, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.softGreen, AppColors.lightBlue],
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
      child: Column(
        children: [
          Icon(
            Icons.quiz_outlined,
            size: isMobile ? 48 : 56,
            color: AppColors.accentBlue,
          ),
          const SizedBox(height: 16),
          Text(
            'Mental Wellness Check',
            style: TextStyle(
              fontSize: isMobile ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Answer 10 questions to earn 50 points!',
            style: TextStyle(
              fontSize: isMobile ? 13 : 14,
              color: AppColors.lightText,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: 'Start Quiz',
              onPressed: () {
                _startQuiz();
              },
              backgroundColor: AppColors.accentBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkshopCard(
    String title,
    String duration,
    String playlistUrl,
    String videoCount,
    IconData icon,
    Color color,
    bool isMobile,
    bool isDarkMode,
  ) {
    return GestureDetector(
      onTap: () async {
        final uri = Uri.parse(playlistUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open playlist')),
            );
          }
        }
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 20),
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
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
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
                    duration,
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 13,
                      color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$videoCount lessons available',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      color: isDarkMode ? Colors.grey[500] : AppColors.lightText,
                      fontWeight: FontWeight.w500,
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

  void _startQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          onComplete: (int earnedPoints) {
            setState(() {
              userPoints += earnedPoints;
            });
          },
        ),
      ),
    );
  }
}