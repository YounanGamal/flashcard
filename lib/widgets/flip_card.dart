import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FlipCard extends StatefulWidget {
  final String question;
  final String answer;
  final String category;
  final VoidCallback? onFlip;

  const FlipCard({
    super.key,
    required this.question,
    required this.answer,
    required this.category,
    this.onFlip,
  });

  @override
  State<FlipCard> createState() => FlipCardState();
}

class FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isFlipped = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack),
    );
  }

  @override
  void didUpdateWidget(FlipCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset flip when card changes
    if (oldWidget.question != widget.question) {
      _isFlipped = false;
      _controller.reset();
    }
  }

  void flip() {
    if (_isFlipped) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    _isFlipped = !_isFlipped;
    widget.onFlip?.call();
  }

  void resetFlip() {
    if (_isFlipped) {
      _controller.reverse();
      _isFlipped = false;
    }
  }

  bool get isFlipped => _isFlipped;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * math.pi;
          final isShowingFront = angle < math.pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isShowingFront
                ? _buildFront()
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _buildBack(),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return _CardFace(
      isAnswer: false,
      category: widget.category,
      content: widget.question,
    );
  }

  Widget _buildBack() {
    return _CardFace(
      isAnswer: true,
      category: widget.category,
      content: widget.answer,
    );
  }
}

class _CardFace extends StatelessWidget {
  final bool isAnswer;
  final String category;
  final String content;

  const _CardFace({
    required this.isAnswer,
    required this.category,
    required this.content,
  });

  Color get _categoryColor {
    final colors = [
      AppTheme.primary,
      AppTheme.accent,
      AppTheme.accentGold,
      const Color(0xFFFF6B9D),
      const Color(0xFF4ECDC4),
    ];
    return colors[category.hashCode.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isAnswer
              ? [
                  const Color(0xFF1A1A40),
                  const Color(0xFF0D2040),
                ]
              : [
                  const Color(0xFF1C1A40),
                  const Color(0xFF2A1A50),
                ],
        ),
        border: Border.all(
          color: isAnswer
              ? AppTheme.accent.withOpacity(0.3)
              : AppTheme.primary.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isAnswer ? AppTheme.accent : AppTheme.primary)
                .withOpacity(0.15),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isAnswer ? AppTheme.accent : AppTheme.primary)
                    .withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -60,
            left: -30,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _categoryColor.withOpacity(0.05),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _categoryColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _categoryColor.withOpacity(0.4),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: _categoryColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (isAnswer ? AppTheme.accent : AppTheme.primary)
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isAnswer ? Icons.lightbulb_rounded : Icons.help_rounded,
                        color:
                            isAnswer ? AppTheme.accent : AppTheme.primaryLight,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  isAnswer ? 'ANSWER' : 'QUESTION',
                  style: TextStyle(
                    color: (isAnswer ? AppTheme.accent : AppTheme.primaryLight)
                        .withOpacity(0.7),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
                const Spacer(),
                Text(
                  content,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.left,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.touch_app_rounded,
                      color: AppTheme.textSecondary.withOpacity(0.5),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Tap to ${isAnswer ? 'see question' : 'reveal answer'}',
                      style: TextStyle(
                        color: AppTheme.textSecondary.withOpacity(0.5),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
