import 'package:equatable/equatable.dart';

/// Food/Nutrition entity
class Food extends Equatable {
  final String id;
  final String name;
  final String category; // Protein, Carbs, Fats, Vegetables, Fruits, etc.
  final double servingSize; // in grams
  final String servingUnit; // g, ml, cup, etc.

  // Macronutrients per serving
  final double calories;
  final double protein; // in grams
  final double carbohydrates; // in grams
  final double fats; // in grams
  final double fiber; // in grams

  // Micronutrients (optional)
  final double? sodium; // in mg
  final double? sugar; // in grams
  final double? saturatedFat; // in grams

  final String? imageUrl;
  final String? barcode;
  final bool isVerified;
  final DateTime createdAt;

  const Food({
    required this.id,
    required this.name,
    required this.category,
    required this.servingSize,
    this.servingUnit = 'g',
    required this.calories,
    required this.protein,
    required this.carbohydrates,
    required this.fats,
    this.fiber = 0,
    this.sodium,
    this.sugar,
    this.saturatedFat,
    this.imageUrl,
    this.barcode,
    this.isVerified = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    category,
    servingSize,
    servingUnit,
    calories,
    protein,
    carbohydrates,
    fats,
    fiber,
    sodium,
    sugar,
    saturatedFat,
    imageUrl,
    barcode,
    isVerified,
    createdAt,
  ];
}
