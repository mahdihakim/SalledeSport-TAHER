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
