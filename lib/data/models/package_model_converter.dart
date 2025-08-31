import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/list_rating_model.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PackageOrString {
  final PackageModel? packageModel;
  final String? packageId;

  PackageOrString._({this.packageModel, this.packageId});

  factory PackageOrString.fromJson(dynamic json) {
    LogUtils.d('PackageOrString.fromJson: $json');
    if (json == null) {
      return PackageOrString._();
    }
    if (json is String) {
      LogUtils.d('PackageOrString.fromJson: treating as string');
      return PackageOrString._(packageId: json);
    } else if (json is Map<String, dynamic>) {
      LogUtils.d('PackageOrString.fromJson: treating as Map');
      return PackageOrString._(packageModel: PackageModel.fromJson(json));
    } else {
      LogUtils.d('Invalid json for PackageOrString: $json');
      return PackageOrString._();
    }
  }

  dynamic toJson() {
    if (packageModel != null) {
      return packageModel!.toJson();
    }
    return packageId;
  }
}

class TechnicianModelOrString {
  final TechnicianModel? model;
  final String? id;

  TechnicianModelOrString._({this.model, this.id});

  factory TechnicianModelOrString.fromJson(dynamic json) {
    if (json is String) {
      return TechnicianModelOrString._(id: json);
    } else if (json is Map<String, dynamic>) {
      return TechnicianModelOrString._(model: TechnicianModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for PackageOrString');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return model!.toJson();
    }
    return id;
  }
}

class AccumulateModelOrId {
  final AccumulateModel? model;
  final String? id;

  AccumulateModelOrId._({this.model, this.id});

  factory AccumulateModelOrId.fromJson(dynamic json) {
    if (json is String) {
      return AccumulateModelOrId._(id: json);
    } else if (json is Map<String, dynamic>) {
      return AccumulateModelOrId._(model: AccumulateModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for UserModelOrId');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return (model as dynamic).toJson();
    }
    return id;
  }
}

class FHWalletModelOrId {
  final FHWalletModel? model;
  final String? id;

  FHWalletModelOrId._({this.model, this.id});

  factory FHWalletModelOrId.fromJson(dynamic json) {
    if (json is String) {
      return FHWalletModelOrId._(id: json);
    } else if (json is Map<String, dynamic>) {
      return FHWalletModelOrId._(model: FHWalletModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for UserModelOrId');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return (model as dynamic).toJson();
    }
    return id;
  }
}

class UserModelOrId {
  final UserModel? model;
  final String? id;

  UserModelOrId._({this.model, this.id});

  factory UserModelOrId.fromJson(dynamic json) {
    if (json is String) {
      return UserModelOrId._(id: json);
    } else if (json is Map<String, dynamic>) {
      return UserModelOrId._(model: UserModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for UserModelOrId');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return model!.toJson();
    }
    return id;
  }
}

class ListRatingClientModelOrId {
  final ListRatingClientModel? model;
  final String? id;

  ListRatingClientModelOrId._({this.model, this.id});

  factory ListRatingClientModelOrId.fromJson(dynamic json) {
    if (json is String) {
      return ListRatingClientModelOrId._(id: json);
    } else if (json is Map<String, dynamic>) {
      return ListRatingClientModelOrId._(
          model: ListRatingClientModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for UserModelOrId');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return model!.toJson();
    }
    return id;
  }
}

class AddressModelOrId {
  final AddressModel? model;
  final String? id;

  AddressModelOrId._({this.model, this.id});

  factory AddressModelOrId.fromJson(dynamic json) {
    if (json is String) {
      return AddressModelOrId._(id: json);
    } else if (json is Map<String, dynamic>) {
      return AddressModelOrId._(model: AddressModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for AddressModelOrId');
    }
  }

  dynamic toJson() {
    if (model != null) {
      return model!.toJson();
    }
    return id;
  }
}

class ModelOrId<T> {
  final String? id;
  final T? model;

  ModelOrId.id(this.id) : model = null;
  ModelOrId.model(this.model) : id = null;

  bool get isId => id != null;
}

class ModelOrIdConverter<T> implements JsonConverter<ModelOrId<T>, Object> {
  const ModelOrIdConverter(this.fromJsonFn);

  final T Function(Map<String, dynamic>) fromJsonFn;

  @override
  ModelOrId<T> fromJson(Object json) {
    if (json is String) {
      return ModelOrId.id(json);
    } else if (json is Map<String, dynamic>) {
      return ModelOrId.model(fromJsonFn(json));
    }
    throw Exception("Invalid json for ModelOrId");
  }

  @override
  Object toJson(ModelOrId<T> object) {
    if (object.isId) return object.id!;
    return object.model as Object;
  }
}

class ModelOrIdListConverter<T>
    implements JsonConverter<List<ModelOrId<T>>, List<dynamic>> {
  const ModelOrIdListConverter(this.fromJsonFn);

  final T Function(Map<String, dynamic>) fromJsonFn;

  @override
  List<ModelOrId<T>> fromJson(List<dynamic> json) =>
      json.map((e) => ModelOrIdConverter(fromJsonFn).fromJson(e)).toList();

  @override
  List<dynamic> toJson(List<ModelOrId<T>> object) =>
      object.map((e) => ModelOrIdConverter(fromJsonFn).toJson(e)).toList();
}

class PackageVoucherModelOrIdListConverter
    extends ModelOrIdListConverter<PackageVoucherModel> {
  const PackageVoucherModelOrIdListConverter()
      : super(PackageVoucherModel.fromJson);
}

class OrderModelOrIdConverter extends ModelOrIdConverter<OrderModel> {
  const OrderModelOrIdConverter() : super(OrderModel.fromJson);
}

class LuckyModelOrIdListConverter
    extends ModelOrIdListConverter<LuckyNumberModel> {
  const LuckyModelOrIdListConverter() : super(LuckyNumberModel.fromJson);
}
