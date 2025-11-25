import '../../domain/entities/exercise.dart' as domain;

/// Exercise Model - Data layer representation of Exercise entity
class ExerciseModel extends domain.Exercise {
  const ExerciseModel({
    required super.id,
    required super.name,
    required super.description,
    super.videoUrl,
    super.imageUrl,
    required super.muscleGroup,
    required super.category,
    required super.equipment,
    required super.difficulty,
    super.estimatedCaloriesPerMinute,
    super.instructions,
    required super.createdAt,
  });

  /// Create ExerciseModel from JSON
  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      videoUrl: json['videoUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
      muscleGroup: json['muscleGroup'] as String,
      category: json['category'] as String,
      equipment: json['equipment'] as String,
      difficulty: json['difficulty'] as String,
      estimatedCaloriesPerMinute: json['estimatedCaloriesPerMinute'] as int?,
      instructions: json['instructions'] != null
          ? List<String>.from(json['instructions'] as List)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Convert ExerciseModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'videoUrl': videoUrl,
      'imageUrl': imageUrl,
      'muscleGroup': muscleGroup,
      'category': category,
      'equipment': equipment,
      'difficulty': difficulty,
      'estimatedCaloriesPerMinute': estimatedCaloriesPerMinute,
      'instructions': instructions,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create ExerciseModel from domain Exercise entity
  factory ExerciseModel.fromEntity(domain.Exercise exercise) {
    return ExerciseModel(
      id: exercise.id,
      name: exercise.name,
      description: exercise.description,
      videoUrl: exercise.videoUrl,
      imageUrl: exercise.imageUrl,
      muscleGroup: exercise.muscleGroup,
      category: exercise.category,
      equipment: exercise.equipment,
      difficulty: exercise.difficulty,
      estimatedCaloriesPerMinute: exercise.estimatedCaloriesPerMinute,
      instructions: exercise.instructions,
      createdAt: exercise.createdAt,
    );
  }
}
