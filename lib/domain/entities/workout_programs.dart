import 'package:equatable/equatable.dart';
import 'weekly_workout_plan.dart';

/// Cardio Program Template - For weight loss and fat burning
class CardioProgram {
  static WeeklyWorkoutPlan beginnerWeightLoss({
    required String id,
    required String trainerId,
    String? memberId,
  }) {
    return WeeklyWorkoutPlan(
      id: id,
      name: 'Beginner Cardio - Weight Loss',
      description:
          'Fat burning cardio program for beginners. Focus on building endurance while creating calorie deficit.',
      trainerId: trainerId,
      memberId: memberId,
      programType: 'cardio_weight_loss',
      difficultyLevel: 'beginner',
      durationWeeks: 8,
      createdAt: DateTime.now(),
      dailyWorkouts: [
        DailyWorkout(
          day: 'Monday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'Walking/Light Jogging',
              sets: 1,
              reps: 1,
              duration: 30,
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Plank',
              sets: 3,
              reps: 30,
              restSeconds: 60,
              notes: '30 seconds hold',
            ),
          ],
        ),
        DailyWorkout(
          day: 'Tuesday',
          exercises: [
            WorkoutExercise(
              sportId: '5',
              sportName: 'Stationary Cycling',
              sets: 1,
              reps: 1,
              duration: 25,
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Core Exercises',
              sets: 3,
              reps: 15,
              restSeconds: 45,
            ),
          ],
        ),
        DailyWorkout(
          day: 'Wednesday',
          exercises: [],
          isRestDay: true,
          notes: 'Active recovery: light stretching or yoga',
        ),
        DailyWorkout(
          day: 'Thursday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'Brisk Walking',
              sets: 1,
              reps: 1,
              duration: 35,
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Bodyweight Circuits',
              sets: 3,
              reps: 12,
              restSeconds: 60,
            ),
          ],
        ),
        DailyWorkout(
          day: 'Friday',
          exercises: [
            WorkoutExercise(
              sportId: '5',
              sportName: 'Cycling',
              sets: 1,
              reps: 1,
              duration: 30,
            ),
          ],
        ),
        DailyWorkout(day: 'Saturday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Sunday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'Light Jogging',
              sets: 1,
              reps: 1,
              duration: 20,
            ),
            WorkoutExercise(
              sportId: '7',
              sportName: 'Yoga',
              sets: 1,
              reps: 1,
              duration: 20,
            ),
          ],
        ),
      ],
    );
  }

  static WeeklyWorkoutPlan intermediateWeightLoss({
    required String id,
    required String trainerId,
    String? memberId,
  }) {
    return WeeklyWorkoutPlan(
      id: id,
      name: 'Intermediate Cardio - Weight Loss',
      description:
          'High-intensity cardio with interval training for maximum fat burn.',
      trainerId: trainerId,
      memberId: memberId,
      programType: 'cardio_weight_loss',
      difficultyLevel: 'intermediate',
      durationWeeks: 8,
      createdAt: DateTime.now(),
      dailyWorkouts: [
        DailyWorkout(
          day: 'Monday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'HIIT Running',
              sets: 1,
              reps: 1,
              duration: 30,
              notes: '30s sprint, 60s walk intervals',
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Core Circuit',
              sets: 4,
              reps: 20,
              restSeconds: 45,
            ),
          ],
        ),
        DailyWorkout(
          day: 'Tuesday',
          exercises: [
            WorkoutExercise(
              sportId: '5',
              sportName: 'Cycling Intervals',
              sets: 1,
              reps: 1,
              duration: 40,
              notes: 'High intensity intervals',
            ),
            WorkoutExercise(
              sportId: '8',
              sportName: 'Shadow Boxing',
              sets: 3,
              reps: 3,
              duration: 3,
              restSeconds: 60,
              notes: '3 min rounds',
            ),
          ],
        ),
        DailyWorkout(
          day: 'Wednesday',
          exercises: [
            WorkoutExercise(
              sportId: '9',
              sportName: 'Swimming',
              sets: 1,
              reps: 1,
              duration: 30,
            ),
          ],
        ),
        DailyWorkout(
          day: 'Thursday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'Running',
              sets: 1,
              reps: 1,
              duration: 35,
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Burpees',
              sets: 5,
              reps: 10,
              restSeconds: 60,
            ),
          ],
        ),
        DailyWorkout(
          day: 'Friday',
          exercises: [
            WorkoutExercise(
              sportId: '8',
              sportName: 'Boxing Training',
              sets: 5,
              reps: 3,
              duration: 3,
              restSeconds: 60,
              notes: 'Heavy bag work',
            ),
          ],
        ),
        DailyWorkout(
          day: 'Saturday',
          exercises: [],
          isRestDay: true,
          notes: 'Full rest or light yoga',
        ),
        DailyWorkout(
          day: 'Sunday',
          exercises: [
            WorkoutExercise(
              sportId: '2',
              sportName: 'Long Distance Run',
              sets: 1,
              reps: 1,
              duration: 45,
              notes: 'Steady pace',
            ),
          ],
        ),
      ],
    );
  }
}

/// Muscle Building Program Template - For muscle gain and hypertrophy
class MuscleBuildingProgram {
  static WeeklyWorkoutPlan beginnerMuscleGain({
    required String id,
    required String trainerId,
    String? memberId,
  }) {
    return WeeklyWorkoutPlan(
      id: id,
      name: 'Beginner Muscle Building',
      description:
          'Foundation strength training program. Focus on compound movements and proper form.',
      trainerId: trainerId,
      memberId: memberId,
      programType: 'muscle_building',
      difficultyLevel: 'beginner',
      durationWeeks: 12,
      createdAt: DateTime.now(),
      dailyWorkouts: [
        DailyWorkout(
          day: 'Monday',
          exercises: [
            WorkoutExercise(
              sportId: '1',
              sportName: 'Bench Press',
              sets: 3,
              reps: 10,
              weight: 40,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '11',
              sportName: 'Shoulder Press',
              sets: 3,
              reps: 10,
              weight: 20,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Assisted Pull-ups',
              sets: 3,
              reps: 8,
              restSeconds: 90,
            ),
          ],
          notes: 'Upper Body - Push/Pull',
        ),
        DailyWorkout(day: 'Tuesday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Wednesday',
          exercises: [
            WorkoutExercise(
              sportId: '3',
              sportName: 'Squats',
              sets: 3,
              reps: 10,
              weight: 50,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '12',
              sportName: 'Leg Press',
              sets: 3,
              reps: 12,
              weight: 80,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '10',
              sportName: 'Plank',
              sets: 3,
              reps: 45,
              restSeconds: 60,
              notes: '45s hold',
            ),
          ],
          notes: 'Lower Body & Core',
        ),
        DailyWorkout(day: 'Thursday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Friday',
          exercises: [
            WorkoutExercise(
              sportId: '4',
              sportName: 'Deadlift',
              sets: 3,
              reps: 8,
              weight: 60,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Incline Bench Press',
              sets: 3,
              reps: 10,
              weight: 30,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Pull-ups',
              sets: 3,
              reps: 6,
              restSeconds: 90,
            ),
          ],
          notes: 'Full Body Compound',
        ),
        DailyWorkout(day: 'Saturday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Sunday',
          exercises: [
            WorkoutExercise(
              sportId: '7',
              sportName: 'Yoga',
              sets: 1,
              reps: 1,
              duration: 30,
            ),
          ],
          notes: 'Active recovery - Flexibility',
        ),
      ],
    );
  }

  static WeeklyWorkoutPlan intermediateHypertrophy({
    required String id,
    required String trainerId,
    String? memberId,
  }) {
    return WeeklyWorkoutPlan(
      id: id,
      name: 'Intermediate Hypertrophy',
      description:
          'Advanced muscle building with higher volume and intensity. Push-Pull-Legs split.',
      trainerId: trainerId,
      memberId: memberId,
      programType: 'muscle_building',
      difficultyLevel: 'intermediate',
      durationWeeks: 12,
      createdAt: DateTime.now(),
      dailyWorkouts: [
        DailyWorkout(
          day: 'Monday',
          exercises: [
            WorkoutExercise(
              sportId: '1',
              sportName: 'Flat Bench Press',
              sets: 4,
              reps: 8,
              weight: 70,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Incline Dumbbell Press',
              sets: 4,
              reps: 10,
              weight: 30,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '11',
              sportName: 'Shoulder Press',
              sets: 4,
              reps: 10,
              weight: 40,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Cable Flyes',
              sets: 3,
              reps: 12,
              weight: 15,
              restSeconds: 60,
            ),
          ],
          notes: 'Push Day - Chest, Shoulders, Triceps',
        ),
        DailyWorkout(
          day: 'Tuesday',
          exercises: [
            WorkoutExercise(
              sportId: '4',
              sportName: 'Deadlift',
              sets: 4,
              reps: 6,
              weight: 100,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Pull-ups',
              sets: 4,
              reps: 10,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Barbell Rows',
              sets: 4,
              reps: 10,
              weight: 60,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Face Pulls',
              sets: 3,
              reps: 15,
              weight: 10,
              restSeconds: 60,
            ),
          ],
          notes: 'Pull Day - Back, Biceps',
        ),
        DailyWorkout(day: 'Wednesday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Thursday',
          exercises: [
            WorkoutExercise(
              sportId: '3',
              sportName: 'Back Squats',
              sets: 4,
              reps: 8,
              weight: 90,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '12',
              sportName: 'Leg Press',
              sets: 4,
              reps: 12,
              weight: 150,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '3',
              sportName: 'Romanian Deadlift',
              sets: 4,
              reps: 10,
              weight: 60,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '3',
              sportName: 'Leg Extensions',
              sets: 3,
              reps: 15,
              weight: 40,
              restSeconds: 60,
            ),
          ],
          notes: 'Leg Day - Quads, Hamstrings, Glutes',
        ),
        DailyWorkout(
          day: 'Friday',
          exercises: [
            WorkoutExercise(
              sportId: '1',
              sportName: 'Bench Press',
              sets: 4,
              reps: 8,
              weight: 70,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '11',
              sportName: 'Lateral Raises',
              sets: 4,
              reps: 12,
              weight: 10,
              restSeconds: 60,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Dips',
              sets: 3,
              reps: 10,
              restSeconds: 90,
            ),
          ],
          notes: 'Push Day 2',
        ),
        DailyWorkout(
          day: 'Saturday',
          exercises: [
            WorkoutExercise(
              sportId: '6',
              sportName: 'Pull-ups',
              sets: 4,
              reps: 10,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Cable Rows',
              sets: 4,
              reps: 12,
              weight: 50,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Bicep Curls',
              sets: 3,
              reps: 12,
              weight: 15,
              restSeconds: 60,
            ),
          ],
          notes: 'Pull Day 2',
        ),
        DailyWorkout(
          day: 'Sunday',
          exercises: [],
          isRestDay: true,
          notes: 'Full rest and recovery',
        ),
      ],
    );
  }

  static WeeklyWorkoutPlan advancedPowerBuilding({
    required String id,
    required String trainerId,
    String? memberId,
  }) {
    return WeeklyWorkoutPlan(
      id: id,
      name: 'Advanced Power Building',
      description:
          'High-intensity strength and hypertrophy program. For experienced lifters.',
      trainerId: trainerId,
      memberId: memberId,
      programType: 'muscle_building',
      difficultyLevel: 'advanced',
      durationWeeks: 16,
      createdAt: DateTime.now(),
      dailyWorkouts: [
        DailyWorkout(
          day: 'Monday',
          exercises: [
            WorkoutExercise(
              sportId: '1',
              sportName: 'Bench Press (Heavy)',
              sets: 5,
              reps: 5,
              weight: 100,
              restSeconds: 180,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Incline Press',
              sets: 4,
              reps: 8,
              weight: 70,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '11',
              sportName: 'Overhead Press',
              sets: 4,
              reps: 8,
              weight: 50,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Dips (Weighted)',
              sets: 3,
              reps: 10,
              weight: 20,
              restSeconds: 90,
            ),
          ],
          notes: 'Power Chest & Shoulders',
        ),
        DailyWorkout(
          day: 'Tuesday',
          exercises: [
            WorkoutExercise(
              sportId: '4',
              sportName: 'Deadlift (Heavy)',
              sets: 5,
              reps: 3,
              weight: 140,
              restSeconds: 180,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Weighted Pull-ups',
              sets: 4,
              reps: 8,
              weight: 15,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Barbell Rows',
              sets: 4,
              reps: 8,
              weight: 80,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Cable Rows',
              sets: 3,
              reps: 12,
              weight: 60,
              restSeconds: 90,
            ),
          ],
          notes: 'Power Back',
        ),
        DailyWorkout(day: 'Wednesday', exercises: [], isRestDay: true),
        DailyWorkout(
          day: 'Thursday',
          exercises: [
            WorkoutExercise(
              sportId: '3',
              sportName: 'Squats (Heavy)',
              sets: 5,
              reps: 5,
              weight: 120,
              restSeconds: 180,
            ),
            WorkoutExercise(
              sportId: '12',
              sportName: 'Leg Press',
              sets: 4,
              reps: 10,
              weight: 200,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '3',
              sportName: 'Bulgarian Split Squats',
              sets: 3,
              reps: 10,
              weight: 30,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '3',
              sportName: 'Leg Curls',
              sets: 4,
              reps: 12,
              weight: 50,
              restSeconds: 60,
            ),
          ],
          notes: 'Power Legs',
        ),
        DailyWorkout(
          day: 'Friday',
          exercises: [
            WorkoutExercise(
              sportId: '1',
              sportName: 'Bench Press (Volume)',
              sets: 4,
              reps: 10,
              weight: 80,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '1',
              sportName: 'Dumbbell Press',
              sets: 4,
              reps: 12,
              weight: 35,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '11',
              sportName: 'Lateral Raises',
              sets: 5,
              reps: 15,
              weight: 12,
              restSeconds: 60,
            ),
          ],
          notes: 'Hypertrophy Upper',
        ),
        DailyWorkout(
          day: 'Saturday',
          exercises: [
            WorkoutExercise(
              sportId: '4',
              sportName: 'Romanian Deadlift',
              sets: 4,
              reps: 10,
              weight: 90,
              restSeconds: 120,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'Pull-ups',
              sets: 4,
              reps: 12,
              restSeconds: 90,
            ),
            WorkoutExercise(
              sportId: '6',
              sportName: 'T-Bar Rows',
              sets: 4,
              reps: 10,
              weight: 60,
              restSeconds: 90,
            ),
          ],
          notes: 'Hypertrophy Back',
        ),
        DailyWorkout(day: 'Sunday', exercises: [], isRestDay: true),
      ],
    );
  }
}
