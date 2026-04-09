/// Food database with calorie information
class FoodDatabase {
  static const Map<String, int> foods = {
    // Breakfast items
    'Oatmeal (1 cup)': 150,
    'Scrambled Eggs (2)': 180,
    'Whole Wheat Toast': 80,
    'Banana': 105,
    'Greek Yogurt': 130,
    'Coffee with milk': 30,
    'Orange Juice': 110,
    'Pancakes (2)': 220,
    'Bagel with Cream Cheese': 350,
    'Avocado Toast': 250,

    // Lunch items
    'Grilled Chicken Breast': 165,
    'Brown Rice (1 cup)': 218,
    'Mixed Vegetables': 80,
    'Quinoa Bowl': 280,
    'Salad with dressing': 150,
    'Whole Wheat Sandwich': 320,
    'Tuna Salad': 200,
    'Chicken Caesar Salad': 340,
    'Veggie Wrap': 280,
    'Pasta with Tomato Sauce': 350,

    // Dinner items
    'Grilled Salmon': 280,
    'Baked Sweet Potato': 180,
    'Steamed Broccoli': 55,
    'Chicken Stir Fry': 350,
    'Vegetable Soup': 120,
    'Beef Steak (4oz)': 310,
    'Fish Tacos (2)': 380,
    'Shrimp Pasta': 420,
    'Vegetable Curry': 290,
    'Roasted Chicken Thighs': 250,

    // Snacks
    'Apple': 95,
    'Almonds (handful)': 160,
    'Protein Bar': 200,
    'Carrot Sticks': 35,
    'Dark Chocolate (2 squares)': 100,
    'Trail Mix': 150,
    'Hummus with Crackers': 180,
    'String Cheese': 80,
    'Popcorn (3 cups)': 90,
    'Granola Bar': 140,
  };

  /// Get all food names
  static List<String> getFoodNames() {
    return foods.keys.toList()..sort();
  }

  /// Get food names by category (meal type)
  static List<String> getFoodsByCategory(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return foods.keys
            .where(
              (name) =>
                  name.contains('Oatmeal') ||
                  name.contains('Eggs') ||
                  name.contains('Toast') ||
                  name.contains('Banana') ||
                  name.contains('Yogurt') ||
                  name.contains('Coffee') ||
                  name.contains('Juice') ||
                  name.contains('Pancakes') ||
                  name.contains('Bagel') ||
                  name.contains('Avocado Toast'),
            )
            .toList();
      case 'lunch':
        return foods.keys
            .where(
              (name) =>
                  name.contains('Chicken Breast') ||
                  name.contains('Rice') ||
                  name.contains('Quinoa') ||
                  name.contains('Salad') ||
                  name.contains('Sandwich') ||
                  name.contains('Tuna') ||
                  name.contains('Wrap') ||
                  name.contains('Pasta') ||
                  name.contains('Vegetables'),
            )
            .toList();
      case 'dinner':
        return foods.keys
            .where(
              (name) =>
                  name.contains('Salmon') ||
                  name.contains('Potato') ||
                  name.contains('Broccoli') ||
                  name.contains('Stir Fry') ||
                  name.contains('Soup') ||
                  name.contains('Steak') ||
                  name.contains('Tacos') ||
                  name.contains('Curry') ||
                  name.contains('Thighs') ||
                  name.contains('Shrimp'),
            )
            .toList();
      case 'snacks':
        return foods.keys
            .where(
              (name) =>
                  name.contains('Apple') ||
                  name.contains('Almonds') ||
                  name.contains('Protein Bar') ||
                  name.contains('Carrot') ||
                  name.contains('Chocolate') ||
                  name.contains('Trail Mix') ||
                  name.contains('Hummus') ||
                  name.contains('Cheese') ||
                  name.contains('Popcorn') ||
                  name.contains('Granola'),
            )
            .toList();
      default:
        return getFoodNames();
    }
  }

  /// Get calories for a food item
  static int getCalories(String foodName) {
    return foods[foodName] ?? 0;
  }

  /// Search foods by query
  static List<String> searchFoods(String query) {
    if (query.isEmpty) return getFoodNames();

    return foods.keys
        .where((name) => name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
