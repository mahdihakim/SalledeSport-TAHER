import 'package:equatable/equatable.dart';

/// Nutrition Plan entity - diet plan for members
class NutritionPlan extends Equatable {
  final String id;
  final String userId; // Member this plan is for
  final String? trainerId; // Trainer who created it (optional)
  final String name;
  final String description;

  // Daily goals
  final double dailyCalories;
  final double dailyProtein;
  final double dailyCarbs;
  final double dailyFats;

  // Plan details
  final DateTime startDate;
  final DateTime? endDate;
  final int durationDays;
  final String goal; // Weight Loss, Muscle Gain, Maintenance, etc.

  // Meal structure
  final int mealsPerDay;
  final List<String> mealTimes; // Breakfast 8:00, Lunch 12:00, etc.

  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const NutritionPlan({
    required this.id,
    required this.userId,
    this.trainerId,
    required this.name,
    required this.description,
    required this.dailyCalories,
    required this.dailyProtein,
    required this.dailyCarbs,
    required this.dailyFats,
    required this.startDate,
    this.endDate,
    this.durationDays = 30,
    this.goal = 'Maintenance',
    this.mealsPerDay = 3,
    this.mealTimes = const [],
    this.notes,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  factory NutritionPlan.fromJson(Map<String, dynamic> json) {
    final mealTimesList = json['meal_times'] as List<dynamic>? ?? [];
    return NutritionPlan(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      trainerId: json['trainer_id']?.toString(),
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dailyCalories: (json['daily_calories'] as num?)?.toDouble() ?? 0,
      dailyProtein: (json['daily_protein'] as num?)?.toDouble() ?? 0,
      dailyCarbs: (json['daily_carbs'] as num?)?.toDouble() ?? 0,
      dailyFats: (json['daily_fats'] as num?)?.toDouble() ?? 0,
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'] as String)
          : DateTime.now(),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
      durationDays: json['duration_days'] as int? ?? 30,
      goal: json['goal'] as String? ?? 'Maintenance',
      mealsPerDay: json['meals_per_day'] as int? ?? 3,
      mealTimes: mealTimesList.map((e) => e.toString()).toList(),
      notes: json['notes'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'trainer_id': trainerId,
      'name': name,
      'description': description,
      'daily_calories': dailyCalories,
      'daily_protein': dailyProtein,
      'daily_carbs': dailyCarbs,
      'daily_fats': dailyFats,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'duration_days': durationDays,
      'goal': goal,
      'meals_per_day': mealsPerDay,
      'meal_times': mealTimes,
      'notes': notes,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    trainerId,
    name,
    description,
    dailyCalories,
    dailyProtein,
    dailyCarbs,
    dailyFats,
    startDate,
    endDate,
    durationDays,
    goal,
    mealsPerDay,
    mealTimes,
    notes,
    isActive,
    createdAt,
    updatedAt,
  ];
}
