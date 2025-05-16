import 'package:glasses/data/requests/create_complain_params.dart';

abstract class ComplainRepository {
  Future<void> createComplain({required CreateComplainParams params});
}
