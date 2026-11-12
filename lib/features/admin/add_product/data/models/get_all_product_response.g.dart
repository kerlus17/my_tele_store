// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_product_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductGetAllModelAdapter extends TypeAdapter<ProductGetAllModel> {
  @override
  final typeId = 2;

  @override
  ProductGetAllModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductGetAllModel(
      fields[0] as String?,
      fields[1] as String?,
      (fields[2] as num?)?.toDouble(),
      (fields[3] as List?)?.cast<String>(),
      fields[4] as String?,
      fields[5] as CategoryProductModel?,
    );
  }

  @override
  void write(BinaryWriter writer, ProductGetAllModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.images)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductGetAllModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CategoryProductModelAdapter extends TypeAdapter<CategoryProductModel> {
  @override
  final typeId = 3;

  @override
  CategoryProductModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CategoryProductModel(fields[0] as String?, fields[1] as String?);
  }

  @override
  void write(BinaryWriter writer, CategoryProductModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryProductModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllProductResponse _$GetAllProductResponseFromJson(
  Map<String, dynamic> json,
) => GetAllProductResponse(
  ProductGetAllData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAllProductResponseToJson(
  GetAllProductResponse instance,
) => <String, dynamic>{'data': instance.data};

ProductGetAllData _$ProductGetAllDataFromJson(Map<String, dynamic> json) =>
    ProductGetAllData(
      (json['products'] as List<dynamic>)
          .map((e) => ProductGetAllModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductGetAllDataToJson(ProductGetAllData instance) =>
    <String, dynamic>{'products': instance.productsLsit};

ProductGetAllModel _$ProductGetAllModelFromJson(Map<String, dynamic> json) =>
    ProductGetAllModel(
      json['id'] as String?,
      json['title'] as String?,
      (json['price'] as num?)?.toDouble(),
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['description'] as String?,
      json['category'] == null
          ? null
          : CategoryProductModel.fromJson(
              json['category'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ProductGetAllModelToJson(ProductGetAllModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'images': instance.images,
      'description': instance.description,
      'category': instance.category,
    };

CategoryProductModel _$CategoryProductModelFromJson(
  Map<String, dynamic> json,
) => CategoryProductModel(json['id'] as String?, json['name'] as String?);

Map<String, dynamic> _$CategoryProductModelToJson(
  CategoryProductModel instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
