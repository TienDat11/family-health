import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';

class FetchVoucherDetailsUsecases extends UseCaseParams<VoucherDetailsEntity, String> {
  final VoucherRepository repository;
  String? _params;

  FetchVoucherDetailsUsecases({required this.repository});

  @override
  Future<VoucherDetailsEntity> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    return await repository.getVoucherDetails(_params!);
  }

  @override
  void setParams(String params) {
    _params = params;
  }
}
