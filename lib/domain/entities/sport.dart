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
