import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq_model.freezed.dart';
part 'faq_model.g.dart';

@freezed
class FaqModel with _$FaqModel {
  const factory FaqModel({
    @JsonKey(name: '_id') required String id,
    required String question,
    required String answer,
  }) = _FaqModel;

  factory FaqModel.fromJson(Map<String, dynamic> json) =>
      _$FaqModelFromJson(json);
}

@freezed
class FaqListResponseModel with _$FaqListResponseModel {
  const factory FaqListResponseModel({
    required List<FaqModel> data,
  }) = _FaqListResponseModel;

  factory FaqListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FaqListResponseModelFromJson(json);
}
