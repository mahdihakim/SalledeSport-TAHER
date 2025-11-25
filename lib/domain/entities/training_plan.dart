import 'package:equatable/equatable.dart';
import 'workout.dart';

/// Training Plan entity - Created by trainer for a specific user
class TrainingPlan extends Equatable {
  final String id;
  final String name;
  final String description;
  final String trainerId;
  final String userId; // Member assigned to this plan
  final String? trainerName;
  final String? userName;
  final List<PlanWorkout> workouts;
  final DateTime startDate;
  final DateTime? endDate;
  final String status; // 'active', 'completed', 'cancelled', 'draft'
  final String
  goal; // 'weight_loss', 'muscle_gain', 'general_fitness', 'endurance'
  final int durationWeeks;
  final String? notes; // Trainer's notes for the member
  final DateTime createdAt;
  final DateTime updatedAt;

  const TrainingPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.trainerId,
    required this.userId,
    this.trainerName,
    this.userName,
    required this.workouts,
    required this.startDate,
    this.endDate,
    required this.status,
    required this.goal,
    required this.durationWeeks,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isActive =>
      status == 'active' &&
      DateTime.now().isAfter(startDate) &&
      (endDate == null || DateTime.now().isBefore(endDate!));

  int get totalWorkouts => workouts.length;

  int get completedWorkouts => workouts.where((w) => w.isCompleted).length;

  double get completionPercentage {
    if (totalWorkouts == 0) return 0.0;
    return (completedWorkouts / totalWorkouts) * 100;
  }

  TrainingPlan copyWith({
    String? id,
    String? name,
    String? description,
    String? trainerId,
    String? userId,
    String? trainerName,
    String? userName,
    List<PlanWorkout>? workouts,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    String? goal,
    int? durationWeeks,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TrainingPlan(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      trainerId: trainerId ?? this.trainerId,
      userId: userId ?? this.userId,
      trainerName: trainerName ?? this.trainerName,
      userName: userName ?? this.userName,
      workouts: workouts ?? this.workouts,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      goal: goal ?? this.goal,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    trainerId,
    userId,
    trainerName,
    userName,
    workouts,
    startDate,
    endDate,
    status,
    goal,
    durationWeeks,
    notes,
    createdAt,
    updatedAt,
  ];
}

/// PlanWorkout - Workout within a training plan with scheduling
class PlanWorkout extends Equatable {
  final Workout workout;
  final int dayNumber; // Day in the plan (1-based)
  final String dayOfWeek; // 'monday', 'tuesday', etc.
  final bool isCompleted;
  final DateTime? completedAt;
  final String? notes;

  const PlanWorkout({
    required this.workout,
    required this.dayNumber,
    required this.dayOfWeek,
    required this.isCompleted,
    this.completedAt,
    this.notes,
  });

  PlanWorkout copyWith({
    Workout? workout,
    int? dayNumber,
    String? dayOfWeek,
    bool? isCompleted,
    DateTime? completedAt,
    String? notes,
  }) {
    return PlanWorkout(
      workout: workout ?? this.workout,
      dayNumber: dayNumber ?? this.dayNumber,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
    workout,
    dayNumber,
    dayOfWeek,
    isCompleted,
    completedAt,
    notes,
  ];
}
