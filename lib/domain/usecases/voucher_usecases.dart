import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';

class FetchVoucherListUseCase extends UseCase<List<VoucherEntity>> {
  final VoucherRepository repository;

  FetchVoucherListUseCase({required this.repository});

  @override
  Future<List<VoucherEntity>> exec() async {
    ApiListResponse<VoucherModel> response = await repository.getVouchers();
    return response.items.map((e) => e.toListEntity()).toList();
  }
}

class FetchVoucherDetailUseCase extends UseCaseParams<VoucherEntity, String> {
  final VoucherRepository repository;

  FetchVoucherDetailUseCase({required this.repository});

  late String id;

  @override
  Future<VoucherEntity> exec() async {
    final VoucherModel response = await repository.getVoucherBy(id: id);
    return response.toListEntity(); //hoàng lỗi
  }

  @override
  void setParams(String params) {
    id = params;
  }
}