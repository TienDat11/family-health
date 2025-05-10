import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/client_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

part 'rating_detail_model.freezed.dart';
part 'rating_detail_model.g.dart';

@freezed
class RatingDetailModel with _$RatingDetailModel {
  factory RatingDetailModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'code') required String code,
    @JsonKey(name: 'date') required String date,
    @JsonKey(name: 'orderId') OrderModel? orderId,
    @JsonKey(name: 'star') required int star,
    @JsonKey(name: 'content') required String content,
    @JsonKey(name: 'clientId') ClientModel? clientId,
    @JsonKey(name: 'technicianIds') List<String>? technicianIds,
    @JsonKey(name: 'responseStatus') required String responseStatus,
    @JsonKey(name: 'packageId') PackageModel? packageId,
    @JsonKey(name: 'monthComboId') ComboModel? monthComboId,
    @JsonKey(name: 'createdAt') required String createdAt,
    @JsonKey(name: 'updatedAt') required String updatedAt,
    @JsonKey(name: '__v') required int version,
  }) = _RatingDetailModel;

  factory RatingDetailModel.fromJson(Map<String, dynamic> json) =>
      _$RatingDetailModelFromJson(json);
}

extension RatingDetailModelX on RatingDetailModel {
  RatingDetailEntity toEntity() {
    return RatingDetailEntity(
      id: id,
      code: code,
      date: DateTime.parse(date),
      orderId: orderId?.toListEntity(),
      packageId: packageId?.toEntity(),
      monthComboId: monthComboId?.toEntity(),
      star: star,
      content: content,
      technicianIds: technicianIds ?? [],
      clientId: clientId?.toEntity(),
      responseStatus: responseStatus,
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
    );
  }
}

@freezed
class ResponseModel with _$ResponseModel {
  factory ResponseModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'ratingId') required String ratingId,
    @JsonKey(name: 'content') required String content,
    @JsonKey(name: 'technicianId') required TechnicianModel technicianId,
    @JsonKey(name: 'createdAt') required String createdAt,
    @JsonKey(name: 'updatedAt') required String updatedAt,
  }) = _ResponseModel;

  factory ResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseModelFromJson(json);
}

extension ResponseModelX on ResponseModel {
  ResponseEntity toEntity() {
    return ResponseEntity(
      id: id,
      ratingId: ratingId,
      content: content,
      technician: TechnicianEntity(
        id: technicianId.id,
        name: technicianId.fullName ?? technicianId.email ?? '',
        address: technicianId.address,
        ward: technicianId.ward,
        district: technicianId.district,
        province: technicianId.province,
        description: technicianId.description,
        thumbnail: technicianId.image,
      ),
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
    );
  }
}
