import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../services/user_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'games/memory_match_game.dart';
import 'games/breathing_bubble_game.dart';
import 'games/focus_flow_game.dart';

/// Home Screen - Shows Videos, Articles, and Games
/// FULLY RESPONSIVE - Adapts to all screen sizes
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Real YouTube video data (Mental Health themed)
  static const List<Map<String, String>> demoVideos = [
    {
      'title': '5-Minute Meditation for Workplace Stress',
      'channel': 'Goodful',
      'thumbnail': 'https://img.youtube.com/vi/inpok4MKVLM/maxresdefault.jpg',
      'url': 'https://www.youtube.com/watch?v=inpok4MKVLM',
    },
    {
      'title': 'How to Manage Stress at Work',
      'channel': 'TEDx Talks',
      'thumbnail': 'https://img.youtube.com/vi/9G1zyFoAaMc/hqdefault.jpg',
      'url': 'https://www.youtube.com/watch?v=rnYGrq95ezA',
    },
    {
      'title': 'Relieve Stress & Anxiety with Simple Breathing Techniques',
      'channel': 'AskDoctorJo',
      'thumbnail': 'https://img.youtube.com/vi/odADwWzHR24/maxresdefault.jpg',
      'url': 'https://youtu.be/odADwWzHR24?si=imClzSVua9VX0oWU',
    },
  ];

  // Real article data (Mental Health on Medium-style platforms)
  static const List<Map<String, String>> demoArticles = [
    {
      'title': 'Job burnout: How to spot it and take action',
      'author': 'Mayo Clinic',
      'readTime': '4 min read',
      'url': 'https://www.mayoclinic.org/healthy-lifestyle/adult-health/in-depth/burnout/art-20046642',
    },
    {
      'title': 'Building Emotional Resilience in High-Stress Jobs',
      'author': 'Harvard Business Review',
      'readTime': '6 min read',
      'url': 'https://hbr.org/2016/06/resilience-is-about-how-you-recharge-not-how-you-endure',
    },
    {
      'title': 'Mindfulness at Work: Benefits and Techniques',
      'author': 'Mindful.org',
      'readTime': '5 min read',
      'url': 'https://www.mindful.org/meditation/mindfulness-at-work/',
    },
  ];

  // Playable mind-based games data
  static const List<Map<String, dynamic>> demoGames = [
    {
      'title': 'Memory Match',
      'description': 'Improve your memory with this classic card game',
      'icon': Icons.psychology,
      'color': Colors.purple,
      'route': 'memory',
    },
    {
      'title': 'Breathing Bubble',
      'description': 'Guided breathing exercise to calm your mind',
      'icon': Icons.air,
      'color': Colors.blue,
      'route': 'breathing',
    },
    {
      'title': 'Focus Flow',
      'description': 'Train your concentration with pattern recognition',
      'icon': Icons.center_focus_strong,
      'color': Colors.green,
      'route': 'focus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    
    final isMobile = width < 600;
    final isTablet = width >= 600 && width < 900;
    
    final crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
    final horizontalPadding = isMobile ? 16.0 : 24.0;

    return Consumer<UserService>(
      builder: (context, userService, child) {
        final firstName = userService.userName.split(' ').first;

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
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, $firstName 👋',
                        style: TextStyle(
                          color: userService.isDarkMode ? Colors.white : AppColors.darkText,
                          fontSize: isMobile ? 20 : 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'How are you feeling today?',
                        style: TextStyle(
                          color: userService.isDarkMode ? Colors.grey[400] : AppColors.lightText,
                          fontSize: isMobile ? 12 : 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined,
                          color: AppColors.accentBlue),
                      onPressed: () {
                        debugPrint('Notifications clicked');
                      },
                    ),
                  ],
                ),
                
                // Content
                SliverPadding(
                  padding: EdgeInsets.all(horizontalPadding),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Motivational Quote Card
                      _buildQuoteCard(isMobile, userService.isDarkMode),
                      
                      const SizedBox(height: 32),
                      
                      // Videos Section
                      _buildSectionHeader('Wellness Videos', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      ...demoVideos.map((video) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildVideoCard(context, video, isMobile, userService.isDarkMode),
                      )),
                      
                      const SizedBox(height: 24),
                      
                      // Articles Section
                      _buildSectionHeader('Recommended Articles', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                      ...demoArticles.map((article) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildArticleCard(context, article, isMobile, userService.isDarkMode),
                      )),
                      
                      const SizedBox(height: 24),
                      
                      // Games Section
                      _buildSectionHeader('Mind Games', isMobile, userService.isDarkMode),
                      const SizedBox(height: 16),
                    ]),
                  ),
                ),
                
                // Games Grid
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: isMobile ? 1.3 : 1.1,
                    ),
                    delegate: SliverChildListDelegate(
                      demoGames.map((game) => _buildGameCard(
                        context,
                        game['title']!,
                        game['description']!,
                        game['icon']!,
                        game['color']!,
                        game['route']!,
                        userService.isDarkMode,
                      )).toList(),
                    ),
                  ),
                ),
                
                const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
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

  Widget _buildQuoteCard(bool isMobile, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.lightBlue, AppColors.lavender],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.format_quote,
            size: 40,
            color: AppColors.accentPurple,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your mental health is a priority.',
                  style: TextStyle(
                    fontSize: isMobile ? 15 : 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Take a moment for yourself today.',
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 13,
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

  Widget _buildVideoCard(BuildContext context, Map<String, String> video, bool isMobile, bool isDarkMode) {
    return GestureDetector(
      onTap: () async {
        final url = video['url']!;
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open video')),
            );
          }
        }
      },
      child: Container(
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
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: Container(
                width: isMobile ? 120 : 140,
                height: isMobile ? 90 : 100,
                color: AppColors.lightBlue.withOpacity(0.3),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.play_circle_filled,
                      size: 48,
                      color: AppColors.accentBlue,
                    ),
                    Image.network(
                      video['thumbnail']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.videocam,
                            size: 48,
                            color: AppColors.accentBlue,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video['title']!,
                      style: TextStyle(
                        fontSize: isMobile ? 15 : 16,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : AppColors.darkText,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      video['channel']!,
                      style: TextStyle(
                        fontSize: isMobile ? 12 : 13,
                        color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArticleCard(BuildContext context, Map<String, String> article, bool isMobile, bool isDarkMode) {
    return GestureDetector(
      onTap: () async {
        final url = article['url']!;
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open article')),
            );
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lavender.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.article, color: AppColors.accentPurple, size: 28),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article['title']!,
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 15,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : AppColors.darkText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        article['author']!,
                        style: TextStyle(
                          fontSize: isMobile ? 11 : 12,
                          color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                        ),
                      ),
                      Text(
                        ' • ${article['readTime']}',
                        style: TextStyle(
                          fontSize: isMobile ? 11 : 12,
                          color: isDarkMode ? Colors.grey[500] : AppColors.lightText,
                        ),
                      ),
                    ],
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

  Widget _buildGameCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    String route,
    bool isDarkMode,
  ) {
    return GestureDetector(
      onTap: () {
        // Navigate to the actual game
        Widget gameScreen;
        switch (route) {
          case 'memory':
            gameScreen = const MemoryMatchGame();
            break;
          case 'breathing':
            gameScreen = const BreathingBubbleGame();
            break;
          case 'focus':
            gameScreen = const FocusFlowGame();
            break;
          default:
            return;
        }

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => gameScreen),
        );
      },
      child: Container(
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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              
              const SizedBox(height: 16),
              
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : AppColors.darkText,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 8),
              
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: isDarkMode ? Colors.grey[400] : AppColors.lightText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}