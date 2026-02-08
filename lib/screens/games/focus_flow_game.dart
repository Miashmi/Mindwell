import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../../utils/app_colors.dart';

/// Focus Flow Game - Train your concentration with pattern recognition
class FocusFlowGame extends StatefulWidget {
  const FocusFlowGame({super.key});

  @override
  State<FocusFlowGame> createState() => _FocusFlowGameState();
}

class _FocusFlowGameState extends State<FocusFlowGame> {
  List<int> sequence = [];
  List<int> playerInput = [];
  int currentLevel = 1;
  int score = 0;
  bool isShowing = false;
  bool isPlayerTurn = false;
  bool gameStarted = false;
  String message = 'Watch the pattern!';

  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.amber,
  ];

  final List<IconData> icons = [
    Icons.favorite,
    Icons.star,
    Icons.circle,
    Icons.square,
  ];

  int? highlightedIndex;

  @override
  void initState() {
    super.initState();
  }

  void _startGame() {
    setState(() {
      sequence = [];
      playerInput = [];
      currentLevel = 1;
      score = 0;
      gameStarted = true;
      message = 'Watch carefully!';
    });
    _nextRound();
  }

  void _nextRound() {
    setState(() {
      playerInput = [];
      isPlayerTurn = false;
      message = 'Level $currentLevel - Watch!';
    });

    // Add random tile to sequence
    sequence.add(Random().nextInt(4));

    // Show sequence after delay
    Future.delayed(const Duration(milliseconds: 800), () {
      _showSequence();
    });
  }

  void _showSequence() async {
    setState(() => isShowing = true);

    for (int i = 0; i < sequence.length; i++) {
      await Future.delayed(const Duration(milliseconds: 200));
      setState(() => highlightedIndex = sequence[i]);
      await Future.delayed(const Duration(milliseconds: 600));
      setState(() => highlightedIndex = null);
    }

    setState(() {
      isShowing = false;
      isPlayerTurn = true;
      message = 'Your turn! Repeat the pattern';
    });
  }

  void _onTileTap(int index) {
    if (!isPlayerTurn || isShowing) return;

    setState(() {
      playerInput.add(index);
      highlightedIndex = index;
    });

    // Remove highlight after short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() => highlightedIndex = null);
      }
    });

    // Check if input is correct
    if (playerInput.length <= sequence.length) {
      if (playerInput.last != sequence[playerInput.length - 1]) {
        _gameOver();
        return;
      }

      // Check if player completed the sequence
      if (playerInput.length == sequence.length) {
        _roundComplete();
      }
    }
  }

  void _roundComplete() {
    setState(() {
      score += currentLevel * 10;
      currentLevel++;
      isPlayerTurn = false;
      message = '✓ Correct! Level up!';
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      _nextRound();
    });
  }

  void _gameOver() {
    setState(() {
      isPlayerTurn = false;
      message = '✗ Wrong! Game Over';
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      _showGameOverDialog();
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.emoji_events, color: AppColors.accentBlue, size: 32),
            SizedBox(width: 12),
            Text('Game Over'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.psychology,
              size: 60,
              color: AppColors.accentPurple,
            ),
            const SizedBox(height: 16),
            Text(
              'Level Reached: $currentLevel',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Score: $score',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.accentBlue,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              score >= 100
                  ? '🌟 Excellent focus!'
                  : score >= 50
                      ? '👍 Good concentration!'
                      : '💪 Keep practicing!',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.lightText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentBlue,
            ),
            child: const Text('Play Again'),
          ),
        ],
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
          'Focus Flow',
          style: TextStyle(
            color: AppColors.darkText,
            fontSize: isMobile ? 18 : 20,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Instructions
                if (!gameStarted)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.center_focus_strong,
                          color: AppColors.accentBlue,
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'How to Play',
                          style: TextStyle(
                            fontSize: isMobile ? 18 : 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          '1. Watch the pattern light up\n2. Repeat it by tapping tiles\n3. Pattern grows each level\n4. One mistake = game over',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.darkText,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                if (gameStarted) ...[
                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStatCard('Level', '$currentLevel', Icons.trending_up, isMobile),
                      const SizedBox(width: 16),
                      _buildStatCard('Score', '$score', Icons.stars, isMobile),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Message
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: isPlayerTurn
                          ? AppColors.softGreen.withOpacity(0.3)
                          : AppColors.lightBlue.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      message,
                      style: TextStyle(
                        fontSize: isMobile ? 14 : 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkText,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],

                // Game Grid
                SizedBox(
                  width: isMobile ? 280 : 320,
                  height: isMobile ? 280 : 320,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      final isHighlighted = highlightedIndex == index;
                      return _buildTile(index, isHighlighted, isMobile);
                    },
                  ),
                ),

                const SizedBox(height: 40),

                // Start/Restart Button
                ElevatedButton.icon(
                  onPressed: gameStarted ? _startGame : _startGame,
                  icon: Icon(gameStarted ? Icons.refresh : Icons.play_arrow),
                  label: Text(gameStarted ? 'Restart Game' : 'Start Game'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentBlue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),

                if (!gameStarted) ...[
                  const SizedBox(height: 24),
                  
                  // Benefits
                  Container(
                    padding: const EdgeInsets.all(20),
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
                        const Row(
                          children: [
                            Icon(Icons.psychology, color: AppColors.accentPurple),
                            SizedBox(width: 8),
                            Text(
                              'Benefits',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildBenefit('Improves working memory'),
                        _buildBenefit('Enhances focus and attention'),
                        _buildBenefit('Trains pattern recognition'),
                        _buildBenefit('Boosts cognitive function'),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTile(int index, bool isHighlighted, bool isMobile) {
    return GestureDetector(
      onTap: () => _onTileTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isHighlighted ? colors[index] : colors[index].withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          boxShadow: isHighlighted
              ? [
                  BoxShadow(
                    color: colors[index].withOpacity(0.6),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Center(
          child: Icon(
            icons[index],
            size: isMobile ? 50 : 60,
            color: isHighlighted ? Colors.white : colors[index],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, bool isMobile) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.accentBlue, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: isMobile ? 20 : 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: isMobile ? 11 : 12,
                color: AppColors.lightText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefit(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: AppColors.softGreen,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}