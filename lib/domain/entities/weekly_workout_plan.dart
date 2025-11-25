import 'package:equatable/equatable.dart';

/// Daily Workout - Exercises for a specific day
class DailyWorkout extends Equatable {
  final String day; // 'Monday', 'Tuesday', etc.
  final List<WorkoutExercise> exercises;
  final String? notes;
  final bool isRestDay;

  const DailyWorkout({
    required this.day,
    required this.exercises,
    this.notes,
    this.isRestDay = false,
  });

  @override
  List<Object?> get props => [day, exercises, notes, isRestDay];
}

/// Workout Exercise - Single exercise in a workout
class WorkoutExercise extends Equatable {
  final String sportId;
  final String sportName;
  final int sets;
  final int reps;
  final double? weight; // in kg
  final int? duration; // in minutes (for cardio)
  final int? restSeconds; // Rest between sets
  final String? notes;

  const WorkoutExercise({
    required this.sportId,
    required this.sportName,
    required this.sets,
    required this.reps,
    this.weight,
    this.duration,
    this.restSeconds,
    this.notes,
  });

  @override
  List<Object?> get props => [
    sportId,
    sportName,
    sets,
    reps,
    weight,
    duration,
    restSeconds,
    notes,
  ];
}

/// Weekly Workout Plan - Complete 7-day training schedule
class WeeklyWorkoutPlan extends Equatable {
  final String id;
  final String name;
  final String description;
  final String trainerId;
  final String? memberId; // If assigned to a specific member
  final List<DailyWorkout> dailyWorkouts; // 7 days
  final String
  programType; // 'cardio_weight_loss', 'muscle_building', 'general_fitness'
  final String difficultyLevel; // 'beginner', 'intermediate', 'advanced'
  final int durationWeeks; // How many weeks to follow this plan
  final bool isActive;
  final DateTime createdAt;
  final DateTime? assignedAt;

  const WeeklyWorkoutPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.trainerId,
    this.memberId,
    required this.dailyWorkouts,
    required this.programType,
    required this.difficultyLevel,
    required this.durationWeeks,
    this.isActive = true,
    required this.createdAt,
    this.assignedAt,
  });

  // Get workout for a specific day
  DailyWorkout? getWorkoutForDay(String day) {
    try {
      return dailyWorkouts.firstWhere((w) => w.day == day);
    } catch (e) {
      return null;
    }
  }

  // Total exercises in the week
  int get totalExercises {
    return dailyWorkouts.fold(0, (sum, day) => sum + day.exercises.length);
  }

  // Total workout days (non-rest days)
  int get workoutDays {
    return dailyWorkouts.where((d) => !d.isRestDay).length;
  }

  // Rest days count
  int get restDays {
    return dailyWorkouts.where((d) => d.isRestDay).length;
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    trainerId,
    memberId,
    dailyWorkouts,
    programType,
    difficultyLevel,
    durationWeeks,
    isActive,
    createdAt,
    assignedAt,
  ];
}
