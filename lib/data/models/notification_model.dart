import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

enum StatusNotification {
  @JsonValue('dangKyMoi')
  NewSignUp,
  @JsonValue('ctvKtvMoi')
  NewCtvKtv,
  @JsonValue('suaChua')
  Repair,
  @JsonValue('danhGia')
  Rating,
  @JsonValue('giaoDich')
  Transaction,
  @JsonValue('donHang')
  Order,
  @JsonValue('tinNhan')
  Chat,
  @JsonValue('xetDuyet')
  Approval,
  @JsonValue('lich')
  Schedule,
  @JsonValue('xacNhanDonHang')
  ConfirmOrder,
  @JsonValue('khieuNai')
  Complaint,
}

@freezed
class LabelModel with _$LabelModel {
  const factory LabelModel({
    required StatusNotification status,
  }) = _LabelModel;

  factory LabelModel.fromJson(Map<String, dynamic> json) =>
      _$LabelModelFromJson(json);
}

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    @JsonKey(name: '_id') required String id,
    required DateTime date,
    required bool isReaded,
    required String content,
    required String description,
    required String role,
    required String userId,
    required List<LabelModel> labels,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') required int v,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}

@freezed
class NotificationsResponse with _$NotificationsResponse {
  const factory NotificationsResponse({
    required int total,
    required List<NotificationModel> data,
  }) = _NotificationsResponse;

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseFromJson(json);
}
