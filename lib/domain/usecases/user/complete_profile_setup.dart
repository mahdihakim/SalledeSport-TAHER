import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/user.dart';
import '../../repositories/user_repository.dart';

/// Complete Profile Setup use case (for new members)
class CompleteProfileSetup implements UseCase<User, CompleteProfileParams> {
  final UserRepository repository;

  CompleteProfileSetup(this.repository);

  @override
  Future<Either<Failure, User>> call(CompleteProfileParams params) async {
    return await repository.completeProfileSetup(
      userId: params.userId,
      dateOfBirth: params.dateOfBirth,
      gender: params.gender,
      height: params.height,
      weight: params.weight,
      fitnessGoal: params.fitnessGoal,
      fitnessLevel: params.fitnessLevel,
      medicalConditions: params.medicalConditions,
    );
  }
}

class CompleteProfileParams extends Equatable {
  final String userId;
  final DateTime dateOfBirth;
  final String gender;
  final double height;
  final double weight;
  final String fitnessGoal;
  final String fitnessLevel;
  final List<String>? medicalConditions;

  const CompleteProfileParams({
    required this.userId,
    required this.dateOfBirth,
    required this.gender,
    required this.height,
    required this.weight,
    required this.fitnessGoal,
    required this.fitnessLevel,
    this.medicalConditions,
  });

  @override
  List<Object?> get props => [
    userId,
    dateOfBirth,
    gender,
    height,
    weight,
    fitnessGoal,
    fitnessLevel,
    medicalConditions,
  ];
}
