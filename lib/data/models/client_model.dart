import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';

part 'client_model.freezed.dart';
part 'client_model.g.dart';

@freezed
class ClientModel with _$ClientModel {
  factory ClientModel({
    @JsonKey(name: '_id') required String? id,
    @JsonKey(name: 'username') required String? username,
    @JsonKey(name: 'avatar') required String? avatar,
    @JsonKey(name: 'gender') required String? gender,
    @JsonKey(name: 'country') String? country,
  }) = _ClientModel;

  factory ClientModel.fromJson(Map<String, dynamic> json) => _$ClientModelFromJson(json);
}

extension ClientModelExtension on ClientModel {
  ClientEntity toEntity() {
    return ClientEntity(
      id: id ?? '',
      username: username ?? 'Unknown',
      avatar: avatar ?? '',
      email: 'john@example.com',
      phone: '0123456789',
      gender: gender,
      country: country,
    );
  }
}

