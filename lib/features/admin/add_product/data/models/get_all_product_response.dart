import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'get_all_product_response.g.dart';

@JsonSerializable()
class GetAllProductResponse {
  final ProductGetAllData data;

  GetAllProductResponse(this.data);

  factory GetAllProductResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductResponseFromJson(json);




  List<ProductGetAllModel> get productGetAllList {
    if (data.productsLsit.isEmpty) {
      return [];
    }
    return data.productsLsit;
  }
}

@JsonSerializable()
class ProductGetAllData {
  @JsonKey(name: 'products')
  final List<ProductGetAllModel> productsLsit;

  ProductGetAllData(this.productsLsit);

  factory ProductGetAllData.fromJson(Map<String, dynamic> json) =>
      _$ProductGetAllDataFromJson(json);
}

@JsonSerializable()
@HiveType(typeId: 2)
class ProductGetAllModel {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final double? price;

  @HiveField(3)
  final List<String>? images;

  @HiveField(4)
  final String? description;

  @HiveField(5)
  final CategoryProductModel? category;

  ProductGetAllModel(
    this.id,
    this.title,
    this.price,
    this.images,
    this.description,
    this.category,
  );

  factory ProductGetAllModel.fromJson(Map<String, dynamic> json) =>
      _$ProductGetAllModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductGetAllModelToJson(this);
}

@JsonSerializable()
@HiveType(typeId: 3)
class CategoryProductModel {
  CategoryProductModel(this.id, this.name);

  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String? name;

  factory CategoryProductModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryProductModelFromJson(json);
}