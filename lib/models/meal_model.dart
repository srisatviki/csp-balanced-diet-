/// Meal types
enum MealType {
  breakfast,
  lunch,
  dinner,
  snacks;

  /// Get display name
  String get displayName {
    switch (this) {
      case MealType.breakfast:
        return 'Breakfast';
      case MealType.lunch:
        return 'Lunch';
      case MealType.dinner:
        return 'Dinner';
      case MealType.snacks:
        return 'Snacks';
    }
  }

  /// Get icon emoji
  String get icon {
    switch (this) {
      case MealType.breakfast:
        return '🌅';
      case MealType.lunch:
        return '🌞';
      case MealType.dinner:
        return '🌙';
      case MealType.snacks:
        return '🍪';
    }
  }
}

/// Meal model
class MealModel {
  final String id;
  final String name;
  final int calories;
  final MealType type;
  final DateTime timestamp;

  MealModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.type,
    required this.timestamp,
  });

  /// Get formatted time
  String get formattedTime {
    final hour = timestamp.hour;
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  /// Get formatted date
  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Create from JSON
  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'],
      name: json['name'],
      calories: json['calories'],
      type: MealType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MealType.breakfast,
      ),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
