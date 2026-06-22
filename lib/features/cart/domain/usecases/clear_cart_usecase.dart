import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/cart/domain/repositories/cart_repository.dart';

class ClearCartUsecase implements UseCase<void, NoParams> {
  final CartRepository repository;

  ClearCartUsecase(this.repository);

  @override
  Future<Either<String, void>> call(NoParams params) async {
    return await repository.clearCart();
  }
}
