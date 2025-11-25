import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/user.dart';
import '../../repositories/trainer_repository.dart';

/// Get Trainer Clients use case
class GetTrainerClients implements UseCase<List<User>, String> {
  final TrainerRepository repository;

  GetTrainerClients(this.repository);

  @override
  Future<Either<Failure, List<User>>> call(String trainerId) async {
    return await repository.getTrainerClients(trainerId);
  }
}
