import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ProvinceRepository {
  Future<ApiListResponse<ProvinceModel>> getProvinces();
  Future<List<DistrictModel>> getDistricts({required String provinceId});
  Future<List<WardModel>> getWards({
    required String provinceId,
    required int districtCode,
  });
}
