import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';

/// Register Member use case
class RegisterMember implements UseCase<User, RegisterMemberParams> {
  final AuthRepository repository;

  RegisterMember(this.repository);

  @override
  Future<Either<Failure, User>> call(RegisterMemberParams params) async {
    return await repository.registerMember(
      email: params.email,
      password: params.password,
      name: params.name,
      phoneNumber: params.phoneNumber,
    );
  }
}

class RegisterMemberParams extends Equatable {
  final String email;
  final String password;
  final String name;
  final String? phoneNumber;

  const RegisterMemberParams({
    required this.email,
    required this.password,
    required this.name,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [email, password, name, phoneNumber];
}
