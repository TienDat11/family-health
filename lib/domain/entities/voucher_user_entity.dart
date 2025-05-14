import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/entities/voucher_user_id_entity.dart';

class UserVoucherEntity {
  final String id;
  final VoucherEntity voucher;
  final VoucherUserIdEntity userId;

  UserVoucherEntity({
    required this.id,
    required this.voucher,
    required this.userId,
  });
}
