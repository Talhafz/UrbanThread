import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/auth/domain/repositories/auth_repository.dart';

class SignOutUsecase implements UseCase<void, NoParams> {
  final AuthRepository repository;

  SignOutUsecase(this.repository);

  @override
  Future<Either<String, void>> call(NoParams params) async {
    return await repository.signOut();
  }
}
