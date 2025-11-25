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

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      servingSize: (json['serving_size'] as num?)?.toDouble() ?? 0,
      servingUnit: json['serving_unit'] as String? ?? 'g',
      calories: (json['calories'] as num?)?.toDouble() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbohydrates: (json['carbohydrates'] as num?)?.toDouble() ?? 0,
      fats: (json['fats'] as num?)?.toDouble() ?? 0,
      fiber: (json['fiber'] as num?)?.toDouble() ?? 0,
      sodium: (json['sodium'] as num?)?.toDouble(),
      sugar: (json['sugar'] as num?)?.toDouble(),
      saturatedFat: (json['saturated_fat'] as num?)?.toDouble(),
      imageUrl: json['image_url'] as String?,
      barcode: json['barcode'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'serving_size': servingSize,
      'serving_unit': servingUnit,
      'calories': calories,
      'protein': protein,
      'carbohydrates': carbohydrates,
      'fats': fats,
      'fiber': fiber,
      'sodium': sodium,
      'sugar': sugar,
      'saturated_fat': saturatedFat,
      'image_url': imageUrl,
      'barcode': barcode,
      'is_verified': isVerified,
      'created_at': createdAt.toIso8601String(),
    };
  }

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
