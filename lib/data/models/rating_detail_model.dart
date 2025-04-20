import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/client_model.dart';
import 'package:glasses/data/models/package_model.dart';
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
    @JsonKey(name: 'packageId') required PackageModel packageId,
    @JsonKey(name: 'serviceId') required String serviceId,
    @JsonKey(name: 'star') required int star,
    @JsonKey(name: 'content') required String content,
    @JsonKey(name: 'clientId') required ClientModel clientId,
    @JsonKey(name: 'responseStatus') required String responseStatus,
    @JsonKey(name: 'createdAt') required String createdAt,
    @JsonKey(name: 'updatedAt') required String updatedAt,
    @JsonKey(name: 'listResponse') required List<ResponseModel> listResponse,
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
      package: packageId.toEntity(),
      serviceId: serviceId,
      star: star,
      content: content,
      client: clientId.toEntity(),
      responseStatus: responseStatus,
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
      listResponse:
      listResponse.map((response) => response.toEntity()).toList(),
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
        name: technicianId.fullName ?? technicianId.email,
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
