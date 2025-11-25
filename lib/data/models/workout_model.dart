import '../../domain/entities/workout.dart' as domain;
import 'exercise_model.dart';

/// Workout Model - Data layer representation of Workout entity
class WorkoutModel extends domain.Workout {
  const WorkoutModel({
    required super.id,
    required super.name,
    required super.description,
    required super.exercises,
    required super.estimatedDurationMinutes,
    required super.difficulty,
    required super.category,
    super.imageUrl,
    super.createdBy,
    required super.createdAt,
  });

  /// Create WorkoutModel from JSON
  factory WorkoutModel.fromJson(Map<String, dynamic> json) {
    final exercisesList = json['exercises'] as List;
    final workoutExercises = exercisesList.map((exerciseJson) {
      final exercise = ExerciseModel.fromJson(
        exerciseJson['exercise'] as Map<String, dynamic>,
      );
      return domain.WorkoutExercise(
        exercise: exercise,
        sets: exerciseJson['sets'] as int,
        reps: exerciseJson['reps'] as int,
        restSeconds: exerciseJson['restSeconds'] as int?,
        notes: exerciseJson['notes'] as String?,
        orderIndex: exerciseJson['orderIndex'] as int,
      );
    }).toList();

    return WorkoutModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      exercises: workoutExercises,
      estimatedDurationMinutes: json['estimatedDurationMinutes'] as int,
      difficulty: json['difficulty'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String?,
      createdBy: json['createdBy'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Convert WorkoutModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'exercises': exercises
          .map(
            (e) => {
              'exercise': ExerciseModel.fromEntity(e.exercise).toJson(),
              'sets': e.sets,
              'reps': e.reps,
              'restSeconds': e.restSeconds,
              'notes': e.notes,
              'orderIndex': e.orderIndex,
            },
          )
          .toList(),
      'estimatedDurationMinutes': estimatedDurationMinutes,
      'difficulty': difficulty,
      'category': category,
      'imageUrl': imageUrl,
      'createdBy': createdBy,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create WorkoutModel from domain Workout entity
  factory WorkoutModel.fromEntity(domain.Workout workout) {
    return WorkoutModel(
      id: workout.id,
      name: workout.name,
      description: workout.description,
      exercises: workout.exercises,
      estimatedDurationMinutes: workout.estimatedDurationMinutes,
      difficulty: workout.difficulty,
      category: workout.category,
      imageUrl: workout.imageUrl,
      createdBy: workout.createdBy,
      createdAt: workout.createdAt,
    );
  }
}
