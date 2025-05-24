import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';

part 'fh_wallet_model.freezed.dart';
part 'fh_wallet_model.g.dart';

@freezed
class FHWalletModel with _$FHWalletModel {
  const factory FHWalletModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'userId') required String userId,
    @JsonKey(name: 'amount') required int amount,
  }) = _FHWalletModel;

  factory FHWalletModel.fromJson(Map<String, dynamic> json) =>
      _$FHWalletModelFromJson(json);
}

extension FHWalletModelExtension on FHWalletModel {
  FhWalletEntity toEntity() {
    return FhWalletEntity(
      id: id,
      userId: userId,
      amount: amount,
    );
  }
}
