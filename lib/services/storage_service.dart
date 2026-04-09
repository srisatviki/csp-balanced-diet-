import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/meal_model.dart';

/// Local storage service for persisting data
class StorageService {
  static const String _userKey = 'user_data';
  static const String _mealHistoryKey = 'meal_history';
  static const String _waterCountKey = 'water_count';
  static const String _waterDateKey = 'water_date';

  /// Save user data
  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  /// Load user data
  Future<UserModel?> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return UserModel.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  /// Save meal history
  Future<void> saveMealHistory(List<MealModel> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final mealsJson = meals.map((m) => m.toJson()).toList();
    await prefs.setString(_mealHistoryKey, jsonEncode(mealsJson));
  }

  /// Load meal history
  Future<List<MealModel>> loadMealHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final mealsJson = prefs.getString(_mealHistoryKey);
    if (mealsJson != null) {
      final List<dynamic> decoded = jsonDecode(mealsJson);
      return decoded.map((m) => MealModel.fromJson(m)).toList();
    }
    return [];
  }

  /// Save water count
  Future<void> saveWaterCount(int count) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_waterCountKey, count);
    await prefs.setString(_waterDateKey, DateTime.now().toIso8601String());
  }

  /// Load water count (resets if different day)
  Future<int> loadWaterCount() async {
    final prefs = await SharedPreferences.getInstance();
    final dateStr = prefs.getString(_waterDateKey);

    if (dateStr != null) {
      final savedDate = DateTime.parse(dateStr);
      final today = DateTime.now();

      // Reset if different day
      if (savedDate.day != today.day ||
          savedDate.month != today.month ||
          savedDate.year != today.year) {
        await saveWaterCount(0);
        return 0;
      }
    }

    return prefs.getInt(_waterCountKey) ?? 0;
  }

  /// Clear all data
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
