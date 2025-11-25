import 'package:equatable/equatable.dart';

/// Individual food item in a meal
class MealItem extends Equatable {
  final String foodId;
  final String foodName;
  final double quantity; // Number of servings
  final double calories;
  final double protein;
  final double carbs;
  final double fats;

  const MealItem({
    required this.foodId,
    required this.foodName,
    required this.quantity,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
  });

  @override
  List<Object?> get props => [
    foodId,
    foodName,
    quantity,
    calories,
    protein,
    carbs,
    fats,
  ];
}

/// Meal entity (breakfast, lunch, dinner, snack)
class Meal extends Equatable {
  final String id;
  final String userId;
  final String mealType; // Breakfast, Lunch, Dinner, Snack
  final DateTime dateTime;
  final List<MealItem> items;
  final String? notes;

  // Calculated totals
  final double totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFats;

  const Meal({
    required this.id,
    required this.userId,
    required this.mealType,
    required this.dateTime,
    required this.items,
    this.notes,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFats,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    mealType,
    dateTime,
    items,
    notes,
    totalCalories,
    totalProtein,
    totalCarbs,
    totalFats,
  ];
}
