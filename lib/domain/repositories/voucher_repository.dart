import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';

abstract class VoucherRepository {
  int get totalElements;
  List<UserVoucherEntity > get entities;
  Future<ApiListResponse<UserVoucherEntity >> getVouchersUser();
  Future<UserVoucherEntity > getVoucherBy({required String id});
}
