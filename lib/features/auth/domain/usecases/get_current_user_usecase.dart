import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/auth/domain/entities/user_entity.dart';
import 'package:urban_thread/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUsecase implements UseCase<UserEntity?, NoParams> {
  final AuthRepository repository;

  GetCurrentUserUsecase(this.repository);

  @override
  Future<Either<String, UserEntity?>> call(NoParams params) async {
    return await repository.getCurrentUser();
  }
}
