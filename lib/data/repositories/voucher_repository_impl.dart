import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';

class VoucherRepositoryImpl extends VoucherRepository {
  final List<VoucherEntity> _vouchers = List.empty();
  int _totalElements = 0;

  final ApiClient client;

  VoucherRepositoryImpl({required this.client});

  @override
  List<VoucherEntity> get entities => _vouchers;

  @override
  Future<VoucherModel> getVoucherBy({required String id}) async {
    final response = await client.get("${ApiEndpoints.vouchers}/$id");
    return VoucherModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ApiListResponse<VoucherModel>> getVouchers() async {
    final response = await client.get(ApiEndpoints.vouchers);
    final responseResult = ApiListResponse.fromJson(
      response.data,
      (json) => VoucherModel.fromJson(json as Map<String, dynamic>),
    );
    _totalElements = responseResult.totalElements;
    return responseResult;
  }

  @override
  int get totalElements => _totalElements;
}
