import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../models/meal_model.dart';
import 'storage_service.dart';

/// Application state management using Provider
class AppState extends ChangeNotifier {
  final StorageService _storageService = StorageService();

  // User data
  UserModel? _user;
  UserModel? get user => _user;

  // Meal history
  List<MealModel> _mealHistory = [];
  List<MealModel> get mealHistory => _mealHistory;

  // Water tracking
  int _waterCount = 0;
  int get waterCount => _waterCount;
  int get waterGoal => 8;

  // Loading state
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  // Authentication state
  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  AppState() {
    _initialize();
  }

  /// Initialize app state from storage
  Future<void> _initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await _storageService.loadUser();
      _mealHistory = await _storageService.loadMealHistory();
      _waterCount = await _storageService.loadWaterCount();
      _isAuthenticated = _user != null;
    } catch (e) {
      debugPrint('Error loading data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Register/Login user
  Future<void> registerUser(UserModel user) async {
    _user = user;
    _isAuthenticated = true;
    await _storageService.saveUser(user);
    notifyListeners();
  }

  /// Update user data
  Future<void> updateUser(UserModel user) async {
    _user = user;
    await _storageService.saveUser(user);
    notifyListeners();
  }

  /// Logout user
  Future<void> logout() async {
    _user = null;
    _isAuthenticated = false;
    _mealHistory = [];
    _waterCount = 0;
    await _storageService.clearAll();
    notifyListeners();
  }

  /// Add meal to history
  Future<void> addMeal(MealModel meal) async {
    _mealHistory.insert(0, meal);
    await _storageService.saveMealHistory(_mealHistory);
    notifyListeners();
  }

  /// Remove meal from history
  Future<void> removeMeal(String mealId) async {
    _mealHistory.removeWhere((m) => m.id == mealId);
    await _storageService.saveMealHistory(_mealHistory);
    notifyListeners();
  }

  /// Get total calories for today
  int get todayCalories {
    final today = DateTime.now();
    return _mealHistory
        .where(
          (m) =>
              m.timestamp.day == today.day &&
              m.timestamp.month == today.month &&
              m.timestamp.year == today.year,
        )
        .fold(0, (sum, m) => sum + m.calories);
  }

  /// Get meals by type
  List<MealModel> getMealsByType(MealType type) {
    return _mealHistory.where((m) => m.type == type).toList();
  }

  /// Get meals by date range
  List<MealModel> getMealsByDateRange(DateTime start, DateTime end) {
    return _mealHistory
        .where(
          (m) =>
              m.timestamp.isAfter(start.subtract(const Duration(days: 1))) &&
              m.timestamp.isBefore(end.add(const Duration(days: 1))),
        )
        .toList();
  }

  /// Increment water count
  Future<void> incrementWater() async {
    if (_waterCount < waterGoal) {
      _waterCount++;
      await _storageService.saveWaterCount(_waterCount);
      notifyListeners();
    }
  }

  /// Decrement water count
  Future<void> decrementWater() async {
    if (_waterCount > 0) {
      _waterCount--;
      await _storageService.saveWaterCount(_waterCount);
      notifyListeners();
    }
  }

  /// Reset water count (for new day)
  Future<void> resetWater() async {
    _waterCount = 0;
    await _storageService.saveWaterCount(0);
    notifyListeners();
  }
}
