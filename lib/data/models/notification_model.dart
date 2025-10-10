import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/enums/status_notification.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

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
    @JsonKey(
      readValue: _createdAtReadValue,
      fromJson: _dateTimeFromJson,
      toJson: _dateTimeToJson,
    )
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
    @JsonKey(includeIfNull: true) Map<String, dynamic>? detail,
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

Object? _createdAtReadValue(Map<dynamic, dynamic> json, String _) =>
    json['createdAt'];

DateTime _dateTimeFromJson(Object? value) {
  if (value is String) {
    return DateTime.parse(value);
  }
  throw ArgumentError('Invalid date value: $value');
}

String _dateTimeToJson(DateTime value) => value.toIso8601String();
