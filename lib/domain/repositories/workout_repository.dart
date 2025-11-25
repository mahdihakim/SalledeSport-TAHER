import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/workout.dart';
import '../entities/exercise.dart';

/// Workout Repository Interface
abstract class WorkoutRepository {
  /// Get all workouts
  Future<Either<Failure, List<Workout>>> getWorkouts({
    String? category,
    String? difficulty,
  });

  /// Get workout by ID
  Future<Either<Failure, Workout>> getWorkoutById(String workoutId);

  /// Create workout (by trainer)
  Future<Either<Failure, Workout>> createWorkout({
    required String name,
    required String description,
    required String difficulty,
    required String category,
    required int estimatedDurationMinutes,
    String? imageUrl,
    required String createdBy,
  });

  /// Update workout
  Future<Either<Failure, Workout>> updateWorkout({
    required String workoutId,
    String? name,
    String? description,
    String? difficulty,
    String? category,
    int? estimatedDurationMinutes,
    String? imageUrl,
  });

  /// Delete workout
  Future<Either<Failure, void>> deleteWorkout(String workoutId);

  /// Add exercise to workout
  Future<Either<Failure, Workout>> addExerciseToWorkout({
    required String workoutId,
    required String exerciseId,
    required int sets,
    required int reps,
    int? restSeconds,
    String? notes,
    required int orderIndex,
  });

  /// Remove exercise from workout
  Future<Either<Failure, Workout>> removeExerciseFromWorkout({
    required String workoutId,
    required String exerciseId,
  });

  /// Get all exercises
  Future<Either<Failure, List<Exercise>>> getExercises({
    String? muscleGroup,
    String? category,
    String? difficulty,
  });

  /// Get exercise by ID
  Future<Either<Failure, Exercise>> getExerciseById(String exerciseId);

  /// Search workouts
  Future<Either<Failure, List<Workout>>> searchWorkouts(String query);
}
