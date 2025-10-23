import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/journey_order_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/plugins/countries/strings/es.dart';

part 'order_technician_model.freezed.dart';
part 'order_technician_model.g.dart';

@freezed
class OrderTechnicianModel with _$OrderTechnicianModel {
  factory OrderTechnicianModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "technicianStatus") required String? technicianStatus,
    @JsonKey(name: "schedule") required DateTime? schedule,
    @JsonKey(name: "serveTime") required String? serveTime,
    @JsonKey(name: "estimateTime") required String? estimateTime,
    @JsonKey(name: "technicianId") required TechnicianModel? technician,
    @JsonKey(name: "list_journey_order")
    required List<JourneyOrderModel>? listJourneyOrder,
  }) = _OrderTechnicianModel;

  factory OrderTechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$OrderTechnicianModelFromJson(json);
}

extension OrderTechnicianModelExtension on OrderTechnicianModel {
  OrderTechnicianEntity toEntity() {
    return OrderTechnicianEntity(
      id: id,
      estimateTime: estimateTime,
      technician: technician?.toListEntity(),
      journeyOrders: (listJourneyOrder ?? const [])
          .map((j) =>
              JourneyOrderEntity(id: j.id, status: j.status, date: j.date))
          .toList(),
    );
  }
}
