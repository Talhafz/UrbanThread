import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUsecase implements UseCase<void, String> {
  final AuthRepository repository;

  ResetPasswordUsecase(this.repository);

  @override
  Future<Either<String, void>> call(String email) async {
    return await repository.resetPassword(email);
  }
}
