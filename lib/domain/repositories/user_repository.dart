import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/user.dart';

/// User Repository Interface
abstract class UserRepository {
  /// Get user profile by ID
  Future<Either<Failure, User>> getUserProfile(String userId);

  /// Update user profile
  Future<Either<Failure, User>> updateUserProfile({
    required String userId,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
    DateTime? dateOfBirth,
    String? gender,
    double? height,
    double? weight,
    String? fitnessGoal,
    String? fitnessLevel,
    List<String>? medicalConditions,
  });

  /// Complete user profile setup (for first-time users)
  Future<Either<Failure, User>> completeProfileSetup({
    required String userId,
    required DateTime dateOfBirth,
    required String gender,
    required double height,
    required double weight,
    required String fitnessGoal,
    required String fitnessLevel,
    List<String>? medicalConditions,
  });

  /// Upload profile image
  Future<Either<Failure, String>> uploadProfileImage({
    required String userId,
    required String imagePath,
  });

  /// Assign trainer to user
  Future<Either<Failure, User>> assignTrainer({
    required String userId,
    required String trainerId,
  });

  /// Get all users (for trainers/admin)
  Future<Either<Failure, List<User>>> getAllUsers();
}
