import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/repositories/address_repository.dart';
import 'package:glasses/services/location_services.dart';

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

class FetchAddressByIdUseCase extends UseCaseParams<AddressEntity, String> {
  final AddressRepository repository;

  late String id;

  FetchAddressByIdUseCase({required this.repository});

  @override
  Future<AddressEntity> exec() async {
    final AddressModel result = await repository.getAddressBy(id: id);
    return result.toEntity();
  }

  @override
  void setParams(String params) {
    this.id = params;
  }
}

class UpdateAddressUseCase
    extends UseCaseParams<AddressEntity, UpdateAddressParams> {
  final AddressRepository repository;

  UpdateAddressUseCase({required this.repository});

  @override
  Future<AddressEntity> exec() async {
    AddressModel result = await repository.updateAddress(params: params);
    return result.toEntity();
  }

  late UpdateAddressParams params;

  @override
  void setParams(UpdateAddressParams params) {
    this.params = params;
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

class GetDefaultAddressUseCase extends UseCase<AddressEntity?> {
  final FetchDefaultAddressUseCase fetchDefaultAddress;
  final LocationServices locationServices;

  GetDefaultAddressUseCase({
    required this.fetchDefaultAddress,
    required this.locationServices,
  });

  @override
  Future<AddressEntity?> exec() async {
    try {
      final hasLocationPermission = await locationServices.requestLocationPermission();
      
      if (hasLocationPermission) {
        await locationServices.getCurrentLocation();
        final locationAddress = locationServices.getAddress();
        
        if (locationAddress != null && _isVietnamAddress(locationAddress)) {
          final parsedAddress = _parseLocationAddress(locationAddress);
          if (parsedAddress != null) {
            return AddressEntity(
              id: 'location',
              name: 'Current Location',
              phone: '',
              address: locationAddress,
              isDefault: true,
              province: parsedAddress['province'],
              district: parsedAddress['district'],
              ward: parsedAddress['ward'],
              street: parsedAddress['street'],
            );
          }
        }
      }
      
      return await fetchDefaultAddress.exec();
    } catch (e) {
      return await fetchDefaultAddress.exec();
    }
  }

  bool _isVietnamAddress(String address) {
    final vietnamKeywords = [
      'Vietnam', 'Việt Nam', 'VN', 'Hà Nội', 'TP.HCM', 'Ho Chi Minh',
      'Đà Nẵng', 'Hải Phòng', 'Cần Thơ', 'Huế', 'Nha Trang', 'Vũng Tàu'
    ];
    return vietnamKeywords.any((keyword) => 
        address.toLowerCase().contains(keyword.toLowerCase()));
  }

  Map<String, String>? _parseLocationAddress(String address) {
    try {
      final parts = address.split(', ');
      if (parts.length >= 3) {
        return {
          'street': parts[0],
          'ward': parts[1],
          'district': parts[2],
          'province': parts.length > 3 ? parts[3] : parts[2],
        };
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
