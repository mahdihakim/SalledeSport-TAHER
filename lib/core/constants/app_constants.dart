/// Supabase constants
class SupabaseConstants {
  // Supabase project URL
  static const String supabaseUrl = 'https://vyldqtfehwqzhbjlakdn.supabase.co';

  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ5bGRxdGZlaHdxemhiamxha2RuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQwNTE2NzcsImV4cCI6MjA3OTYyNzY3N30.UyU1h-8p_hrxV9izE3rIwf_1AGplpjXLZgQByFP6x0g';

  // Table names
  static const String profilesTable = 'profiles';
  static const String usersTable = 'users';
  static const String trainersTable = 'trainers';
  static const String adminsTable = 'admins';
  static const String sportsTable = 'sports';
  static const String exercisesTable = 'exercises';
  static const String workoutsTable = 'workouts';
  static const String workoutExercisesTable = 'workout_exercises';
  static const String trainingPlansTable = 'training_plans';
  static const String planWorkoutsTable = 'plan_workouts';
  static const String weeklyWorkoutPlansTable = 'weekly_workout_plans';
  static const String dailyWorkoutsTable = 'daily_workouts';
  static const String dailyWorkoutExercisesTable = 'daily_workout_exercises';
  static const String foodsTable = 'foods';
  static const String nutritionPlansTable = 'nutrition_plans';
  static const String mealsTable = 'meals';
  static const String mealItemsTable = 'meal_items';
}

/// API constants
class ApiConstants {
  // Supabase REST API base URL
  static const String baseUrl = '${SupabaseConstants.supabaseUrl}/rest/v1';

  // Auth endpoints (Supabase Auth)
  static const String login = '/auth/v1/token?grant_type=password';
  static const String register = '/auth/v1/signup';
  static const String logout = '/auth/v1/logout';
  static const String refreshToken = '/auth/v1/token?grant_type=refresh_token';

  // User endpoints
  static const String users = '/users';
  static const String userProfile = '/users/profile';

  // Trainer endpoints
  static const String trainers = '/trainers';
  static const String trainerClients = '/trainers/clients';

  // Training plan endpoints
  static const String trainingPlans = '/training-plans';
  static const String userPlans = '/users/training-plans';

  // Workout endpoints
  static const String workouts = '/workouts';
  static const String workoutSessions = '/workout-sessions';

  // Exercise endpoints
  static const String exercises = '/exercises';
}

/// Storage constants
class StorageConstants {
  static const String authToken = 'auth_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
  static const String userRole = 'user_role';
  static const String userData = 'user_data';
  static const String isFirstLaunch = 'is_first_launch';
  static const String themeMode = 'theme_mode';
}

/// App constants
class AppConstants {
  static const String appName = 'GymFit Pro';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
}

/// User roles
enum UserRole {
  member,
  trainer,
  admin;

  String get value {
    switch (this) {
      case UserRole.member:
        return 'MEMBER';
      case UserRole.trainer:
        return 'TRAINER';
      case UserRole.admin:
        return 'ADMIN';
    }
  }

  static UserRole fromString(String role) {
    switch (role.toUpperCase()) {
      case 'MEMBER':
        return UserRole.member;
      case 'TRAINER':
        return UserRole.trainer;
      case 'ADMIN':
        return UserRole.admin;
      default:
        return UserRole.member;
    }
  }
}
