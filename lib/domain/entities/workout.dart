import 'package:equatable/equatable.dart';
import 'exercise.dart';

/// Workout entity - a collection of exercises with sets/reps
class Workout extends Equatable {
  final String id;
  final String name;
  final String description;
  final List<WorkoutExercise> exercises;
  final int estimatedDurationMinutes;
  final String difficulty; // 'beginner', 'intermediate', 'advanced'
  final String category; // 'strength', 'cardio', 'flexibility', 'mixed'
  final String? imageUrl;
  final String? createdBy; // Trainer ID
  final DateTime createdAt;

  const Workout({
    required this.id,
    required this.name,
    required this.description,
    required this.exercises,
    required this.estimatedDurationMinutes,
    required this.difficulty,
    required this.category,
    this.imageUrl,
    this.createdBy,
    required this.createdAt,
  });

  int get totalExercises => exercises.length;

  int get estimatedCalories {
    int totalCalories = 0;
    for (var exercise in exercises) {
      if (exercise.exercise.estimatedCaloriesPerMinute != null) {
        final durationMinutes =
            (exercise.sets * exercise.reps) / 10; // rough estimate
        totalCalories +=
            (exercise.exercise.estimatedCaloriesPerMinute! * durationMinutes)
                .round();
      }
    }
    return totalCalories > 0 ? totalCalories : estimatedDurationMinutes * 7;
  }

  Workout copyWith({
    String? id,
    String? name,
    String? description,
    List<WorkoutExercise>? exercises,
    int? estimatedDurationMinutes,
    String? difficulty,
    String? category,
    String? imageUrl,
    String? createdBy,
    DateTime? createdAt,
  }) {
    return Workout(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      exercises: exercises ?? this.exercises,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    exercises,
    estimatedDurationMinutes,
    difficulty,
    category,
    imageUrl,
    createdBy,
    createdAt,
  ];
}

/// WorkoutExercise - Exercise within a workout with sets/reps
class WorkoutExercise extends Equatable {
  final Exercise exercise;
  final int sets;
  final int reps;
  final int? restSeconds;
  final String? notes;
  final int orderIndex; // Order in the workout

  const WorkoutExercise({
    required this.exercise,
    required this.sets,
    required this.reps,
    this.restSeconds,
    this.notes,
    required this.orderIndex,
  });

  String get formattedSetsReps => '$sets × $reps';
  int get totalReps => sets * reps;

  WorkoutExercise copyWith({
    Exercise? exercise,
    int? sets,
    int? reps,
    int? restSeconds,
    String? notes,
    int? orderIndex,
  }) {
    return WorkoutExercise(
      exercise: exercise ?? this.exercise,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      restSeconds: restSeconds ?? this.restSeconds,
      notes: notes ?? this.notes,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
    exercise,
    sets,
    reps,
    restSeconds,
    notes,
    orderIndex,
  ];
}
