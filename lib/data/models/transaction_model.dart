import 'dart:ffi';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: "code") required String code,
    @JsonKey(name: "date") required DateTime date,
    @JsonKey(name: "bankId") required UserBankModel? bank,
    @JsonKey(name: "title") required String title,
    required String? content,
    required String? description,
    required int? amountBefore,
    required int? amountBalance,
    required int? amount,
    required int? commissionPoint,
    required int? overheadAmount,
    required String? type,
    required String? status,
    required DateTime? createdAt,
    required DateTime? updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}

extension TransactionModelExtension on TransactionModel {
  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,
      code: code,
      date: date,
      title: title,
      description: description ?? '',
      amount: amount ?? 0,
      type: TransactionType.values.firstWhere((e) {
        return e.name == type;
      }),
      status: StatusTransactionHistoryType.values.firstWhere((e) {
        return e.name == status;
      }),
    );
  }
}
