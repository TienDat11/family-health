import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/requests/change_voucher_params.dart';
import 'package:glasses/data/requests/get_voucher_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';

abstract class VoucherRepository {
  int get totalElements;
  List<UserVoucherEntity> get entities;
  Future<ApiListResponse<UserVoucherEntity>> getVouchersUser({
    GetVoucherParams? params,
  });
  Future<ApiListResponse<VoucherModel>> getVouchersVoucherByPoint({
    GetVoucherParams? params,
  });
  Future<void> createVouchersChangeVoucher(ChangeVoucherParams params);
  Future<VoucherDetailsEntity> getVoucherDetails(String id);
}
