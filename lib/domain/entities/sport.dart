import 'package:equatable/equatable.dart';

/// Sport/Activity entity
class Sport extends Equatable {
  final String id;
  final String name;
  final String description;
  final String category; // Cardio, Strength, Flexibility, Sports, etc.
  final String? imageUrl;
  final double caloriesPerHour; // Average calories burned per hour
  final String difficulty; // Beginner, Intermediate, Advanced
  final List<String> muscleGroups; // Targeted muscle groups
  final List<String> equipment; // Required equipment
  final bool isActive;
  final DateTime createdAt;

  const Sport({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    this.imageUrl,
    required this.caloriesPerHour,
    this.difficulty = 'Beginner',
    this.muscleGroups = const [],
    this.equipment = const [],
    this.isActive = true,
    required this.createdAt,
  });

  factory Sport.fromJson(Map<String, dynamic> json) {
    return Sport(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      caloriesPerHour: (json['calories_per_hour'] as num?)?.toDouble() ?? 0,
      difficulty: json['difficulty'] as String? ?? 'Beginner',
      muscleGroups: json['muscle_groups'] != null
          ? List<String>.from(json['muscle_groups'] as List)
          : [],
      equipment: json['equipment'] != null
          ? List<String>.from(json['equipment'] as List)
          : [],
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'image_url': imageUrl,
      'calories_per_hour': caloriesPerHour,
      'difficulty': difficulty,
      'muscle_groups': muscleGroups,
      'equipment': equipment,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    category,
    imageUrl,
    caloriesPerHour,
    difficulty,
    muscleGroups,
    equipment,
    isActive,
    createdAt,
  ];
}
