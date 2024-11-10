import 'package:glasses/data/models/service_model.dart';

abstract class PackageServiceRepository {
  Future<ServiceModel> fetchPackage({required String id});
}
