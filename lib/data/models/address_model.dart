import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'address_model.freezed.dart';
part 'address_model.g.dart';

@freezed
class AddressModel with _$AddressModel {
  const factory AddressModel({
    @JsonKey(name: '_id') required String id,
    required String fullName,
    required String? phone,
    required String? province,
    required String? district,
    required String? ward,
    required String? address,
    required bool isDefaultAddress,
    @JsonKey(fromJson: _toNullableDouble) required double? latitude,
    @JsonKey(fromJson: _toNullableDouble) required double? longitude,
    required DateTime? createdAt,
    required DateTime? updatedAt,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
}

double? _toNullableDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

extension AddressModelExtension on AddressModel {
  String parse(String? s) => (s == null || s.isNullOrEmpty) ? Constants.kEmpty : "$s, ";
  String _joinNonNull(List<String?> parts) =>
      parts.where((e) => (e ?? '').trim().isNotEmpty).join(', ');

  AddressEntity toEntity() {
    return AddressEntity(
      id: id,
      name: fullName,
      phone: phone ?? Constants.kEmpty,
      address: _joinNonNull([address, ward, district, province]),
      isDefault: isDefaultAddress,
      street: address,
      ward: ward,
      district: district,
      province: province,
      latitude: latitude,
      longitude: longitude,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
