import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/domain/entities/prize_entity.dart';

part 'lucky_wheel_item_model.freezed.dart';
part 'lucky_wheel_item_model.g.dart';

@freezed
class CreatedByModel with _$CreatedByModel {
  const factory CreatedByModel({
    @JsonKey(name: '_id') required String id,
    required String username,
    required String role,
    required String email,
    required String phone,
    required bool enteredReferralCode,
    required bool status,
    required bool isVerify,
    required bool isCheckOtp,
    required String statusAccount,
    required String gender,
    required int orderNumber,
    required int serviceNumber,
    @Default([]) List<String> listTechnicianImage,
    @Default([]) List<String> listCitizenIDImage,
    required String createdAt,
    required String updatedAt,
    @JsonKey(name: '__v') required int version,
    required String lastLogin,
    required String linkProfile,
    required String imageQr,
    required String walletId,
    required String deviceId,
  }) = _CreatedByModel;

  factory CreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$CreatedByModelFromJson(json);
}

@freezed
class LuckyWheelItemModel with _$LuckyWheelItemModel {
  const factory LuckyWheelItemModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    required String name,
    required CreatedByModel createdBy,
    required PackageModel packageId,
    required int quantity,
    required int numberNeededOfReceive,
    required String createdAt,
    required String updatedAt,
    @JsonKey(name: '__v') required int version,
    String? image,
    @JsonKey(name: 'codeSetting', fromJson: _parseInt) required int codeSetting,
  }) = _LuckyWheelItemModel;

  factory LuckyWheelItemModel.fromJson(Map<String, dynamic> json) =>
      _$LuckyWheelItemModelFromJson(json);
}

extension LuckyWheelItemModelMapper on LuckyWheelItemModel {
  PrizeEntity toEntity() {
    return PrizeEntity(
      name: name,
      image: image ?? 'assets/images/gift.png',
      quantity: quantity,
      codeSetting: codeSetting,
    );
  }
}

int _parseInt(dynamic value) => int.tryParse(value.toString()) ?? 0;
