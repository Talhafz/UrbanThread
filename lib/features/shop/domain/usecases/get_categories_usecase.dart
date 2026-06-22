import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/shop/domain/entities/category_entity.dart';
import 'package:urban_thread/features/shop/domain/repositories/category_repository.dart';

class GetCategoriesUsecase implements UseCase<List<CategoryEntity>, NoParams> {
  final CategoryRepository repository;

  GetCategoriesUsecase(this.repository);

  @override
  Future<Either<String, List<CategoryEntity>>> call(NoParams params) async {
    return await repository.getCategories();
  }
}
