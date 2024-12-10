import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/technician_model.dart';

class PackageOrString {
  final PackageModel? packageModel;
  final String? packageId;

  PackageOrString._({this.packageModel, this.packageId});

  factory PackageOrString.fromJson(dynamic json) {
    if (json is String) {
      return PackageOrString._(packageId: json);
    } else if (json is Map<String, dynamic>) {
      return PackageOrString._(packageModel: PackageModel.fromJson(json));
    } else {
      throw ArgumentError('Invalid json for PackageOrString');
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
