import 'package:flutter/material.dart';
import '../providers/story_provider.dart';

class StoryCard extends StatelessWidget {
  final String storyText;
  final StoryState state;

  const StoryCard({
    super.key,
    required this.storyText,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6B4CE6).withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_stories,
                color: Color(0xFF6B4CE6),
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text(
                'Story Time',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B4CE6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedOpacity(
            opacity: state == StoryState.playing ? 1.0 : 0.7,
            duration: const Duration(milliseconds: 300),
            child: Text(
              storyText,
              style: const TextStyle(
                fontSize: 18,
                height: 1.6,
                color: Color(0xFF2D2D2D),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
