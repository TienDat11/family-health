import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ServiceRepository {
  Future<ApiListResponse<PackageModel>> fetchPackageList(ServiceParams params);
  Future<ApiListResponse<ServiceModel>> fetchRegistrationServiceList(
    ServiceParams params,
  );
  Future postRegistrationServiceList(RegistrationServiceParams params);
  Future updateRegistrationServiceList({
    required String expertiseId,
    required UpdateRegistrationServiceParams params,
  });

  Future removeRegistrationServiceList({
    required String serviceTypeTechnicianId,
  });

  Future<ApiListResponse<ComboModel>> fetchComboList(ServiceParams params);
  Future<PackageModel> fetchPackage({required String id});
  Future<ComboModel> fetchCombo({required String id});
}
