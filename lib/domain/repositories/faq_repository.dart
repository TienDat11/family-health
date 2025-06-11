import 'package:glasses/data/models/faq_model.dart';

abstract class FaqRepository {
  Future<FaqListResponseModel> fetchFaq();
}
