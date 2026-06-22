import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/reviews/domain/entities/review_entity.dart';
import 'package:urban_thread/features/reviews/domain/repositories/review_repository.dart';

class GetProductReviewsUsecase
    implements UseCase<List<ReviewEntity>, GetProductReviewsParams> {
  final ReviewRepository repository;

  GetProductReviewsUsecase(this.repository);

  @override
  Future<Either<String, List<ReviewEntity>>> call(
      GetProductReviewsParams params) async {
    return await repository.getProductReviews(
      params.productId,
      page: params.page,
      limit: params.limit,
    );
  }
}

class GetProductReviewsParams {
  final String productId;
  final int page;
  final int limit;

  GetProductReviewsParams({
    required this.productId,
    this.page = 0,
    this.limit = 20,
  });
}
