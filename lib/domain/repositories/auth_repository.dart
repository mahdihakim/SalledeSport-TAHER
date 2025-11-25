import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/user.dart';
import '../entities/trainer.dart';

/// Authentication Repository Interface
abstract class AuthRepository {
  /// Login with email and password
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  /// Register as a member
  Future<Either<Failure, User>> registerMember({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  });

  /// Register as a trainer
  Future<Either<Failure, Trainer>> registerTrainer({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
    String? bio,
    List<String>? specializations,
  });

  /// Logout
  Future<Either<Failure, void>> logout();

  /// Get current user from local storage
  Either<Failure, User?> getCurrentUser();

  /// Check if user is authenticated
  bool isAuthenticated();

  /// Refresh authentication token
  Future<Either<Failure, void>> refreshToken();

  /// Request password reset
  Future<Either<Failure, void>> requestPasswordReset(String email);
}
