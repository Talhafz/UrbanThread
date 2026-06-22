import 'package:urban_thread/core/depandancy_injection/service_locator.dart';
import 'package:urban_thread/core/usecase/usecase.dart';
import 'package:urban_thread/features/auth/domain/repository/auth_repo.dart';

class LogoutUsecase extends UseCase<void, NoParams> {
  @override
  Future<void> call({NoParams? param}) async {
    await sl<AuthRepo>().logout();
  }
}
