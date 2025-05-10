import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';

part 'transaction_manipulate_model.freezed.dart';
part 'transaction_manipulate_model.g.dart';

@freezed
class TransactionManipulateModel with _$TransactionManipulateModel {
  const factory TransactionManipulateModel({
    @JsonKey(name: "code") required String code,
    @JsonKey(name: "date") required DateTime date,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "description") required String description,
  }) = _TransactionManipulateModel;

  factory TransactionManipulateModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionManipulateModelFromJson(json);
}

extension TransactionManipulateModelExtension on TransactionManipulateModel {
  TransactionManipulateEntity toEntity() {
    return TransactionManipulateEntity(
      code: code,
      date: date,
      title: title,
      description: description,
    );
  }
}
