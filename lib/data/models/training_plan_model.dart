import '../../domain/entities/training_plan.dart' as domain;
import 'workout_model.dart';

/// Training Plan Model - Data layer representation of TrainingPlan entity
class TrainingPlanModel extends domain.TrainingPlan {
  const TrainingPlanModel({
    required super.id,
    required super.name,
    required super.description,
    required super.trainerId,
    required super.userId,
    super.trainerName,
    super.userName,
    required super.workouts,
    required super.startDate,
    super.endDate,
    required super.status,
    required super.goal,
    required super.durationWeeks,
    super.notes,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create TrainingPlanModel from JSON
  factory TrainingPlanModel.fromJson(Map<String, dynamic> json) {
    final workoutsList = json['workouts'] as List;
    final planWorkouts = workoutsList.map((workoutJson) {
      final workout = WorkoutModel.fromJson(
        workoutJson['workout'] as Map<String, dynamic>,
      );
      return domain.PlanWorkout(
        workout: workout,
        dayNumber: workoutJson['dayNumber'] as int,
        dayOfWeek: workoutJson['dayOfWeek'] as String,
        isCompleted: workoutJson['isCompleted'] as bool,
        completedAt: workoutJson['completedAt'] != null
            ? DateTime.parse(workoutJson['completedAt'] as String)
            : null,
        notes: workoutJson['notes'] as String?,
      );
    }).toList();

    return TrainingPlanModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      trainerId: json['trainerId'] as String,
      userId: json['userId'] as String,
      trainerName: json['trainerName'] as String?,
      userName: json['userName'] as String?,
      workouts: planWorkouts,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : null,
      status: json['status'] as String,
      goal: json['goal'] as String,
      durationWeeks: json['durationWeeks'] as int,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert TrainingPlanModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'trainerId': trainerId,
      'userId': userId,
      'trainerName': trainerName,
      'userName': userName,
      'workouts': workouts
          .map(
            (w) => {
              'workout': WorkoutModel.fromEntity(w.workout).toJson(),
              'dayNumber': w.dayNumber,
              'dayOfWeek': w.dayOfWeek,
              'isCompleted': w.isCompleted,
              'completedAt': w.completedAt?.toIso8601String(),
              'notes': w.notes,
            },
          )
          .toList(),
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status,
      'goal': goal,
      'durationWeeks': durationWeeks,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Create TrainingPlanModel from domain TrainingPlan entity
  factory TrainingPlanModel.fromEntity(domain.TrainingPlan plan) {
    return TrainingPlanModel(
      id: plan.id,
      name: plan.name,
      description: plan.description,
      trainerId: plan.trainerId,
      userId: plan.userId,
      trainerName: plan.trainerName,
      userName: plan.userName,
      workouts: plan.workouts,
      startDate: plan.startDate,
      endDate: plan.endDate,
      status: plan.status,
      goal: plan.goal,
      durationWeeks: plan.durationWeeks,
      notes: plan.notes,
      createdAt: plan.createdAt,
      updatedAt: plan.updatedAt,
    );
  }
}
