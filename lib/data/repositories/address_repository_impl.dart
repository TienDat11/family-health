import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/address_repository.dart';

class AddressRepositoryImpl extends AddressRepository {
  int _totalElements = 0;
  final List<AddressModel> _entities = [];

  final ApiClient client;

  AddressRepositoryImpl({
    required this.client,
  });

  @override
  List<AddressModel> get entities => _entities;

  @override
  int get totalElements => _totalElements;

  @override
  Future<AddressModel> createAddress({required AddressParams params}) async {
    Response response = await client.post(
      ApiEndpoints.addresses,
      data: params.toJson(),
    );
    return AddressModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AddressModel> getAddressBy({required String id}) async {
    Response response = await client.get("${ApiEndpoints.addresses}/$id");
    return AddressModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ApiListResponse<AddressModel>> getAddresses() async {
    Response response = await client.get(ApiEndpoints.userAddresses);
    final results = ApiListResponse.fromJson(
      response.data,
      (json) => AddressModel.fromJson(json as Map<String, dynamic>),
    );

    _totalElements = results.totalElements;
    _entities.addAll(results.items);

    return results;
  }

  @override
  Future<AddressModel?> getDefaultAddress() async {
    Response response = await client.get(
      ApiEndpoints.userAddresses,
      queryParameters: {"isDefaultAddress": true},
    );
    final results = ApiListResponse.fromJson(
      response.data,
      (json) => AddressModel.fromJson(json as Map<String, dynamic>),
    );
    return results.items.firstOrNull;
  }

  @override
  Future<AddressModel> updateAddress({
    required UpdateAddressParams params,
  }) async {
    Response response = await client.patch(
      "${ApiEndpoints.addresses}/${params.id}",
      data: params.toJson(),
    );
    return AddressModel.fromJson(response.data as Map<String, dynamic>);
  }
}
