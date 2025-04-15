import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';

class FetchVoucherListUseCase extends UseCase<List<UserVoucherEntity>> {
  final VoucherRepository repository;

  FetchVoucherListUseCase({required this.repository});

  @override
  Future<List<UserVoucherEntity >> exec() async {
    ApiListResponse<UserVoucherEntity > response = await repository.getVouchersUser();
    return response.items;
  }
}


class FetchVoucherDetailUseCase extends UseCaseParams<UserVoucherEntity, String> {
  final VoucherRepository repository;

  FetchVoucherDetailUseCase({required this.repository});

  late String id;

  @override
  Future<UserVoucherEntity> exec() async {
    final UserVoucherEntity response = await repository.getVoucherBy(id: id);
    return response;
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

