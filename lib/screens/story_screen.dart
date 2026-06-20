import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../models/quiz_model.dart';
import '../providers/story_provider.dart';
import '../widgets/ai_buddy_widget.dart';
import '../widgets/story_card.dart';
import '../widgets/quiz_widget.dart';
import '../widgets/success_overlay.dart';

class StoryScreen extends StatefulWidget {
  final StoryModel? story;
  
  const StoryScreen({super.key, this.story});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _quizSlideController;
  late Animation<Offset> _quizSlideAnimation;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    
    _quizSlideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    _quizSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _quizSlideController,
      curve: Curves.easeOutBack,
    ));
    
    // Set the story if provided
    if (widget.story != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<StoryProvider>().setStory(widget.story!);
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _quizSlideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<StoryProvider>(
          builder: (context, provider, child) {
            // Trigger animations based on state
            if (provider.state == StoryState.quizRevealed && !_quizSlideController.isCompleted) {
              _quizSlideController.forward();
            }
            
            if (provider.state == StoryState.quizAnswered && provider.isCorrectAnswer) {
              _confettiController.play();
            }

            return Stack(
              children: [
                // Background gradient
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFFFFF8E7),
                        const Color(0xFFFFE8F5),
                      ],
                    ),
                  ),
                ),
                
                // Main content
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Back button and Title row
                      Row(
                        children: [
                          if (widget.story != null)
                            IconButton(
                              icon: const Icon(Icons.arrow_back, size: 28),
                              color: const Color(0xFF6B4CE6),
                              onPressed: () => Navigator.pop(context),
                            ),
                          Expanded(
                            child: Text(
                              widget.story?.title ?? '✨ AI Story Buddy ✨',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6B4CE6),
                              ),
                              textAlign: widget.story != null ? TextAlign.left : TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      
                      // AI Buddy Character
                      AiBuddyWidget(
                        state: provider.state,
                        isCorrectAnswer: provider.isCorrectAnswer,
                      ),
                      const SizedBox(height: 24),
                      
                      // Story Card
                      StoryCard(
                        storyText: provider.storyText,
                        state: provider.state,
                      ),
                      const SizedBox(height: 24),
                      
                      // Read Story Button or Loading State
                      if (provider.state == StoryState.initial ||
                          provider.state == StoryState.error)
                        _buildReadButton(context, provider),
                      
                      if (provider.state == StoryState.loading)
                        _buildLoadingIndicator(),
                      
                      if (provider.state == StoryState.playing)
                        _buildPlayingIndicator(provider),
                      
                      // Error Message
                      if (provider.errorMessage != null)
                        _buildErrorMessage(provider),
                      
                      const SizedBox(height: 24),
                      
                      // Quiz Widget (with slide animation)
                      if (provider.state == StoryState.quizRevealed ||
                          provider.state == StoryState.quizAnswered)
                        SlideTransition(
                          position: _quizSlideAnimation,
                          child: QuizWidget(
                            quiz: provider.quiz!,
                            selectedIndex: provider.selectedOptionIndex,
                            showShake: provider.showShakeAnimation,
                            isAnswered: provider.state == StoryState.quizAnswered,
                            onOptionSelected: provider.selectOption,
                          ),
                        ),
                    ],
                  ),
                ),
                
                // Success Overlay
                if (provider.state == StoryState.quizAnswered && provider.isCorrectAnswer)
                  SuccessOverlay(
                    onPlayAgain: provider.resetStory,
                  ),
                
                // Confetti
                Align(
                  alignment: Alignment.topCenter,
                  child: ConfettiWidget(
                    confettiController: _confettiController,
                    blastDirectionality: BlastDirectionality.explosive,
                    particleDrag: 0.05,
                    emissionFrequency: 0.05,
                    numberOfParticles: 50,
                    gravity: 0.1,
                    shouldLoop: false,
                    colors: const [
                      Color(0xFF6B4CE6),
                      Color(0xFFFF6B9D),
                      Color(0xFFFFC700),
                      Color(0xFF00D9FF),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildReadButton(BuildContext context, StoryProvider provider) {
    return ElevatedButton(
      onPressed: provider.playStory,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6B4CE6),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 8,
        shadowColor: const Color(0xFF6B4CE6).withOpacity(0.4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.play_circle_filled, size: 32),
          SizedBox(width: 12),
          Text(
            'Read Me a Story!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Column(
      children: [
        const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6B4CE6)),
        ),
        const SizedBox(height: 16),
        const Text(
          'Preparing your story...',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF6B4CE6),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildPlayingIndicator(StoryProvider provider) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF6B4CE6).withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.volume_up_rounded,
                size: 48,
                color: Color(0xFF6B4CE6),
              ),
              const SizedBox(height: 12),
              const Text(
                'Reading story...',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF6B4CE6),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: provider.stopAudio,
                icon: const Icon(Icons.stop),
                label: const Text('Stop'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B9D),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorMessage(StoryProvider provider) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade700),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  provider.errorMessage!,
                  style: TextStyle(
                    color: Colors.red.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: provider.playStory,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
            ),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}
