import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/admin.dart';
import '../entities/user.dart';
import '../entities/trainer.dart';

/// Repository interface for admin operations
abstract class AdminRepository {
  // User management
  Future<Either<Failure, List<User>>> getAllUsers();
  Future<Either<Failure, List<User>>> getUsersByRole(String role);
  Future<Either<Failure, User>> getUserById(String id);
  Future<Either<Failure, User>> updateUserStatus(String id, bool isActive);
  Future<Either<Failure, void>> deleteUser(String id);

  // Trainer management
  Future<Either<Failure, List<Trainer>>> getAllTrainers();
  Future<Either<Failure, Trainer>> approveTrainer(String id);
  Future<Either<Failure, Trainer>> updateTrainerStatus(
    String id,
    bool isActive,
  );

  // Statistics
  Future<Either<Failure, Map<String, dynamic>>> getDashboardStats();
  Future<Either<Failure, Map<String, dynamic>>> getUserStatistics();
  Future<Either<Failure, Map<String, dynamic>>> getActivityStatistics();

  // Admin profile
  Future<Either<Failure, Admin>> getAdminProfile(String id);
  Future<Either<Failure, Admin>> updateAdminProfile(Admin admin);
}
