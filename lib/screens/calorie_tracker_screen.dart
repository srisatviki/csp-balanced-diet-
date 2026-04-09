import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/meal_model.dart';
import '../services/app_state.dart';
import '../services/food_database.dart';
import '../theme/app_theme.dart';

/// Calorie Tracker Screen
/// Meal logging screen with tabs for different meal types
class CalorieTrackerScreen extends StatefulWidget {
  const CalorieTrackerScreen({super.key});

  @override
  State<CalorieTrackerScreen> createState() => _CalorieTrackerScreenState();
}

class _CalorieTrackerScreenState extends State<CalorieTrackerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Calories'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textGray,
          isScrollable: false,
          tabs: [
            Tab(text: MealType.breakfast.displayName),
            Tab(text: MealType.lunch.displayName),
            Tab(text: MealType.dinner.displayName),
            Tab(text: MealType.snacks.displayName),
          ],
        ),
      ),
      body: Column(
        children: [
          // Today's Total Calories
          _TotalCaloriesCard(),
          // Tabs Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                _MealTab(mealType: MealType.breakfast),
                _MealTab(mealType: MealType.lunch),
                _MealTab(mealType: MealType.dinner),
                _MealTab(mealType: MealType.snacks),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Total Calories Card
class _TotalCaloriesCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        final totalCalories = appState.todayCalories;
        const recommendedCalories = 2000;
        final progress = (totalCalories / recommendedCalories).clamp(0.0, 1.0);

        return Container(
          margin: const EdgeInsets.all(AppSpacing.md),
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryGreen.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today\'s Calories',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: AppColors.white.withOpacity(0.9)),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$totalCalories',
                            style: Theme.of(context).textTheme.displayLarge
                                ?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 40,
                                ),
                          ),
                          Text(
                            ' / $recommendedCalories cal',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColors.white.withOpacity(0.8),
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${(progress * 100).toInt()}%',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: AppColors.white.withOpacity(0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Meal Tab
class _MealTab extends StatefulWidget {
  final MealType mealType;

  const _MealTab({required this.mealType});

  @override
  State<_MealTab> createState() => _MealTabState();
}

class _MealTabState extends State<_MealTab> {
  String? _selectedFood;
  int _selectedCalories = 0;

  void _showAddMealDialog() {
    final foods = FoodDatabase.getFoodsByCategory(widget.mealType.name);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add ${widget.mealType.displayName}'),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _selectedFood,
                  decoration: const InputDecoration(
                    labelText: 'Select Food',
                    prefixIcon: Icon(Icons.restaurant),
                  ),
                  items: foods.map((food) {
                    return DropdownMenuItem(value: food, child: Text(food));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedFood = value;
                      _selectedCalories = FoodDatabase.getCalories(value ?? '');
                    });
                  },
                ),
                if (_selectedFood != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.lightBg,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Calories:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '$_selectedCalories cal',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: _selectedFood == null
                ? null
                : () {
                    _addMeal();
                    Navigator.pop(context);
                  },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _addMeal() {
    if (_selectedFood == null) return;

    final meal = MealModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _selectedFood!,
      calories: _selectedCalories,
      type: widget.mealType,
      timestamp: DateTime.now(),
    );

    Provider.of<AppState>(context, listen: false).addMeal(meal);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $_selectedFood to ${widget.mealType.displayName}'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );

    setState(() {
      _selectedFood = null;
      _selectedCalories = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        final meals = appState.getMealsByType(widget.mealType);
        final todayMeals = meals.where((m) {
          final now = DateTime.now();
          return m.timestamp.day == now.day &&
              m.timestamp.month == now.month &&
              m.timestamp.year == now.year;
        }).toList();

        final totalCalories = todayMeals.fold(0, (sum, m) => sum + m.calories);

        return Column(
          children: [
            // Meal Type Summary
            Container(
              margin: const EdgeInsets.all(AppSpacing.md),
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.lightBg, width: 2),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Center(
                      child: Text(
                        widget.mealType.icon,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.mealType.displayName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '$totalCalories calories',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: AppColors.primaryGreen),
                        ),
                      ],
                    ),
                  ),
                  FloatingActionButton.small(
                    onPressed: _showAddMealDialog,
                    backgroundColor: AppColors.primaryGreen,
                    child: const Icon(Icons.add, color: AppColors.white),
                  ),
                ],
              ),
            ),
            // Meals List
            Expanded(
              child: todayMeals.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.restaurant_outlined,
                            size: 64,
                            color: AppColors.textGray.withOpacity(0.5),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'No meals logged yet',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: AppColors.textGray),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          TextButton.icon(
                            onPressed: _showAddMealDialog,
                            icon: const Icon(Icons.add),
                            label: const Text('Add Meal'),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      itemCount: todayMeals.length,
                      itemBuilder: (context, index) {
                        final meal = todayMeals[index];
                        return _MealCard(meal: meal);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

/// Meal Card
class _MealCard extends StatelessWidget {
  final MealModel meal;

  const _MealCard({required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.lightBg, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.lightBg,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: const Icon(Icons.restaurant, color: AppColors.primaryGreen),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  meal.formattedTime,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${meal.calories}',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text('cal', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(width: AppSpacing.sm),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () {
              Provider.of<AppState>(context, listen: false).removeMeal(meal.id);
            },
          ),
        ],
      ),
    );
  }
}
