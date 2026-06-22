import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/shop/domain/entities/product_entity.dart';
import 'package:urban_thread/features/shop/domain/repositories/product_repository.dart';

class SearchProductsUsecase implements UseCase<List<ProductEntity>, String> {
  final ProductRepository repository;

  SearchProductsUsecase(this.repository);

  @override
  Future<Either<String, List<ProductEntity>>> call(String query) async {
    return await repository.searchProducts(query);
  }
}
