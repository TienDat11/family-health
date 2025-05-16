import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/requests/change_voucher_params.dart';
import 'package:glasses/data/requests/get_voucher_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FetchVoucherListUseCase
    extends UseCaseParams<List<UserVoucherEntity>, GetVoucherParams> {
  final VoucherRepository repository;

  FetchVoucherListUseCase({required this.repository});

  GetVoucherParams? params;

  @override
  Future<List<UserVoucherEntity>> exec() async {
    ApiListResponse<UserVoucherEntity> response =
        await repository.getVouchersUser(params: params);
    LogUtils.d("response.items:: ${response.items.length}");
    return response.items;
  }

  @override
  void setParams(GetVoucherParams params) {
    this.params = params;
  }
}

class FetchVoucherByPointUseCase
    extends UseCaseParams<List<VoucherEntity>, GetVoucherParams> {
  final VoucherRepository repository;

  FetchVoucherByPointUseCase({required this.repository});
  GetVoucherParams? params;

  @override
  Future<List<VoucherEntity>> exec() async {
    ApiListResponse<VoucherModel> response =
        await repository.getVouchersVoucherByPoint(
      params: params,
    );
    return response.items.map((e) => e.toListEntity()).toList();
  }

  @override
  void setParams(GetVoucherParams params) {
    this.params = params;
  }
}

class RedeemVoucherUseCase extends UseCaseParams<void, ChangeVoucherParams> {
  final VoucherRepository repository;

  RedeemVoucherUseCase({required this.repository});

  late ChangeVoucherParams params;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    await repository.createVouchersChangeVoucher(params);
  }

  @override
  void setParams(ChangeVoucherParams params) {
    this.params = params;
  }
}
