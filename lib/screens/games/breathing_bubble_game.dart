import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import '../../utils/app_colors.dart';

/// Breathing Bubble Game - Guided breathing exercise to calm your mind
class BreathingBubbleGame extends StatefulWidget {
  const BreathingBubbleGame({super.key});

  @override
  State<BreathingBubbleGame> createState() => _BreathingBubbleGameState();
}

class _BreathingBubbleGameState extends State<BreathingBubbleGame>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  Timer? _phaseTimer;
  
  String currentPhase = 'Tap to Start';
  int breathCount = 0;
  int totalBreaths = 0;
  bool isActive = false;
  Color bubbleColor = AppColors.accentBlue;

  final int breathInDuration = 4;
  final int holdDuration = 4;
  final int breathOutDuration = 4;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    
    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _phaseTimer?.cancel();
    super.dispose();
  }

  void _startBreathing() {
    if (isActive) {
      _stopBreathing();
      return;
    }

    setState(() {
      isActive = true;
      breathCount = 0;
    });
    _breathIn();
  }

  void _breathIn() {
    if (!isActive) return;
    
    setState(() {
      currentPhase = 'Breathe In...';
      bubbleColor = AppColors.accentBlue;
    });

    _controller.duration = Duration(seconds: breathInDuration);
    _controller.forward(from: 0);

    _phaseTimer?.cancel();
    _phaseTimer = Timer(Duration(seconds: breathInDuration), _hold);
  }

  void _hold() {
    if (!isActive) return;
    
    setState(() {
      currentPhase = 'Hold...';
      bubbleColor = AppColors.lavender;
    });

    _phaseTimer?.cancel();
    _phaseTimer = Timer(Duration(seconds: holdDuration), _breathOut);
  }

  void _breathOut() {
    if (!isActive) return;
    
    setState(() {
      currentPhase = 'Breathe Out...';
      bubbleColor = AppColors.softGreen;
    });

    _controller.duration = Duration(seconds: breathOutDuration);
    _controller.reverse(from: 1);

    _phaseTimer?.cancel();
    _phaseTimer = Timer(Duration(seconds: breathOutDuration), () {
      setState(() {
        breathCount++;
        totalBreaths++;
      });

      if (breathCount < 5) {
        _breathIn();
      } else {
        _completeCycle();
      }
    });
  }

  void _completeCycle() {
    setState(() {
      currentPhase = 'Cycle Complete! 🎉';
      isActive = false;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          currentPhase = 'Tap to Start';
          breathCount = 0;
        });
      }
    });
  }

  void _stopBreathing() {
    setState(() {
      isActive = false;
      currentPhase = 'Paused';
    });
    _controller.stop();
    _phaseTimer?.cancel();

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && !isActive) {
        setState(() {
          currentPhase = 'Tap to Start';
          breathCount = 0;
        });
        _controller.reset();
      }
    });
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
          'Breathing Bubble',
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
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.accentBlue,
                        size: 32,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Follow the bubble\'s rhythm',
                        style: TextStyle(
                          fontSize: isMobile ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '4 seconds in • 4 seconds hold • 4 seconds out',
                        style: TextStyle(
                          fontSize: isMobile ? 13 : 14,
                          color: AppColors.lightText,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // Breathing Bubble
                GestureDetector(
                  onTap: _startBreathing,
                  child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Container(
                        width: 280 * _animation.value,
                        height: 280 * _animation.value,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              bubbleColor.withOpacity(0.3),
                              bubbleColor.withOpacity(0.6),
                              bubbleColor,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: bubbleColor.withOpacity(0.4),
                              blurRadius: 30 * _animation.value,
                              spreadRadius: 10 * _animation.value,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            currentPhase,
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 60),

                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStatCard(
                      'This Cycle',
                      '$breathCount/5',
                      Icons.loop,
                      isMobile,
                    ),
                    const SizedBox(width: 16),
                    _buildStatCard(
                      'Total Breaths',
                      '$totalBreaths',
                      Icons.air,
                      isMobile,
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Control Button
                ElevatedButton.icon(
                  onPressed: _startBreathing,
                  icon: Icon(isActive ? Icons.pause : Icons.play_arrow),
                  label: Text(isActive ? 'Pause' : 'Start Breathing'),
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

                const SizedBox(height: 20),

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
                      _buildBenefit('Reduces stress and anxiety'),
                      _buildBenefit('Improves focus and clarity'),
                      _buildBenefit('Lowers blood pressure'),
                      _buildBenefit('Promotes relaxation'),
                    ],
                  ),
                ),
              ],
            ),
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
              textAlign: TextAlign.center,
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