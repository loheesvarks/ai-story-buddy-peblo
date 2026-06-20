import 'package:flutter/material.dart';
import '../models/quiz_model.dart';

class QuizWidget extends StatefulWidget {
  final QuizModel quiz;
  final int? selectedIndex;
  final bool showShake;
  final bool isAnswered;
  final Function(int) onOptionSelected;

  const QuizWidget({
    super.key,
    required this.quiz,
    required this.selectedIndex,
    required this.showShake,
    required this.isAnswered,
    required this.onOptionSelected,
  });

  @override
  State<QuizWidget> createState() => _QuizWidgetState();
}

class _QuizWidgetState extends State<QuizWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _shakeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(
        parent: _shakeController,
        curve: Curves.elasticIn,
      ),
    );
  }

  @override
  void didUpdateWidget(QuizWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showShake && !oldWidget.showShake) {
      _shakeController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: widget.showShake
              ? Offset(_shakeAnimation.value * (widget.showShake ? 1 : 0), 0)
              : Offset.zero,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.showShake
                    ? Colors.red
                    : const Color(0xFF6B4CE6).withOpacity(0.3),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFC700).withOpacity(0.2),
                  blurRadius: 20,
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
                      Icons.quiz,
                      color: Color(0xFFFFC700),
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Quiz Time!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFC700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Question - dynamically rendered
                Text(
                  widget.quiz.question,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D2D2D),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                
                // Options - dynamically rendered from JSON
                ...List.generate(
                  widget.quiz.options.length,
                  (index) => _buildOption(
                    widget.quiz.options[index],
                    index,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption(String option, int index) {
    final isSelected = widget.selectedIndex == index;
    final isCorrect = option == widget.quiz.answer;
    final showResult = widget.isAnswered && isSelected;

    Color backgroundColor = Colors.grey.shade100;
    Color borderColor = const Color(0xFF6B4CE6).withOpacity(0.3);
    Color textColor = const Color(0xFF2D2D2D);
    IconData? icon;

    if (showResult) {
      if (isCorrect) {
        backgroundColor = Colors.green.shade50;
        borderColor = Colors.green;
        textColor = Colors.green.shade800;
        icon = Icons.check_circle;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isAnswered ? null : () => widget.onOptionSelected(index),
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: borderColor,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF6B4CE6).withOpacity(0.2),
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index), // A, B, C, D...
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6B4CE6),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
                if (icon != null)
                  Icon(
                    icon,
                    color: Colors.green,
                    size: 28,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
