import 'package:glasses/domain/entities/voucher_entity.dart';

class UserVoucherEntity {
  final String id;
  final VoucherEntity voucher;

  UserVoucherEntity({
    required this.id,
    required this.voucher,
  });
}
