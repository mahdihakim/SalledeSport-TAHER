import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/trainer.dart';
import '../entities/user.dart';

/// Trainer Repository Interface
abstract class TrainerRepository {
  /// Get trainer profile by ID
  Future<Either<Failure, Trainer>> getTrainerProfile(String trainerId);

  /// Update trainer profile
  Future<Either<Failure, Trainer>> updateTrainerProfile({
    required String trainerId,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
    String? bio,
    List<String>? specializations,
    List<String>? certifications,
    int? experienceYears,
    bool? isAvailable,
  });

  /// Get all trainers
  Future<Either<Failure, List<Trainer>>> getAllTrainers();

  /// Get available trainers
  Future<Either<Failure, List<Trainer>>> getAvailableTrainers();

  /// Get trainer's clients
  Future<Either<Failure, List<User>>> getTrainerClients(String trainerId);

  /// Add client to trainer
  Future<Either<Failure, void>> addClientToTrainer({
    required String trainerId,
    required String userId,
  });

  /// Remove client from trainer
  Future<Either<Failure, void>> removeClientFromTrainer({
    required String trainerId,
    required String userId,
  });
}
