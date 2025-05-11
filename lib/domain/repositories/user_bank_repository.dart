import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/requests/create_user_bank_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';

abstract class UserBankRepository {
  int get totalElements;
  List<UserBankEntity> get entities;
  Future<ApiListResponse<UserBankModel>> getUserBanks();
  Future<UserBankModel> getUserBankBy({required String id});
  Future<UserBankModel> createUserBank({required CreateUserBankParams params});
}
