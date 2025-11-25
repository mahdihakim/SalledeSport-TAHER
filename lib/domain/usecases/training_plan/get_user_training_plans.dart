import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/training_plan.dart';
import '../../repositories/training_plan_repository.dart';

/// Get User Training Plans use case
class GetUserTrainingPlans implements UseCase<List<TrainingPlan>, String> {
  final TrainingPlanRepository repository;

  GetUserTrainingPlans(this.repository);

  @override
  Future<Either<Failure, List<TrainingPlan>>> call(String userId) async {
    return await repository.getUserTrainingPlans(userId);
  }
}
