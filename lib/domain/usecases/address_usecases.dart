import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/geo_point_entity.dart';
import 'package:glasses/domain/repositories/address_repository.dart';
import 'package:glasses/domain/repositories/geocoding_repository.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/log_utils.dart';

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

  GetDefaultAddressUseCase({
    required this.fetchDefaultAddress,
  });

  @override
  Future<AddressEntity?> exec() async {
    return await fetchDefaultAddress.exec();
  }
}

class GetLocationAddressUseCase extends UseCase<AddressEntity?> {
  final LocationServices locationServices;

  GetLocationAddressUseCase({required this.locationServices});

  @override
  Future<AddressEntity?> exec() async {
    try {
      final granted = await locationServices.requestLocationPermission();
      if (!granted) return null;

      final addr = await locationServices.getAddress();
      if (addr == null) return null;
      if (!_isVietnamAddress(addr)) return null;

      final parsed = _parseLocationAddress(addr);
      if (parsed == null) return null;

      return AddressEntity(
        id: 'location',
        name: 'Current Location',
        phone: '',
        address: addr,
        isDefault: false,
        province: parsed['province'],
        district: parsed['district'],
        ward: parsed['ward'],
        street: parsed['street'],
      );
    } catch (e) {
      LogUtils.e('GetLocationAddressUseCase: $e');
      return null;
    }
  }

  bool _isVietnamAddress(String address) {
    const keys = [
      'Việt Nam',
      'Vietnam',
      'VN',
      'Hà Nội',
      'TP.HCM',
      'Thành phố Hồ Chí Minh',
      'Ho Chi Minh',
      'Đà Nẵng',
      'Hải Phòng',
      'Cần Thơ',
      'Huế',
      'Nha Trang',
      'Vũng Tàu'
    ];
    final low = address.toLowerCase();
    return keys.any((k) => low.contains(k.toLowerCase()));
  }

  Map<String, String>? _parseLocationAddress(String address) {
    try {
      final parts = address.split(',').map((e) => e.trim()).toList();
      if (parts.length < 3) return null;

      String province = _normalizeAdmin(parts.last);
      String district = _normalizeAdmin(parts[parts.length - 2]);
      String ward = _normalizeAdmin(parts[parts.length - 3]);

      final streetParts = parts.sublist(0, parts.length - 3);
      final street = streetParts.join(', ').trim();

      return {
        'province': province,
        'district': district,
        'ward': ward,
        'street': street,
      };
    } catch (_) {
      return null;
    }
  }

  static String _normalizeAdmin(String s) {
    var x = _removeDiacritics(s).toLowerCase().trim();
    for (final p in const [
      'tinh ',
      'thanh pho ',
      'tp. ',
      'tp ',
      'quan ',
      'huyen ',
      'thi xa ',
      'thi tran ',
      'phuong ',
      'xa '
    ]) {
      if (x.startsWith(p)) {
        x = x.substring(p.length).trim();
        break;
      }
    }
    if (x.isEmpty) return s.trim();
    return x[0].toUpperCase() + x.substring(1);
  }

  static String _removeDiacritics(String str) {
    const src =
        'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ'
        'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
    const dst =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIoooooooooooooooooUUUUUUUUUUUYYYYYĐ';
    final map = <String, String>{};
    for (var i = 0; i < src.length; i++) {
      map[src[i]] = dst[i];
    }
    final sb = StringBuffer();
    for (final ch in str.split('')) {
      sb.write(map[ch] ?? ch);
    }
    return sb.toString();
  }
}

class ForwardGeocodeAddressUseCase
    extends StatelessUseCase<GeoPointEntity?, String> {
  final GeocodingRepository repository;

  ForwardGeocodeAddressUseCase({required this.repository});

  @override
  Future<GeoPointEntity?> exec(String params) {
    return repository.forwardGeocode(params);
  }
}
