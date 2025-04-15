import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_voucher_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';

class VoucherRepositoryImpl extends VoucherRepository {
  List<UserVoucherEntity> _vouchers = [];
  int _totalElements = 0;

  final ApiClient client;

  VoucherRepositoryImpl({required this.client});

  @override
  List<UserVoucherEntity> get entities => _vouchers;

  @override
  int get totalElements => _totalElements;

  @override
  Future<UserVoucherEntity> getVoucherBy({required String id}) async {
    final response = await client.get("${ApiEndpoints.vouchersUsers}/$id");
    final model =
        UserVoucherModel.fromJson(response.data as Map<String, dynamic>);
    return model.toEntity(); // ✅ Chuyển sang entity
  }

  @override
  Future<ApiListResponse<UserVoucherEntity>> getVouchersUser() async {
    final response = await client.get(ApiEndpoints.vouchersUsers);

    final result = ApiListResponse<UserVoucherModel>.fromJson(
      response.data,
      (json) => UserVoucherModel.fromJson(json as Map<String, dynamic>),
    );

    // ✅ Chuyển đổi từng model sang entity
    final entities = result.items.map((e) => e.toEntity()).toList();

    _vouchers = entities.cast<UserVoucherEntity>();
    _totalElements = result.totalElements;

    return ApiListResponse<UserVoucherEntity>(
      items: entities,
      totalElements: result.totalElements,
    );
  }
}
