import 'package:freezed_annotation/freezed_annotation.dart';
import 'client_model.dart';
import 'order_model.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/entities/user_entity.dart';

part 'technician_complain_model.freezed.dart';
part 'technician_complain_model.g.dart';

@freezed
class TechnicianComplainModel with _$TechnicianComplainModel {
  const factory TechnicianComplainModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    String? issue,
    String? reason,
    String? description,
    String? type,
    String? status,
    String? responseStatus,
    DateTime? createdAt,
    ClientModel? clientId,
    OrderModel? orderId,
    List<String>? listImage,
  }) = _TechnicianComplainModel;

  factory TechnicianComplainModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianComplainModelFromJson(json);
}

extension TechnicianComplainModelX on TechnicianComplainModel {
  String get responseStatusText {
    switch (responseStatus) {
      case 'yetResponse':
        return 'Chưa phản hồi';
      case 'responded':
        return 'Đã phản hồi';
      default:
        return '';
    }
  }

  String get statusText {
    switch (status) {
      case 'choXuly':
        return 'Chờ xử lý';
      case 'daXuly':
        return 'Đã xử lý';
      case 'daHuy':
        return 'Đã huỷ';
      default:
        return '';
    }
  }

  String get typeText {
    switch (type) {
      case 'khieuNai':
        return 'Khiếu nại';
      case 'suCo':
        return 'Sự cố';
      default:
        return '';
    }
  }
}

extension TechnicianComplainModelMapper on TechnicianComplainModel {
  UserEntity? _clientToUserEntity(ClientModel? clientModel) {
    if (clientModel == null) return null;
    
    return UserEntity(
      id: clientModel.id ?? '',
      fullName: clientModel.username ?? 'Unknown',
      phoneNumber: '0123456789', // Default value since ClientModel doesn't have phone
      avatar: clientModel.avatar,
      createdAt: DateTime.now(), // Default value since ClientModel doesn't have createdAt
      gender: clientModel.gender,
      address: clientModel.country,
    );
  }

  TechnicianComplainEntity toEntity() {
    return TechnicianComplainEntity(
      id: id,
      code: code,
      issue: issue,
      reason: reason,
      description: description,
      type: type,
      status: status,
      responseStatus: responseStatus,
      createdAt: createdAt,
      client: _clientToUserEntity(clientId),
      order: orderId?.toListEntity(),
      listImage: listImage,
    );
  }
} 