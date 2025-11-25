import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/training_plan.dart';

/// Training Plan Repository Interface
abstract class TrainingPlanRepository {
  /// Create training plan (by trainer)
  Future<Either<Failure, TrainingPlan>> createTrainingPlan({
    required String trainerId,
    required String userId,
    required String name,
    required String description,
    required String goal,
    required int durationWeeks,
    required DateTime startDate,
    String? notes,
  });

  /// Update training plan
  Future<Either<Failure, TrainingPlan>> updateTrainingPlan({
    required String planId,
    String? name,
    String? description,
    String? status,
    String? notes,
    DateTime? endDate,
  });

  /// Delete training plan
  Future<Either<Failure, void>> deleteTrainingPlan(String planId);

  /// Get training plan by ID
  Future<Either<Failure, TrainingPlan>> getTrainingPlanById(String planId);

  /// Get user's training plans
  Future<Either<Failure, List<TrainingPlan>>> getUserTrainingPlans(
    String userId,
  );

  /// Get trainer's created plans
  Future<Either<Failure, List<TrainingPlan>>> getTrainerPlans(String trainerId);

  /// Get active training plan for user
  Future<Either<Failure, TrainingPlan?>> getActiveTrainingPlan(String userId);

  /// Add workout to training plan
  Future<Either<Failure, TrainingPlan>> addWorkoutToPlan({
    required String planId,
    required String workoutId,
    required int dayNumber,
    required String dayOfWeek,
    String? notes,
  });

  /// Remove workout from training plan
  Future<Either<Failure, TrainingPlan>> removeWorkoutFromPlan({
    required String planId,
    required String workoutId,
  });

  /// Mark workout as completed
  Future<Either<Failure, TrainingPlan>> markWorkoutCompleted({
    required String planId,
    required String workoutId,
    required int dayNumber,
  });
}
