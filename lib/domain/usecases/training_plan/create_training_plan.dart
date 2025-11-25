import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/training_plan.dart';
import '../../repositories/training_plan_repository.dart';

/// Create Training Plan use case (for trainers)
class CreateTrainingPlan
    implements UseCase<TrainingPlan, CreateTrainingPlanParams> {
  final TrainingPlanRepository repository;

  CreateTrainingPlan(this.repository);

  @override
  Future<Either<Failure, TrainingPlan>> call(
    CreateTrainingPlanParams params,
  ) async {
    return await repository.createTrainingPlan(
      trainerId: params.trainerId,
      userId: params.userId,
      name: params.name,
      description: params.description,
      goal: params.goal,
      durationWeeks: params.durationWeeks,
      startDate: params.startDate,
      notes: params.notes,
    );
  }
}

class CreateTrainingPlanParams extends Equatable {
  final String trainerId;
  final String userId;
  final String name;
  final String description;
  final String goal;
  final int durationWeeks;
  final DateTime startDate;
  final String? notes;

  const CreateTrainingPlanParams({
    required this.trainerId,
    required this.userId,
    required this.name,
    required this.description,
    required this.goal,
    required this.durationWeeks,
    required this.startDate,
    this.notes,
  });

  @override
  List<Object?> get props => [
    trainerId,
    userId,
    name,
    description,
    goal,
    durationWeeks,
    startDate,
    notes,
  ];
}
