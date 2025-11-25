import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Base class for all use cases
/// [T] is the return type
/// [Params] is the parameters type
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Used for use cases that don't need parameters
class NoParams {
  const NoParams();
}
