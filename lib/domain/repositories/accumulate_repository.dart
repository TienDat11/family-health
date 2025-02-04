import 'package:glasses/domain/entities/accumulate_entity.dart';

abstract class AccumulateRepository {
  Future<AccumulateEntity> getReferralCode(String userId);
}
