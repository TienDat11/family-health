import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/address_model.dart';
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
