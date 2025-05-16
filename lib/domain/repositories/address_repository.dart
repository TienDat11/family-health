import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class AddressRepository {
  int get totalElements;
  List<AddressModel> get entities;
  Future<AddressModel> createAddress({required AddressParams params});
  Future<AddressModel> updateAddress({required UpdateAddressParams params});
  Future<ApiListResponse<AddressModel>> getAddresses();
  Future<AddressModel?> getDefaultAddress();
  Future<AddressModel> getAddressBy({required String id});
}
