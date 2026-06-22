import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:urban_thread/core/depandancy_injection/service_locator.dart';
import 'package:urban_thread/core/enums/status.dart';
import 'package:urban_thread/features/auth/domain/usecases/logout_usecase.dart';
import 'package:urban_thread/features/auth/presentation/logic/logout/logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final LogoutUsecase logoutUsecase;

  LogoutCubit({
    LogoutUsecase? logoutUsecase,
  })  : logoutUsecase = logoutUsecase ?? sl<LogoutUsecase>(),
        super(const LogoutState());

  Future<void> logout() async {
    emit(state.copyWith(status: LogoutStatus.loading));

    try {
      await logoutUsecase.call();
      emit(state.copyWith(status: LogoutStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: LogoutStatus.failure,
        errorMessage: 'حدث خطأ أثناء تسجيل الخروج: $e', // Error during logout
      ));
    }
  }
}
