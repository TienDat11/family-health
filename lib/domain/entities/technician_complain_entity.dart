import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';

class TechnicianComplainEntity {
  final String id;
  final String code;
  final String? issue;
  final String? reason;
  final String? description;
  final String? type;
  final String? status;
  final String? responseStatus;
  final DateTime? dateRequest;
  final UserEntity? client;
  final OrderEntity? order;
  final List<String>? listImage;

  TechnicianComplainEntity({
    required this.id,
    required this.code,
    this.issue,
    this.reason,
    this.description,
    this.type,
    this.status,
    this.responseStatus,
    this.dateRequest,
    this.client,
    this.order,
    this.listImage,
  });
}

extension TechnicianComplainEntityX on TechnicianComplainEntity {
  String get responseStatusText {
    switch (responseStatus) {
      case 'yetResponse':
        return 'Chưa phản hồi';
      case 'responded':
        return 'Đã phản hồi';
      default:
        return 'Chưa phản hồi';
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
        return 'Chờ xử lý';
    }
  }

  String get typeText {
    switch (type) {
      case 'khieuNai':
        return 'Khiếu nại';
      case 'suCo':
        return 'Sự cố';
      default:
        return 'Khiếu nại';
    }
  }
} 