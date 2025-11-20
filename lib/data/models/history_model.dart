import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/domain/entities/history_entity.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/features/pages/notification/notification_extensions.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

part 'history_model.freezed.dart';
part 'history_model.g.dart';

@freezed
class HistoryModel with _$HistoryModel {
  const factory HistoryModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'date') DateTime? date,
    @JsonKey(name: 'orderComboId') String? orderComboId,
    @JsonKey(name: 'usage_number') int? usageNumber,
    @JsonKey(name: 'packageId') HistoryPackageInfo? packageInfo,
    @JsonKey(name: 'listOrderService')
    List<OrderServiceModel>? listOrderService,
  }) = _HistoryModel;

  factory HistoryModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryModelFromJson(json);
}

@freezed
class HistoryPackageInfo with _$HistoryPackageInfo {
  const factory HistoryPackageInfo({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'image') String? image,
  }) = _HistoryPackageInfo;

  factory HistoryPackageInfo.fromJson(Map<String, dynamic> json) =>
      _$HistoryPackageInfoFromJson(json);
}

extension HistoryModelExtension on HistoryModel {
  HistoryEntity toEntity() {
    final DateTime start = date ?? DateTime.now();

    String? durationName;
    try {
      durationName = listOrderService
          ?.firstOrNull?.listOrderServiceType.firstOrNull?.serviceType?.name;
    } catch (_) {}

    final String usageString =
        DatetimeUtils.formatHistoryUsage(start, durationName);

    return HistoryEntity(
      id: id,
      packageName: packageInfo?.name ?? Constants.kEmpty,
      packageImage: packageInfo?.image ?? '',
      formattedUsage: usageString,
      usageNumber: usageNumber ?? 0,
      services: (listOrderService ?? []).map((os) {
        return HistoryServiceEntity(
          id: os.id,
          name: os.service?.name ?? Constants.kEmpty,
          image: os.service?.image ?? '',
          listServiceType: os.listOrderServiceType.map((ost) {
            return HistoryServiceTypeEntity(
              id: ost.id,
              name: ost.serviceType?.name ?? Constants.kEmpty,
              quantity: ost.quantity,
              technicians: (ost.orderTechnicians ?? [])
                  .map((ot) => ot.toEntity())
                  .toList(),
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}
