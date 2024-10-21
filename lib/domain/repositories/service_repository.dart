import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/requests/service_params.dart';

abstract class ServiceRepository {
  Future<List<PackageModel>> fetchPackageList(ServiceParams params);
  Future<List<PackageModel>> fetchComboList(ServiceParams params);
}
