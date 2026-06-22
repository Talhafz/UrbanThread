import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/auth/domain/entities/user_entity.dart';
import 'package:urban_thread/features/personalization/domain/repositories/profile_repository.dart';

class GetProfileUsecase implements UseCase<UserEntity, NoParams> {
  final ProfileRepository repository;

  GetProfileUsecase(this.repository);

  @override
  Future<Either<String, UserEntity>> call(NoParams params) async {
    return await repository.getProfile();
  }
}
