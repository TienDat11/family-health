import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/shared/constants/constants.dart';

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
    required DateTime? createdAt,
    required DateTime? updatedAt,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
}

extension AddressModelExtension on AddressModel {
  AddressEntity toEntity() {
    return AddressEntity(
      id: id,
      name: fullName,
      phone: phone ?? Constants.kEmpty,
      address: "$address, $ward, $district, $province",
      isDefault: isDefaultAddress,
    );
  }
}
