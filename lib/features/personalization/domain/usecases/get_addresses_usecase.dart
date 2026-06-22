import 'package:dartz/dartz.dart';
import 'package:urban_thread/core/usecases/usecase.dart';
import 'package:urban_thread/features/personalization/domain/entities/address_entity.dart';
import 'package:urban_thread/features/personalization/domain/repositories/address_repository.dart';

class GetAddressesUsecase implements UseCase<List<AddressEntity>, NoParams> {
  final AddressRepository repository;

  GetAddressesUsecase(this.repository);

  @override
  Future<Either<String, List<AddressEntity>>> call(NoParams params) async {
    return await repository.getAddresses();
  }
}
