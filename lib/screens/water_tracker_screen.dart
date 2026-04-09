import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';

/// Water Tracker Screen
/// Track daily water intake with 8 glass goal
class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  static const List<String> _motivationalQuotes = [
    'Water is the driving force of all nature.',
    'Drinking water is like washing out your insides.',
    'Stay hydrated, stay healthy!',
    'Your body is 60% water. Drink up!',
    'Water: The most natural medicine.',
    'Hydration is the foundation of good health.',
    'Every cell in your body needs water.',
    'Water is life\'s most essential nutrient.',
  ];

  String _getMotivationalQuote(int count, int goal) {
    if (count == 0) {
      return 'Start your hydration journey today!';
    } else if (count < goal ~/ 2) {
      return 'Great start! Keep going!';
    } else if (count < goal) {
      return 'You\'re doing amazing! Almost there!';
    } else {
      return 'Excellent! You\'ve reached your goal!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Tracker'),
        actions: [
          Consumer<AppState>(
            builder: (context, appState, child) {
              return IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Reset Water Count'),
                      content: const Text(
                        'Are you sure you want to reset today\'s water count?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            appState.resetWater();
                            Navigator.pop(context);
                          },
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final waterCount = appState.waterCount;
          final waterGoal = appState.waterGoal;
          final progress = (waterCount / waterGoal).clamp(0.0, 1.0);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                // Progress Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Today\'s Water Intake',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: AppColors.white.withOpacity(0.9)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$waterCount',
                            style: Theme.of(context).textTheme.displayLarge
                                ?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 72,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              ' / $waterGoal glasses',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: AppColors.white.withOpacity(0.9),
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      // Progress Bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 12,
                          backgroundColor: AppColors.white.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        '${(progress * 100).toInt()}% of daily goal',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                // Motivational Quote
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(
                      color: const Color(0xFF2196F3).withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.format_quote,
                        color: Color(0xFF2196F3),
                        size: 32,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          _getMotivationalQuote(waterCount, waterGoal),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontStyle: FontStyle.italic,
                                color: AppColors.textDark,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                // Water Glasses Grid
                Text(
                  'Tap to track your water intake',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: AppSpacing.md,
                    mainAxisSpacing: AppSpacing.md,
                  ),
                  itemCount: waterGoal,
                  itemBuilder: (context, index) {
                    final isFilled = index < waterCount;
                    return _WaterGlass(
                      index: index + 1,
                      isFilled: isFilled,
                      onTap: () {
                        if (isFilled) {
                          appState.decrementWater();
                        } else {
                          appState.incrementWater();
                        }
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                // Quick Actions
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: waterCount < waterGoal
                            ? () => appState.incrementWater()
                            : null,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Glass'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: waterCount > 0
                            ? () => appState.decrementWater()
                            : null,
                        icon: const Icon(Icons.remove),
                        label: const Text('Remove'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: const BorderSide(color: AppColors.error),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                // Water Benefits
                _BenefitsSection(),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Water Glass Widget
class _WaterGlass extends StatelessWidget {
  final int index;
  final bool isFilled;
  final VoidCallback onTap;

  const _WaterGlass({
    required this.index,
    required this.isFilled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isFilled ? const Color(0xFF2196F3) : AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: isFilled ? const Color(0xFF2196F3) : AppColors.borderColor,
            width: 2,
          ),
          boxShadow: isFilled
              ? [
                  BoxShadow(
                    color: const Color(0xFF2196F3).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.water_drop,
              size: 32,
              color: isFilled ? AppColors.white : AppColors.textGray,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '$index',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isFilled ? AppColors.white : AppColors.textGray,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Benefits Section
class _BenefitsSection extends StatelessWidget {
  final List<Map<String, dynamic>> benefits = const [
    {
      'icon': Icons.psychology,
      'title': 'Improves Brain Function',
      'color': Color(0xFF9C27B0),
    },
    {
      'icon': Icons.favorite,
      'title': 'Boosts Energy',
      'color': Color(0xFFE91E63),
    },
    {
      'icon': Icons.spa,
      'title': 'Helps Weight Loss',
      'color': Color(0xFF4CAF50),
    },
    {
      'icon': Icons.clean_hands,
      'title': 'Flushes Toxins',
      'color': Color(0xFF2196F3),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Benefits of Staying Hydrated',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        ...benefits.map(
          (benefit) => _BenefitItem(
            icon: benefit['icon'],
            title: benefit['title'],
            color: benefit['color'],
          ),
        ),
      ],
    );
  }
}

/// Benefit Item
class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.lightBg, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
