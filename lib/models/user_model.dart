/// User data model
class UserModel {
  final String name;
  final String email;
  final double weight; // in kg
  final double height; // in cm
  final double goalWeight; // in kg
  final int age;
  final String gender; // 'male', 'female', 'other'
  final List<String> allergies;
  final List<String> medicalConditions;
  final String activityLevel;

  UserModel({
    required this.name,
    required this.email,
    required this.weight,
    required this.height,
    required this.goalWeight,
    required this.age,
    required this.gender,
    this.allergies = const [],
    this.medicalConditions = const [],
    this.activityLevel = 'moderate',
  });

  /// Calculate BMI
  double get bmi => weight / ((height / 100) * (height / 100));

  /// Get BMI category
  String get bmiCategory {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  /// Get BMI status emoji
  String get bmiEmoji {
    if (bmi < 18.5) return '⚠️';
    if (bmi < 25) return '✅';
    if (bmi < 30) return '⚠️';
    return '🚨';
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'weight': weight,
      'height': height,
      'goalWeight': goalWeight,
      'age': age,
      'gender': gender,
      'allergies': allergies,
      'medicalConditions': medicalConditions,
      'activityLevel': activityLevel,
    };
  }

  /// Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? 'User',
      email: json['email'] ?? '',
      weight: (json['weight'] ?? 70).toDouble(),
      height: (json['height'] ?? 170).toDouble(),
      goalWeight: (json['goalWeight'] ?? 65).toDouble(),
      age: json['age'] ?? 25,
      gender: json['gender'] ?? 'male',
      allergies: List<String>.from(json['allergies'] ?? []),
      medicalConditions: List<String>.from(json['medicalConditions'] ?? []),
      activityLevel: json['activityLevel'] ?? 'moderate',
    );
  }

  /// Copy with new values
  UserModel copyWith({
    String? name,
    String? email,
    double? weight,
    double? height,
    double? goalWeight,
    int? age,
    String? gender,
    List<String>? allergies,
    List<String>? medicalConditions,
    String? activityLevel,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      goalWeight: goalWeight ?? this.goalWeight,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      allergies: allergies ?? this.allergies,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      activityLevel: activityLevel ?? this.activityLevel,
    );
  }
}
