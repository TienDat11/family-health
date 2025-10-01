import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

part 'technician_model.freezed.dart';
part 'technician_model.g.dart';

class TechnicianModelOrIdConverter extends ModelOrIdConverter<TechnicianModel> {
  const TechnicianModelOrIdConverter() : super(TechnicianModel.fromJson);
}

@freezed
class TechnicianModel with _$TechnicianModel {
  factory TechnicianModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'email') required String? email,
    @JsonKey(name: 'role') required String? role,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'fullName') required String? fullName,
    @JsonKey(name: 'province') required String? province,
    @JsonKey(name: 'district') required String? district,
    @JsonKey(name: 'ward') required String? ward,
    @JsonKey(name: 'address') required String? address,
    @JsonKey(name: 'phone') required String? phone,
    @JsonKey(name: 'isVerify') required bool? isVerify,
    @JsonKey(name: 'statusAccount') required String? statusAccount,
    @JsonKey(name: 'birth') required String? birth,
    @JsonKey(name: 'gender') required String? gender,
    @JsonKey(name: 'description') required String? description,
    @JsonKey(name: 'username') required String? username,
    @JsonKey(name: 'otp') required String? otp,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: 'listTechnicianImage')
    required List<UserImageModel>? technicianImages,
    @JsonKey(name: 'latitude') required double latitude,
    @JsonKey(name: 'longitude') required double longitude,
  }) = _TechnicianModel;

  factory TechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianModelFromJson(json);
}

extension TechnicianModelExtension on TechnicianModel {
  String? _getImageUrl(List<UserImageModel>? technicianImages) {
    if (technicianImages == null) {
      return null;
    }
    return technicianImages.isNotEmpty
        ? '${RemoteConfig().kBaseURL}/${technicianImages.first.url}'
        : null;
  }

  String _getTechnicianImageUrl(UserImageModel technicianImage) {
    return '${RemoteConfig().kBaseURL}/${technicianImage.url}';
  }

  TechnicianEntity toListEntity({String? expertiseId}) {
    return TechnicianEntity(
      expertiseId: expertiseId,
      id: id,
      name: fullName ?? email ?? '',
      address: address,
      ward: ward,
      district: district,
      province: province,
      description: description,
      thumbnail: _getImageUrl(technicianImages),
      images: (technicianImages ?? [])
          .map((e) => _getTechnicianImageUrl(e))
          .toList(),
      latitude: latitude,
      longitude: longitude,
    );
  }
}
