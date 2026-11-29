import 'package:json_annotation/json_annotation.dart';

part 'banner_response.g.dart';

@JsonSerializable()
class BannersResponse {
  BannersResponse(this.data);

  factory BannersResponse.fromJson(Map<String, dynamic> json) =>
      _$BannersResponseFromJson(json);

  final BannersData data;

  List<String> get bannerImageList =>
      data.bannersModel.expand((e) => e.images).toList();
}

@JsonSerializable()
class BannersData {
  BannersData(this.bannersModel);

  factory BannersData.fromJson(Map<String, dynamic> json) =>
      _$BannersDataFromJson(json);

  @JsonKey(name: 'products')
  final List<BannersModel> bannersModel;
}

@JsonSerializable()
class BannersModel {
  BannersModel(
    this.images,
    this.title,
  );
  factory BannersModel.fromJson(Map<String, dynamic> json) =>
      _$BannersModelFromJson(json);

  final String? title;
  final List<String> images;
}
