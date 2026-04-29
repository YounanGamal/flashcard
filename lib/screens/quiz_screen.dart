import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flashcard_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/flip_card.dart';
import 'manage_cards_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final GlobalKey<FlipCardState> _cardKey = GlobalKey<FlipCardState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Study Flow',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 24,
            letterSpacing: -0.5,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ManageCardsScreen()),
              );
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.settings_rounded, size: 20),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Consumer<FlashcardProvider>(
        builder: (context, provider, child) {
          final card = provider.currentCard;

          return Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.bgDark,
                  Color(0xFF090915),
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Progress Indicator
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: provider.totalCards > 0 
                                ? (provider.currentIndex + 1) / provider.totalCards 
                                : 0,
                              backgroundColor: AppTheme.surface,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                              minHeight: 8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '${provider.currentIndex + 1}/${provider.totalCards}',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // The Card
                    if (card != null)
                      SizedBox(
                        height: 400,
                        child: FlipCard(
                          key: _cardKey,
                          question: card.question,
                          answer: card.answer,
                          category: card.category,
                        ),
                      )
                    else
                      _buildEmptyState(),
                    const Spacer(),
                    // Controls
                    Padding(
                      padding: const EdgeInsets.only(bottom: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildNavButton(
                            icon: Icons.arrow_back_ios_new_rounded,
                            onPressed: provider.hasPrevious
                                ? () {
                                    _cardKey.currentState?.resetFlip();
                                    provider.goToPrevious();
                                  }
                                : null,
                          ),
                          GestureDetector(
                            onTap: () => _cardKey.currentState?.flip(),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [AppTheme.primary, Color(0xFF6C5DD3)],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primary.withOpacity(0.3),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'Show Answer',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          _buildNavButton(
                            icon: Icons.arrow_forward_ios_rounded,
                            onPressed: provider.hasNext
                                ? () {
                                    _cardKey.currentState?.resetFlip();
                                    provider.goToNext();
                                  }
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNavButton({required IconData icon, VoidCallback? onPressed}) {
    final bool isDisabled = onPressed == null;
    return IconButton(
      onPressed: onPressed,
      icon: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDisabled ? Colors.transparent : AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDisabled ? Colors.transparent : AppTheme.divider,
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: isDisabled ? AppTheme.textSecondary.withOpacity(0.2) : AppTheme.textPrimary,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.style_outlined,
          size: 80,
          color: AppTheme.textSecondary.withOpacity(0.2),
        ),
        const SizedBox(height: 24),
        const Text(
          'No flashcards yet',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Add your first card to start studying!',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
