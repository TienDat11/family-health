import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_voucher_model.dart';
import 'package:glasses/data/models/voucher_details_model.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/requests/change_voucher_params.dart';
import 'package:glasses/data/requests/get_voucher_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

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
  Future<ApiListResponse<UserVoucherEntity>> getVouchersUser({
    GetVoucherParams? params,
  }) async {
    // search=a
    String url = ApiEndpoints.vouchersUsersd;
    if (params?.search != null) {
      url += '?search=${params?.search}';
    }
    final response = await client.get(url);

    final result = ApiListResponse<UserVoucherModel>.fromJson(
      response.data,
      (json) => UserVoucherModel.fromJson(json as Map<String, dynamic>),
    );
    LogUtils.d('Data ở đây là gì: getVouchersUser $result');
    // ✅ Chuyển đổi từng model sang entity
    final entities = result.items.map((e) => e.toEntity()).toList();

    _vouchers = entities.cast<UserVoucherEntity>();
    _totalElements = result.totalElements;

    return ApiListResponse<UserVoucherEntity>(
      items: entities,
      totalElements: result.totalElements,
    );
  }

  @override
  Future<ApiListResponse<VoucherModel>> getVouchersVoucherByPoint({
    GetVoucherParams? params,
  }) async {
    String url = ApiEndpoints.vouchersVoucherByPoint;
    if (params?.search != null) {
      url += '?search=${params?.search}';
    }
    final response = await client.get(url);
    final responseResult = ApiListResponse.fromJson(
      response.data,
      (json) => VoucherModel.fromJson(json as Map<String, dynamic>),
    );
    _totalElements = responseResult.totalElements;
    return responseResult;
  }

  @override
  Future<void> createVouchersChangeVoucher(
    ChangeVoucherParams params,
  ) async {
    try {
      final body = {
        "code": params.code,
        "userId": params.userId,
      };

      final response = await client.post(
        ApiEndpoints.vouchersChangeVoucher,
        data: body,
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to change voucher: ${response.statusCode}');
      }

      LogUtils.d('Change voucher successfully: ${response.data['message']}');
    } catch (e, stack) {
      LogUtils.e('Voucher đổi điểm thất bại: $e');
      rethrow;
    }
  }

  @override
  Future<VoucherDetailsEntity> getVoucherDetails(String id) async {
    final response = await client.get('${ApiEndpoints.vouchers}/$id');
    final vouchersDetails =
        VoucherDetailsModel.fromJson(response.data).toEntity();
    LogUtils.d('Tôi xem data $id nhé: ${response.data}');
    return vouchersDetails;
  }
}
