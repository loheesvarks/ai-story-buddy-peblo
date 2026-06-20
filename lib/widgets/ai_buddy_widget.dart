import 'package:flutter/material.dart';
import '../providers/story_provider.dart';

class AiBuddyWidget extends StatefulWidget {
  final StoryState state;
  final bool isCorrectAnswer;

  const AiBuddyWidget({
    super.key,
    required this.state,
    required this.isCorrectAnswer,
  });

  @override
  State<AiBuddyWidget> createState() => _AiBuddyWidgetState();
}

class _AiBuddyWidgetState extends State<AiBuddyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine buddy expression based on state
    String emoji = '🤖';
    Color bgColor = const Color(0xFF6B4CE6);

    if (widget.state == StoryState.playing) {
      emoji = '📖';
      bgColor = const Color(0xFFFF6B9D);
    } else if (widget.state == StoryState.quizRevealed) {
      emoji = '🤔';
      bgColor = const Color(0xFFFFC700);
    } else if (widget.state == StoryState.quizAnswered && widget.isCorrectAnswer) {
      emoji = '🎉';
      bgColor = const Color(0xFF00D9FF);
    }

    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -_bounceAnimation.value),
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bgColor.withOpacity(0.2),
              border: Border.all(
                color: bgColor,
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: bgColor.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Center(
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 80),
              ),
            ),
          ),
        );
      },
    );
  }
}
