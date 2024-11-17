import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class AddressRepository {
  int get totalElements;
  List<AddressModel> get entities;
  Future<ApiListResponse<AddressModel>> getAddresses();
  Future<AddressModel?> getDefaultAddress();
  Future<AddressModel> getAddressBy({required String id});
}
