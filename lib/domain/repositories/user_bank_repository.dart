import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class UserBankRepository {
  int get totalElements;
  List<UserBankModel> get entities;
  Future<ApiListResponse<UserBankModel>> getUserBanks();
  Future<UserBankModel> getUserBankBy({required String id});
}
