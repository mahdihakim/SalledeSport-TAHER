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

  factory MealItem.fromJson(Map<String, dynamic> json) {
    return MealItem(
      foodId: json['food_id']?.toString() ?? '',
      foodName: json['food_name'] as String? ?? '',
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0,
      calories: (json['calories'] as num?)?.toDouble() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbs: (json['carbs'] as num?)?.toDouble() ?? 0,
      fats: (json['fats'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'food_id': foodId,
      'food_name': foodName,
      'quantity': quantity,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
    };
  }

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

  factory Meal.fromJson(Map<String, dynamic> json) {
    final itemsList = json['items'] as List<dynamic>? ?? [];
    return Meal(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      mealType: json['meal_type'] as String? ?? '',
      dateTime: json['meal_time'] != null
          ? DateTime.parse(json['meal_time'] as String)
          : DateTime.now(),
      items: itemsList
          .map((item) => MealItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      notes: json['notes'] as String?,
      totalCalories: (json['total_calories'] as num?)?.toDouble() ?? 0,
      totalProtein: (json['total_protein'] as num?)?.toDouble() ?? 0,
      totalCarbs: (json['total_carbs'] as num?)?.toDouble() ?? 0,
      totalFats: (json['total_fats'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'meal_type': mealType,
      'meal_time': dateTime.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
      'notes': notes,
      'total_calories': totalCalories,
      'total_protein': totalProtein,
      'total_carbs': totalCarbs,
      'total_fats': totalFats,
    };
  }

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
