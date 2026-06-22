import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/wishlist/domain/entities/wishlist_item_entity.dart';
import 'package:urban_thread/features/wishlist/domain/repositories/wishlist_repository.dart';

class AddToWishlistUsecase implements UseCase<WishlistItemEntity, String> {
  final WishlistRepository repository;

  AddToWishlistUsecase(this.repository);

  @override
  Future<Either<String, WishlistItemEntity>> call(String productId) async {
    return await repository.addToWishlist(productId);
  }
}
