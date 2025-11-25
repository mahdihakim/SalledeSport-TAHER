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

  factory DailyWorkout.fromJson(Map<String, dynamic> json) {
    final exercisesList = json['exercises'] as List<dynamic>? ?? [];
    return DailyWorkout(
      day: json['day'] as String? ?? '',
      exercises: exercisesList
          .map((e) => WorkoutExercise.fromJson(e as Map<String, dynamic>))
          .toList(),
      notes: json['notes'] as String?,
      isRestDay: json['is_rest_day'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'exercises': exercises.map((e) => e.toJson()).toList(),
      'notes': notes,
      'is_rest_day': isRestDay,
    };
  }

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

  factory WorkoutExercise.fromJson(Map<String, dynamic> json) {
    return WorkoutExercise(
      sportId: json['sport_id']?.toString() ?? '',
      sportName: json['sport_name'] as String? ?? '',
      sets: json['sets'] as int? ?? 0,
      reps: json['reps'] as int? ?? 0,
      weight: (json['weight'] as num?)?.toDouble(),
      duration: json['duration'] as int?,
      restSeconds: json['rest_seconds'] as int?,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sport_id': sportId,
      'sport_name': sportName,
      'sets': sets,
      'reps': reps,
      'weight': weight,
      'duration': duration,
      'rest_seconds': restSeconds,
      'notes': notes,
    };
  }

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

  factory WeeklyWorkoutPlan.fromJson(Map<String, dynamic> json) {
    final workoutsData = json['daily_workouts'] as List<dynamic>? ?? [];
    return WeeklyWorkoutPlan(
      id: json['id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      trainerId: json['trainer_id']?.toString() ?? '',
      memberId: json['member_id']?.toString(),
      dailyWorkouts: workoutsData
          .map((w) => DailyWorkout.fromJson(w as Map<String, dynamic>))
          .toList(),
      programType: json['program_type'] as String? ?? 'general_fitness',
      difficultyLevel: json['difficulty_level'] as String? ?? 'beginner',
      durationWeeks: json['duration_weeks'] as int? ?? 4,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      assignedAt: json['assigned_at'] != null
          ? DateTime.parse(json['assigned_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'trainer_id': trainerId,
      'member_id': memberId,
      'daily_workouts': dailyWorkouts.map((w) => w.toJson()).toList(),
      'program_type': programType,
      'difficulty_level': difficultyLevel,
      'duration_weeks': durationWeeks,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'assigned_at': assignedAt?.toIso8601String(),
    };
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
