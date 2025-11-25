import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/list_rating_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/surcharge_model.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:uuid/uuid.dart';

part 'package_model.freezed.dart';
part 'package_model.g.dart';

@freezed
class PackageModel with _$PackageModel {
  factory PackageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'startTime') String? startTime,
    @JsonKey(name: 'endTime') String? endTime,
    @JsonKey(name: 'area') String? area,
    @JsonKey(name: 'note') String? note,
    @JsonKey(name: 'isActivate') bool? isActivate,
    @JsonKey(name: 'maxPrice') int? maxPrice,
    @JsonKey(name: 'averageStar') double? averageStar,
    @JsonKey(name: 'countRating') int? countRating,
    @JsonKey(name: 'numberUsed') int? numberUsed,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'maxStar') int? maxStar,
    @JsonKey(name: 'listService') List<ServiceModel>? listService,
    @JsonKey(name: 'listSurcharge') List<SurchargeModel>? listSurcharge,
    @Default(<ListRatingModel>[])
    @JsonKey(
      name: 'listRating',
      defaultValue: <ListRatingModel>[],
    )
    List<ListRatingModel> listRating,
    @JsonKey(name: 'listVoucher', defaultValue: [])
    @PackageVoucherModelOrIdListConverter()
    List<ModelOrId<PackageVoucherModel>>? listVoucher,
  }) = _PackageModel;

  factory PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);
}

@freezed
class PackageVoucherModel with _$PackageVoucherModel {
  factory PackageVoucherModel({
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'percent') int? percent,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'objectOfUse') String? objectOfUse,
    @JsonKey(name: 'isCumulative') bool? isCumulative,
    @JsonKey(name: 'isChangeByPoint') bool? isChangeByPoint,
    @JsonKey(name: 'isLocked') bool? isLocked,
    @JsonKey(name: 'amount') int? amount,
    @JsonKey(name: 'point') int? point,
    @JsonKey(name: 'detail') String? detail,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'type') String? type,
  }) = _PackageVoucherModel;

  factory PackageVoucherModel.fromJson(Map<String, dynamic> json) =>
      _$PackageVoucherModelFromJson(json);
}

extension PackageVoucherModelExtension on PackageVoucherModel {
  VoucherEntity toListEntity() {
    return VoucherEntity(
      id: const Uuid().v1(),
      code: code ?? Constants.kEmpty,
      description: description ?? Constants.kEmpty,
      name: name ?? Constants.kEmpty,
      type: type ?? Constants.kEmpty,
      percent: percent ?? 0,
      quantity: quantity ?? 0,
      point: point ?? 0,
      updatedAt: DateTime.now(),
    );
  }
}

extension PackageModelExtension on PackageModel {
  String? _getImageUrl(String? image) {
    return !image.isNullOrEmpty ? '${RemoteConfig().kBaseURL}/$image' : null;
  }

  String _minPrice(List<ServiceModel>? services) {
    int minPrice = double.maxFinite.toInt();
    services?.forEach((service) {
      service.listServiceType?.forEach((type) {
        if ((type.price ?? 0) < minPrice) {
          minPrice = type.price ?? 0;
        }
      });
    });
    return MoneyUtils.getServiceMoney(price: minPrice, discount: 0);
  }

  ServiceListEntity toListEntity() {
    return ServiceListEntity(
      id: id,
      thumbnail: _getImageUrl(image),
      title: name ?? Constants.kEmpty,
      price: _minPrice(listService),
      numOfUsed: 0,
      rating: 0,
    );
  }

  ServiceEntity toEntity() {
    return ServiceEntity(
      id: id,
      thumbnail: _getImageUrl(image),
      title: name ?? Constants.kEmpty,
      price: _minPrice(listService),
      description: note ?? Constants.kEmpty,
      countRating: countRating ?? 0,
      numOfUsed: numberUsed ?? 0,
      rating: averageStar ?? 0,
      packages: (listService ?? []).map((e) => e.toEntity()).toList(),
      surcharges: (listSurcharge ?? []).map((e) => e.toEntity()).toList(),
      listRatings: listRating.map((rating) => rating.toEntity()).toList(),
      listVouchers: (listVoucher ?? [])
          .map((v) => v.model?.toListEntity())
          .whereType<VoucherEntity>()
          .toList(),
    );
  }
}
