import 'package:flutter/material.dart';
import 'dart:math';
import '../../utils/app_colors.dart';

/// Memory Match Game - Card matching game to improve memory
class MemoryMatchGame extends StatefulWidget {
  const MemoryMatchGame({super.key});

  @override
  State<MemoryMatchGame> createState() => _MemoryMatchGameState();
}

class _MemoryMatchGameState extends State<MemoryMatchGame> {
  List<GameCard> cards = [];
  GameCard? firstCard;
  GameCard? secondCard;
  int matches = 0;
  int moves = 0;
  bool isChecking = false;

  final List<IconData> icons = [
    Icons.favorite,
    Icons.star,
    Icons.emoji_emotions,
    Icons.psychology,
    Icons.self_improvement,
    Icons.spa,
    Icons.local_florist,
    Icons.wb_sunny,
  ];

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    cards.clear();
    matches = 0;
    moves = 0;
    firstCard = null;
    secondCard = null;

    // Create pairs of cards
    List<IconData> gameIcons = [...icons, ...icons];
    gameIcons.shuffle(Random());

    for (int i = 0; i < gameIcons.length; i++) {
      cards.add(GameCard(
        id: i,
        icon: gameIcons[i],
        isFlipped: false,
        isMatched: false,
      ));
    }
    setState(() {});
  }

  void _onCardTap(int index) {
    if (isChecking || cards[index].isFlipped || cards[index].isMatched) {
      return;
    }

    setState(() {
      cards[index].isFlipped = true;

      if (firstCard == null) {
        firstCard = cards[index];
      } else if (secondCard == null) {
        secondCard = cards[index];
        moves++;
        _checkMatch();
      }
    });
  }

  void _checkMatch() {
    isChecking = true;

    Future.delayed(const Duration(milliseconds: 500), () {
      if (firstCard!.icon == secondCard!.icon) {
        // Match found!
        setState(() {
          cards[firstCard!.id].isMatched = true;
          cards[secondCard!.id].isMatched = true;
          matches++;
        });

        if (matches == icons.length) {
          _showWinDialog();
        }
      } else {
        // No match - flip back
        setState(() {
          cards[firstCard!.id].isFlipped = false;
          cards[secondCard!.id].isFlipped = false;
        });
      }

      setState(() {
        firstCard = null;
        secondCard = null;
        isChecking = false;
      });
    });
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.emoji_events, color: Colors.amber, size: 32),
            SizedBox(width: 12),
            Text('Congratulations!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '🎉 You completed the memory game!',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Moves: $moves',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.accentBlue,
              ),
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
              _initializeGame();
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
          'Memory Match',
          style: TextStyle(
            color: AppColors.darkText,
            fontSize: isMobile ? 18 : 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.accentBlue),
            onPressed: _initializeGame,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Stats
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat('Moves', moves.toString(), Icons.touch_app),
                  _buildStat('Matches', '$matches/${icons.length}', Icons.check_circle),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Game Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    return _buildCard(cards[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.lightBlue.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accentBlue, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.lightText,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard(GameCard card) {
    return GestureDetector(
      onTap: () => _onCardTap(card.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: card.isMatched
              ? AppColors.softGreen
              : card.isFlipped
                  ? Colors.white
                  : AppColors.accentBlue,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: card.isFlipped || card.isMatched
              ? Icon(
                  card.icon,
                  size: 40,
                  color: card.isMatched ? Colors.green : AppColors.accentPurple,
                )
              : const Icon(
                  Icons.question_mark,
                  size: 40,
                  color: Colors.white,
                ),
        ),
      ),
    );
  }
}

class GameCard {
  final int id;
  final IconData icon;
  bool isFlipped;
  bool isMatched;

  GameCard({
    required this.id,
    required this.icon,
    this.isFlipped = false,
    this.isMatched = false,
  });
}