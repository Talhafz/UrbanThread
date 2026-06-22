import 'package:urban_thread/core/depandancy_injection/service_locator.dart';
import 'package:urban_thread/core/usecase/usecase.dart';
 import 'package:urban_thread/features/auth/data/models/login_response.dart';
import 'package:urban_thread/features/auth/domain/repository/auth_repo.dart';

class GetCachedUserUsecase extends UseCase<LoginUserData?, NoParams> {
  @override
  Future<LoginUserData?> call({NoParams? param}) async {
    return await sl<AuthRepo>().getCachedUser();
  }
}
