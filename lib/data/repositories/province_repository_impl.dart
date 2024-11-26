import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/province_repository.dart';

class ProvinceRepositoryImpl extends ProvinceRepository {
  final ApiClient client;

  ProvinceRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<ProvinceModel>> getProvinces() async {
    Response response = await client.get("/provinces/provinces");
    final results = ApiListResponse.fromJson(
      response.data,
      (json) => ProvinceModel.fromJson(json as Map<String, dynamic>),
    );
    return results;
  }

  @override
  Future<List<DistrictModel>> getDistricts({required String provinceId}) async {
    Response response = await client.get("/provinces/$provinceId/districts");
    return List.from(response.data["data"] ?? [])
        .map((e) => DistrictModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<WardModel>> getWards({
    required String provinceId,
    required int districtCode,
  }) async {
    Response response = await client.get(
      "/provinces/$provinceId/districts/wards?districtsCode=$districtCode",
    );
    return List.from(response.data["data"]["district"]["wards"] ?? [])
        .map((e) => WardModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
