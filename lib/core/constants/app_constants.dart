/// API constants
class ApiConstants {
  // TODO: Replace with your actual API base URL
  static const String baseUrl = 'https://api.yourgymapp.com/api/v1';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';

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
