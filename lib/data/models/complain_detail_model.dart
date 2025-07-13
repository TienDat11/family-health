import 'package:freezed_annotation/freezed_annotation.dart';
import 'client_model.dart';
import 'order_model.dart';
import 'transaction_model.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/features/feature_locator.dart';

part 'complain_detail_model.freezed.dart';
part 'complain_detail_model.g.dart';

@freezed
class ComplainDetailModel with _$ComplainDetailModel {
  const factory ComplainDetailModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    String? role,
    @JsonKey(name: 'dateRequest') DateTime? dateRequest,
    ClientModel? clientId,
    OrderModel? orderId,
    TransactionModel? transactionId,
    String? issue,
    String? reason,
    String? description,
    String? type,
    String? status,
    String? responseStatus,
    List<String>? listImage,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dateHandle,
    DateTime? dateRefund,
    int? percentRefundMoney,
    String? plan,
  }) = _ComplainDetailModel;

  factory ComplainDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ComplainDetailModelFromJson(json);
}

extension ComplainDetailModelMapper on ComplainDetailModel {
  UserEntity? _clientToUserEntity(ClientModel? clientModel) {
    if (clientModel == null) return null;
    return UserEntity(
      id: clientModel.id ?? '',
      fullName: clientModel.username ?? 'Unknown',
      phoneNumber: '', // Nếu có phone thì map vào
      avatar: clientModel.avatar,
      createdAt: DateTime.now(),
      gender: clientModel.gender,
      address: clientModel.country,
    );
  }

  ComplainDetailEntity toEntity() {
    return ComplainDetailEntity(
      id: id,
      code: code,
      role: role,
      dateRequest: dateRequest,
      client: _clientToUserEntity(clientId),
      order: orderId?.toListEntity(),
      transaction: transactionId?.toEntity(),
      issue: issue,
      reason: reason,
      description: description,
      type: type,
      status: status,
      responseStatus: responseStatus,
      listImage: listImage,
      createdAt: createdAt,
      updatedAt: updatedAt,
      dateHandle: dateHandle,
      dateRefund: dateRefund,
      percentRefundMoney: percentRefundMoney,
      plan: plan,
    );
  }
} 