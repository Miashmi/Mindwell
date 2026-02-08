import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

/// Mental Health Quiz Screen
/// Provides a demo personality test based on mental health questions
class QuizScreen extends StatefulWidget {
  final Function(int)? onComplete;
  
  const QuizScreen({super.key, this.onComplete});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  Map<int, int> answers = {};
  
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'How often do you feel overwhelmed by your work responsibilities?',
      'options': ['Rarely', 'Sometimes', 'Often', 'Very Often'],
    },
    {
      'question': 'Do you find it easy to disconnect from work after hours?',
      'options': ['Yes, always', 'Most times', 'Rarely', 'Never'],
    },
    {
      'question': 'How would you rate your current stress levels?',
      'options': ['Very Low', 'Low', 'Moderate', 'High'],
    },
    {
      'question': 'How often do you practice self-care activities?',
      'options': ['Daily', 'Weekly', 'Monthly', 'Rarely'],
    },
    {
      'question': 'Do you feel supported by your colleagues and management?',
      'options': ['Very supported', 'Supported', 'Somewhat', 'Not at all'],
    },
    {
      'question': 'How well do you sleep on average?',
      'options': ['Very well', 'Well', 'Poorly', 'Very poorly'],
    },
    {
      'question': 'How often do you feel anxious or worried?',
      'options': ['Rarely', 'Sometimes', 'Often', 'Always'],
    },
    {
      'question': 'Do you have someone you can talk to about your feelings?',
      'options': ['Yes, multiple', 'Yes, one person', 'Not really', 'No one'],
    },
    {
      'question': 'How satisfied are you with your work-life balance?',
      'options': ['Very satisfied', 'Satisfied', 'Unsatisfied', 'Very unsatisfied'],
    },
    {
      'question': 'How often do you engage in physical activity?',
      'options': ['Daily', '3-4 times/week', '1-2 times/week', 'Rarely'],
    },
  ];

  void _selectAnswer(int optionIndex) {
    setState(() {
      answers[currentQuestion] = optionIndex;
      
      if (currentQuestion < questions.length - 1) {
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            setState(() {
              currentQuestion++;
            });
          }
        });
      } else {
        _showResults();
      }
    });
  }

  void _showResults() {
    // Calculate score
    int totalScore = answers.values.reduce((a, b) => a + b);
    int maxScore = questions.length * 3; // Max 3 points per question
    double percentage = (totalScore / maxScore) * 100;
    
    // Determine personality type
    String personalityType;
    String description;
    Color color;
    IconData icon;
    List<String> recommendations;
    
    if (percentage <= 30) {
      personalityType = 'Thriving Professional';
      description = 'You maintain excellent mental health and work-life balance!';
      color = Colors.green;
      icon = Icons.emoji_emotions;
      recommendations = [
        'Keep up your healthy habits',
        'Consider mentoring others',
        'Share your wellness strategies',
      ];
    } else if (percentage <= 50) {
      personalityType = 'Balanced Individual';
      description = 'You have good mental health with room for improvement.';
      color = Colors.blue;
      icon = Icons.sentiment_satisfied;
      recommendations = [
        'Try meditation or mindfulness',
        'Set clearer work boundaries',
        'Engage in regular exercise',
      ];
    } else if (percentage <= 70) {
      personalityType = 'Stress-Aware Person';
      description = 'You experience moderate stress levels. Self-care is important.';
      color = Colors.orange;
      icon = Icons.sentiment_neutral;
      recommendations = [
        'Practice daily stress management',
        'Talk to someone you trust',
        'Consider professional counseling',
        'Improve sleep hygiene',
      ];
    } else {
      personalityType = 'Burnout Risk';
      description = 'High stress levels detected. Please prioritize your wellbeing.';
      color = Colors.red;
      icon = Icons.sentiment_very_dissatisfied;
      recommendations = [
        'Seek professional help immediately',
        'Talk to HR about workload',
        'Take time off if possible',
        'Use employee assistance program',
      ];
    }
    
    // Navigate to results screen - using push instead of pushReplacement
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QuizResultScreen(
          personalityType: personalityType,
          description: description,
          color: color,
          icon: icon,
          recommendations: recommendations,
          score: percentage.round(),
          onComplete: widget.onComplete,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    
    return Scaffold(
      backgroundColor: AppColors.softWhite,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Mental Wellness Check',
          style: TextStyle(
            color: AppColors.darkText,
            fontSize: isMobile ? 18 : 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.accentBlue),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar
              LinearProgressIndicator(
                value: (currentQuestion + 1) / questions.length,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentBlue),
                minHeight: 8,
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Question ${currentQuestion + 1} of ${questions.length}',
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  color: AppColors.lightText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Question
              Text(
                questions[currentQuestion]['question'],
                style: TextStyle(
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                  height: 1.3,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Options
              Expanded(
                child: ListView.builder(
                  itemCount: questions[currentQuestion]['options'].length,
                  itemBuilder: (context, index) {
                    final option = questions[currentQuestion]['options'][index];
                    final isSelected = answers[currentQuestion] == index;
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _selectAnswer(index),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: isSelected 
                                  ? AppColors.accentBlue.withOpacity(0.1)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected 
                                    ? AppColors.accentBlue
                                    : Colors.grey.shade300,
                                width: isSelected ? 2 : 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected 
                                          ? AppColors.accentBlue
                                          : Colors.grey.shade400,
                                      width: 2,
                                    ),
                                    color: isSelected 
                                        ? AppColors.accentBlue
                                        : Colors.transparent,
                                  ),
                                  child: isSelected
                                      ? const Icon(
                                          Icons.check,
                                          size: 16,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                
                                const SizedBox(width: 16),
                                
                                Expanded(
                                  child: Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: isMobile ? 15 : 16,
                                      fontWeight: isSelected 
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                      color: isSelected
                                          ? AppColors.accentBlue
                                          : AppColors.darkText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quiz Result Screen
class QuizResultScreen extends StatelessWidget {
  final String personalityType;
  final String description;
  final Color color;
  final IconData icon;
  final List<String> recommendations;
  final int score;
  final Function(int)? onComplete;

  const QuizResultScreen({
    super.key,
    required this.personalityType,
    required this.description,
    required this.color,
    required this.icon,
    required this.recommendations,
    required this.score,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    
    return Scaffold(
      backgroundColor: AppColors.softWhite,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Your Results',
          style: TextStyle(
            color: AppColors.darkText,
            fontSize: isMobile ? 18 : 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.accentBlue),
          onPressed: () {
            // Pop twice to return to personalized screen
            Navigator.pop(context); // Pop results screen
            Navigator.pop(context); // Pop quiz screen
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          child: Column(
            children: [
              // Result Card
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color.withOpacity(0.2), color.withOpacity(0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(icon, size: 80, color: color),
                    const SizedBox(height: 20),
                    Text(
                      personalityType,
                      style: TextStyle(
                        fontSize: isMobile ? 24 : 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: isMobile ? 15 : 16,
                        color: AppColors.lightText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        'Score: $score%',
                        style: TextStyle(
                          fontSize: isMobile ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Recommendations
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.accentBlue,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Recommendations',
                          style: TextStyle(
                            fontSize: isMobile ? 18 : 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ...recommendations.map((rec) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              rec,
                              style: TextStyle(
                                fontSize: isMobile ? 14 : 15,
                                color: AppColors.darkText,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Action Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (onComplete != null) {
                      onComplete!(50); // Award 50 points
                    }
                    // Pop twice to return to personalized screen
                    Navigator.pop(context); // Pop results screen
                    Navigator.pop(context); // Pop quiz screen
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentBlue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Complete (+50 points)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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