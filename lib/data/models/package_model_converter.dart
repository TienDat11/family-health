import 'package:glasses/data/models/package_model.dart';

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
