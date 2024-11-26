import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/repositories/address_repository.dart';

class FetchPaymentAddressUseCase extends UseCase<List<AddressEntity>> {
  final AddressRepository repository;

  FetchPaymentAddressUseCase({required this.repository});

  @override
  Future<List<AddressEntity>> exec() async {
    final response = await repository.getAddresses();
    return response.items.map((e) => e.toEntity()).toList();
  }
}

class FetchDefaultAddressUseCase extends UseCase<AddressEntity?> {
  final AddressRepository repository;

  FetchDefaultAddressUseCase({required this.repository});

  @override
  Future<AddressEntity?> exec() async {
    final AddressModel? result = await repository.getDefaultAddress();
    return result?.toEntity();
  }
}

class CreateAddressUseCase extends UseCaseParams<AddressEntity, AddressParams> {
  final AddressRepository repository;

  CreateAddressUseCase({required this.repository});

  @override
  Future<AddressEntity> exec() async {
    AddressModel result = await repository.createAddress(params: params);
    return result.toEntity();
  }

  late AddressParams params;

  @override
  void setParams(AddressParams params) {
    this.params = params;
  }
}
