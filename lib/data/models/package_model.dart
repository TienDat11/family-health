import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/surcharge_model.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'package_model.freezed.dart';
part 'package_model.g.dart';

@freezed
class PackageModel with _$PackageModel {
  factory PackageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String? name,
    @JsonKey(name: 'percent') required int? percent,
    @JsonKey(name: 'area') required String? area,
    @JsonKey(name: 'note') required String? note,
    @JsonKey(name: 'isActivate') required bool? isActivate,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'listService') required List<ServiceModel>? listService,
    @JsonKey(name: 'listSurcharge')
    required List<SurchargeModel>? listSurcharge,
  }) = _PackageModel;

  factory PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);
}

extension PackageModelExtension on PackageModel {
  String? _getImageUrl(String? image) {
    return !image.isNullOrEmpty ? '${RemoteConfig().kBaseURL}/$image' : null;
  }

  String _minPrice(List<ServiceModel>? services) {
    int minPrice = double.maxFinite.toInt();

    services?.forEach((service) {
      service.listServiceType?.forEach((type) {
        if (type.price < minPrice) {
          minPrice = type.price;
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
      description: note ?? Constants.kEmpty,
      numOfUsed: 0,
      rating: 0,
      packages: (listService ?? []).map((e) => e.toEntity()).toList(),
      surcharges: (listSurcharge ?? []).map((e) => e.toEntity()).toList(),
    );
  }
}
