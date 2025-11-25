import 'package:equatable/equatable.dart';

/// Exercise entity
class Exercise extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? videoUrl;
  final String? imageUrl;
  final String
  muscleGroup; // 'chest', 'back', 'legs', 'arms', 'core', 'shoulders', 'full_body'
  final String category; // 'strength', 'cardio', 'flexibility', 'balance'
  final String
  equipment; // 'none', 'dumbbells', 'barbell', 'machine', 'cable', 'resistance_band'
  final String difficulty; // 'beginner', 'intermediate', 'advanced'
  final int? estimatedCaloriesPerMinute;
  final List<String>? instructions;
  final DateTime createdAt;

  const Exercise({
    required this.id,
    required this.name,
    required this.description,
    this.videoUrl,
    this.imageUrl,
    required this.muscleGroup,
    required this.category,
    required this.equipment,
    required this.difficulty,
    this.estimatedCaloriesPerMinute,
    this.instructions,
    required this.createdAt,
  });

  Exercise copyWith({
    String? id,
    String? name,
    String? description,
    String? videoUrl,
    String? imageUrl,
    String? muscleGroup,
    String? category,
    String? equipment,
    String? difficulty,
    int? estimatedCaloriesPerMinute,
    List<String>? instructions,
    DateTime? createdAt,
  }) {
    return Exercise(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      videoUrl: videoUrl ?? this.videoUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      category: category ?? this.category,
      equipment: equipment ?? this.equipment,
      difficulty: difficulty ?? this.difficulty,
      estimatedCaloriesPerMinute:
          estimatedCaloriesPerMinute ?? this.estimatedCaloriesPerMinute,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    videoUrl,
    imageUrl,
    muscleGroup,
    category,
    equipment,
    difficulty,
    estimatedCaloriesPerMinute,
    instructions,
    createdAt,
  ];
}
