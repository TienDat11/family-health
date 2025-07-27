import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/accumulate_expertise_service_model.dart';
import 'package:glasses/data/models/accumulate_order_model.dart';
import 'package:glasses/data/models/accumulate_order_service_model.dart';
import 'package:glasses/data/models/order_package_model.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'accumulate_history_model.freezed.dart';
part 'accumulate_history_model.g.dart';

@freezed
class AccumulateHistoryModel with _$AccumulateHistoryModel {
  factory AccumulateHistoryModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'userIntroduceId')
    required UserIntroduceModel? userIntroduceCode,
    @JsonKey(name: 'userEnterCodeId')
    required UserIntroduceModel? userEnterCode,
    @JsonKey(name: 'orderId') required dynamic order,
    @JsonKey(name: 'isRegister') required bool? isRegister,
    @JsonKey(name: 'status') required String? status,
    @JsonKey(name: 'isOrder') required bool? isOrder,
    @JsonKey(name: 'isPayment') required bool? isPayment,
    @JsonKey(name: 'isUseVoucher') required bool? isUseVoucher,
    @JsonKey(name: 'createdAt') required DateTime? createdAt,
    @JsonKey(name: 'serviceAmount') required int? serviceAmount,
    @JsonKey(name: 'commissionAmount') required int? commissionAmount,
  }) = _AccumulateHistoryModel;

  factory AccumulateHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateHistoryModelFromJson(json);
}

@freezed
class UserIntroduceModel with _$UserIntroduceModel {
  factory UserIntroduceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'fullName') required String fullName,
    @JsonKey(name: 'code') required String? code,
    @JsonKey(name: 'serviceNumber') required int? serviceNumber,
    @JsonKey(name: 'role') required String role,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'address') required String? address,
    @JsonKey(name: 'referralCode') required String? referralCode,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'isVerify') required bool isVerify,
    @JsonKey(name: 'lastLogin') required String? lastLogin,
    @JsonKey(name: 'avatar') required String? avatar,
    @JsonKey(name: 'birth') required String? birth,
    @JsonKey(name: 'nationality') required String? nationality,
    @JsonKey(name: 'listTechnicianImage')
    required List<UserImageModel>? technicianImages,
    @JsonKey(name: 'expertiseId') dynamic expertiseId,
  }) = _UserIntroduceModel;

  factory UserIntroduceModel.fromJson(Map<String, dynamic> json) =>
      _$UserIntroduceModelFromJson(json);
}

extension UserIntroduceModelExtension on UserIntroduceModel {
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      code: code,
      serviceNumber: serviceNumber,
      fullName: fullName,
      phoneNumber: phone,
      avatar: avatar,
      createdAt: createdAt,
      countryCode: nationality,
    );
  }
}

extension AccumulateHistoryModelExtension on AccumulateHistoryModel {
  AccumulateHistoryEntity toEntity() {
    return AccumulateHistoryEntity(
      id: id,
      userIntroduceCode: userIntroduceCode?.toEntity(),
      userEnterCode: userEnterCode?.toEntity(),
      orderCode: order?['code'],
      orderPackages: List.of(order?["listOrderPackage"] ?? [])
          .map((e) => OrderPackageModel.fromJson(e))
          .toList(),
      // technicianServices: List.of(
      //         userEnterCode?.expertiseId?['listServiceTypeTechnician'] ?? [])
      //     .map((e) => TechnicianServiceTypeModel.fromJson(e))
      //     .toList(),
      status: status ?? Constants.kEmpty,
      isRegistration: isRegister ?? false,
      isOrdered: isOrder ?? false,
      isCheckedOut: isPayment ?? false,
      hasUsingVoucher: isUseVoucher ?? false,
      createdAt: createdAt ?? DateTime.now(),
      commissionAmount: commissionAmount ?? 0,
      serviceAmount: serviceAmount ?? 0,
    );
  }
}
