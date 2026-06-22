import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/orders/domain/entities/order_entity.dart';
import 'package:urban_thread/features/orders/domain/repositories/order_repository.dart';

class CancelOrderUsecase implements UseCase<OrderEntity, String> {
  final OrderRepository repository;

  CancelOrderUsecase(this.repository);

  @override
  Future<Either<String, OrderEntity>> call(String orderId) async {
    return await repository.cancelOrder(orderId);
  }
}
